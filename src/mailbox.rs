//! The open mailbox: listing it from Gmail and from the local store, checking for changes,
//! loading more, opening a thread and fetching its content, and watching for new mail.

use super::*;
use crate::data::Row;
use futures::StreamExt as _;
use nimbra_core::listing;
use nimbra_core::outbox;

/// A thread to open as soon as the list has it (`Nimbra::open_when_listed`): one a
/// notification or a search result asked for.
#[derive(Clone, Debug, PartialEq)]
pub(super) struct Wanted {
    pub(super) account: String,
    pub(super) id: String,
    /// How many more listings may still bring it, the server's listing lagging behind
    /// what was just woken or arrived.
    pub(super) listings: u8,
}

impl Wanted {
    /// A notification's thread is looked for in this many listings.
    pub(super) const LISTINGS: u8 = 3;

    /// One listing came without it: whether to keep looking in the next ones.
    pub(super) fn missed(&mut self) -> bool {
        self.listings = self.listings.saturating_sub(1);
        self.listings > 0
    }
}

/// How long after a draft went away its account's Drafts count is asked for again: Gmail's
/// count catches up within seconds; the second ask is for one slower than that.
const DRAFTS_SETTLE: [Duration; 2] = [Duration::from_secs(6), Duration::from_secs(30)];

/// Gmail's inbox tabs (Split Inbox), each of which takes a thread by its labels.
const SPLIT_TABS: [View; 4] = [View::Primary, View::Updates, View::Promotions, View::Social];

/// Where a notification's thread (of `account`, with these labels) opens from `current`,
/// with `shown` the account on screen: `None` to stay, when `current` is an inbox that
/// lists it (All inboxes, a split tab that takes it, its account's Inbox); else its
/// account's Inbox, or All inboxes for another account's.
pub(super) fn notification_view(
    current: View,
    shown: &str,
    account: &str,
    labels: &[String],
) -> Option<View> {
    let lists = inbox_like(current)
        && (current.is_every() || account == shown)
        && current.base().holds(labels, None) == Some(true);
    if lists {
        None
    } else if account == shown {
        Some(View::Inbox)
    } else {
        Some(View::ALL_INBOXES)
    }
}

/// A mailbox clicked whose stored list is being read off the main thread. Kept by mailbox,
/// account and click, and checked when the list arrives.
pub(super) struct Opening {
    view: View,
    /// The mailbox on screen when it was clicked.
    from: View,
    account_gen: u64,
    serial: u64,
    /// It went on screen, loading, as the read took longer than a frame or two.
    shown: bool,
}

/// A stored list to read: the account to mark its rows with (every account's mailboxes),
/// its account's store and its record there, and its account's kept mail with the mailbox
/// and label it is kept under, when that keeps it (read first).
type StoredSource = (
    Option<String>,
    Arc<crate::store::Store>,
    String,
    Option<KeptSource>,
);

/// A mailbox in an account's kept mail: the database, the mailbox and its label.
type KeptSource = (Arc<nimbra_core::mailstore::MailStore>, View, Option<String>);

/// What was read of a mailbox on disk: its rows, where each account's next page starts
/// (`None`: the account shown's), and whether every account's list was there. Without one,
/// the rows are not the list last checked, and are checked again.
type StoredRead = (Vec<Mail>, Vec<(Option<String>, String)>, bool);

/// What to do with what was read for an `Opening`.
#[derive(Debug, PartialEq)]
enum Landing {
    /// Go to the mailbox and show it.
    Enter,
    /// It is on screen, loading: show it there.
    Fill,
    /// Not wanted any more.
    Stale,
}

impl Opening {
    /// Two frames at 60 Hz: a read that takes less shows no loading screen.
    const SKELETON_AFTER: Duration = Duration::from_millis(34);

    /// `waiting`: the screen is still empty and loading (nothing newer arrived).
    fn landing(&self, account_gen: u64, mailbox: View, waiting: bool) -> Landing {
        if account_gen != self.account_gen {
            Landing::Stale
        } else if !self.shown && mailbox == self.from {
            Landing::Enter
        } else if self.shown && mailbox == self.view && waiting {
            Landing::Fill
        } else {
            Landing::Stale
        }
    }
}

impl Nimbra {
    /// Saves the Inbox as soon as it empties or stops being empty. Waiting for the next
    /// check for mail would lose that when Nimbra quits first.
    pub(super) fn save_if_zero_changed(&mut self, cx: &mut Context<Self>) {
        self.save_inboxes_from_all();
        if self.mailbox == View::Inbox
            && self.status == Status::Ready
            // Not `visible`: with Unread on, read mail is still in the Inbox.
            && self.done.iter().all(|done| *done) != self.inbox_saved_empty
        {
            self.persist(cx);
        }
    }

    /// The same from All inboxes, for each account's Inbox. Only when it lists all of them
    /// whole: else what is not listed would be saved as gone.
    fn save_inboxes_from_all(&mut self) {
        if self.mailbox != View::ALL_INBOXES
            || self.status != Status::Ready
            || !self.all_inboxes_whole
        {
            return;
        }
        let accounts: Vec<String> = self
            .settings
            .space_accounts()
            .map(|a| a.id.clone())
            .collect();
        let inbox_record = record(View::Inbox, self.messages_in(View::Inbox));
        for account in accounts {
            let left = |(mail, done): &(&Mail, &bool)| !**done && self.account_of(mail) == account;
            let empty = !self.mails.iter().zip(&self.done).any(|row| left(&row));
            // Not known yet: taken as changed, and saved, rather than asking the disk here.
            let saved = self
                .inboxes_saved_empty
                .get(&account)
                .copied()
                .or_else(|| (account == self.account_id).then_some(self.inbox_saved_empty))
                .unwrap_or(!empty);
            let Some(store) = self.store_of(&account).filter(|_| saved != empty) else {
                self.inboxes_saved_empty.insert(account, saved);
                continue;
            };
            let rows: Vec<Mail> = self
                .mails
                .iter()
                .zip(&self.done)
                .filter(left)
                .map(|(mail, _)| {
                    let mut mail = mail.clone();
                    mail.account = None; // as a store keeps its own account's
                    mail
                })
                .collect();
            if account == self.account_id {
                self.inbox_saved_empty = empty;
                self.cache.insert(View::Inbox, rows.clone());
                // It was listed whole: a page kept from before is none any more.
                self.next_pages.remove(&View::Inbox);
            }
            if account == self.account_id {
                // Written here: `persist` saves it again next time.
                self.inbox_rows_saved = None;
            }
            self.inboxes_saved_empty.insert(account, empty);
            store.save_soon(&inbox_record, stored(&rows));
        }
    }

    /// The list as it is kept for the mailbox: without the threads cleared from it.
    pub(super) fn listed(&self) -> Vec<Mail> {
        self.listed_rows().cloned().collect()
    }

    /// `listed`, without copying the rows.
    pub(super) fn listed_rows(&self) -> impl Iterator<Item = &Mail> {
        self.mails
            .iter()
            .zip(&self.done)
            .filter(|(_, done)| !**done)
            .map(|(mail, _)| mail)
    }

    /// `listed` as the cache keeps it: without the messages' text and HTML of threads the
    /// store on this Mac has (`in_store`), which can be large (an email's HTML), so opening
    /// one reads it from there (`load_body`). But for the open thread and those `prefetch`
    /// would otherwise download again on the way back.
    pub(super) fn listed_light(&self) -> Vec<Mail> {
        let keep: HashSet<usize> = self
            .visible()
            .into_iter()
            .take(PREFETCH_AHEAD)
            .chain([self.selected])
            .collect();
        // Only a mailbox the store lists has its threads there: not Snoozed, every
        // account's, a label not known yet.
        let listed_there = self.lists_kept(self.mailbox);
        let cutoff = kept::window_of(&self.settings, &self.account_id)
            .cutoff_ms(chrono::Utc::now().timestamp_millis());
        light(&self.mails, &self.done, &keep, |mail| {
            listed_there && in_store(mail, cutoff)
        })
    }

    /// Saves the current listing (minus threads cleared from it) for a later return.
    pub(super) fn remember_mailbox(&mut self) {
        if self.is_demo() || self.status != Status::Ready {
            return;
        }
        // Every account's mailbox on screen is kept as the Space shown's only while it lists
        // that Space: after a switch, its rows are still the Space left's (`spaces.rs`).
        if self.mailbox.is_every() && self.space_rows_stale {
            return;
        }
        let kept = self.listed_light();
        if self.mailbox.base() != View::Search {
            self.cache.insert(self.mailbox, kept);
        }
    }

    /// Switches the list to another mailbox.
    pub(super) fn select_mailbox(&mut self, view: View, cx: &mut Context<Self>) {
        self.switch_mailbox(view, false, cx);
    }

    /// The same, on screen before this returns (loading while its stored list is read), for
    /// what goes on to act in it.
    pub(super) fn select_mailbox_now(&mut self, view: View, cx: &mut Context<Self>) {
        self.switch_mailbox(view, true, cx);
    }

    fn switch_mailbox(&mut self, view: View, now: bool, cx: &mut Context<Self>) {
        self.leave_sidebar(cx);
        self.show_list(true, cx);
        // Chosen now: where the window was last time no longer matters, nor a thread asked
        // for before (a notification's sets it again after switching).
        self.restore_place = None;
        self.open_when_listed = None;
        self.list_cursor = false;
        // Nothing is open in a mailbox just shown: the reader waits to be asked.
        self.reader_idle = true;
        // Its row lit for Space comes into view.
        self.space_revealed.set(false);
        // A mailbox clicked before, whose list is still being read, is not wanted now.
        self.opening = None;
        if self.mailbox == view || matches!(self.status, Status::SignedOut | Status::SigningIn) {
            return;
        }
        if self.is_demo() {
            self.enter_mailbox(view);
            // The sample data only has an inbox; Done shows what was cleared from it.
            self.selected = self.visible().first().copied().unwrap_or(0);
            cx.notify();
            return;
        }
        if view.base() == View::Sent {
            self.file_sent_copies(view, cx);
        }
        // Listed from what is waiting here, at once.
        if view.base() == View::Scheduled {
            self.enter_mailbox(view);
            self.show_listed(view, Some(self.scheduled_rows()), cx);
            return;
        }
        // Show what we already have for this mailbox, then refresh it quietly.
        // A mailbox seen before (this session or on disk) shows at once, even when it
        // was empty: "Nothing in …" is known, so there is no loading screen for it.
        // An empty All inboxes is out of date once mail has been seen in an Inbox.
        if view.is_every() {
            self.refresh_every_labels();
        }
        if view == View::ALL_INBOXES
            && self.cache.get(&view).is_some_and(Vec::is_empty)
            && self.inbox_has_mail()
        {
            self.cache.remove(&view);
        }
        let sources = self.stored_sources(view);
        match self.cache.get(&view).cloned() {
            Some(mails) => {
                self.enter_mailbox(view);
                self.show_listed(view, Some(mails), cx);
            }
            // Not visited this session: start from what is stored on disk.
            None if !sources.is_empty() => {
                let messages = self.messages_in(view);
                let serial = self.open_stored(view, sources, messages, cx);
                if now {
                    self.stored_slow(serial, cx);
                }
            }
            None => {
                self.enter_mailbox(view);
                self.show_listed(view, None, cx);
            }
        }
    }

    /// Settings › Appearance › Group messages into conversations: the open mailbox is
    /// listed again the other way, from the top, and every list kept this session (of the
    /// other kind) is let go; the open conversation closes. Changes waiting to be sent stay
    /// (`pending`). Back to conversations, the kept lists of messages go too, so syncs stop
    /// reading messages for them.
    pub(super) fn set_conversations(&mut self, on: bool, cx: &mut Context<Self>) {
        if self.settings.conversations == on {
            return;
        }
        self.settings.conversations = on;
        self.save_settings(cx);
        if on {
            for db in self.dbs.values() {
                let db = db.clone();
                cx.background_spawn(async move {
                    if db.forget_messages().is_err() {
                        eprintln!("nimbra: could not drop the kept lists of messages");
                    }
                })
                .detach();
            }
        }
        // Answers on their way are of the other kind: none of them lands.
        self.checks.forget();
        self.opening = None;
        self.cache.clear();
        // How other accounts were left is of the other kind too.
        self.left_views.clear();
        self.next_pages.clear();
        self.forget_checked();
        self.more_failed.clear();
        self.server_search = None;
        self.open_when_listed = None;
        self.undo_in_place = None;
        self.undo_nested = None;
        self.picked.clear();
        self.reader_idle = true;
        self.space_revealed.set(false);
        if self.is_demo() || matches!(self.status, Status::SignedOut | Status::SigningIn) {
            cx.notify();
            return;
        }
        let view = self.mailbox;
        self.mails.clear();
        self.done.clear();
        self.history.clear();
        self.history_groups.clear();
        self.selected = 0;
        self.status = Status::Loading;
        let sources = self.stored_sources(view);
        if view.base() == View::Scheduled {
            self.show_listed(view, Some(self.scheduled_rows()), cx);
        } else if sources.is_empty() {
            self.show_listed(view, None, cx);
        } else {
            let messages = self.messages_in(view);
            self.open_stored(view, sources, messages, cx);
        }
        cx.notify();
    }

    /// Goes to a mailbox, leaving the list of the one before for a later return.
    fn enter_mailbox(&mut self, view: View) {
        self.remember_mailbox();
        self.page_failures = 0;
        self.picked.clear();
        self.mailbox = view;
        // What is listed from here is this mailbox's, in the Space shown.
        self.space_rows_stale = false;
        self.back.clear();
        self.forward.clear();
        self.palette = false;
    }

    /// Puts what is known of the mailbox entered on screen (`None`: nothing, it is loaded)
    /// and brings it up to date.
    fn show_listed(&mut self, view: View, known: Option<Vec<Mail>>, cx: &mut Context<Self>) {
        let mut known = known;
        // With what was changed here since it was kept (`pending`).
        if let Some(mails) = known.as_mut() {
            let shown = self.account_id.clone();
            self.pending.apply(
                view,
                &shown,
                mails,
                false,
                |_| false,
                |m| m.account.clone().unwrap_or_else(|| shown.clone()),
                |a| spaces::in_shown_space(&self.settings, a),
            );
            // Discarded drafts, until a listing no longer has them.
            if !self.hidden_drafts.is_empty() {
                mails.retain(|m| {
                    let account = m.account.clone().unwrap_or_else(|| shown.clone());
                    m.id.clone()
                        .is_none_or(|id| !self.hidden_drafts.contains_key(&(id, account)))
                });
            }
        }
        if let Some(mails) = &known {
            self.cache.insert(view, mails.clone());
        }
        let found = known.is_some();
        self.mails = known.unwrap_or_default();
        self.done = vec![false; self.mails.len()];
        self.history.clear();
        self.history_groups.clear();
        self.undo_in_place = None;
        self.undo_nested = None;
        self.selected = 0;
        if found {
            self.loaded();
            // A thread asked for (from a notification) that this list already has.
            if let Some(wanted) = self.open_when_listed.clone()
                && self.open_listed(&wanted.account, &wanted.id, cx)
            {
                self.open_when_listed = None;
            }
            self.load_selected(cx);
            self.look_again(cx);
        } else {
            self.refresh(cx);
        }
        cx.notify();
    }

    /// Where a mailbox's list is stored: the account shown's store, or for every account's
    /// mailbox (All inboxes, every account's Sent…), each account's own list of it, whose
    /// rows are then marked with their account. Empty when none is open.
    fn stored_sources(&self, view: View) -> Vec<StoredSource> {
        let messages = self.messages_in(view);
        if !view.is_every() {
            let kept = self
                .kept_label(view)
                .zip(self.db_of(&self.account_id))
                .map(|(label, db)| (db, view, label));
            return self
                .store
                .clone()
                .map(|store| (None, store, self.record_for(view), kept))
                .into_iter()
                .collect();
        }
        self.settings
            .space_accounts()
            .filter(|account| listing::takes_part(view, account.kind() != AccountKind::Gmail))
            .filter_map(|account| {
                let store = if account.id == self.account_id {
                    self.store.clone()
                } else {
                    self.other_stores.get(&account.id).cloned()
                }?;
                let (record, label) = match view.base() {
                    View::Label(index) => {
                        let label = self
                            .every_labels
                            .get(index)?
                            .ids
                            .iter()
                            .find(|(id, _)| *id == account.id)?
                            .1
                            .clone();
                        (
                            super::record_of(View::Label(0), Some(&label), messages),
                            Some(label),
                        )
                    }
                    base => (super::record_of(base, None, messages), None),
                };
                let base = match view.base() {
                    View::Label(_) => View::Label(0),
                    base => base,
                };
                let kept = self
                    .db_of(&account.id)
                    .filter(|_| {
                        nimbra_core::mailstore::stored_name(base, label.as_deref()).is_some()
                    })
                    .map(|db| (db, base, label));
                Some((Some(account.id.clone()), store, record, kept))
            })
            .collect()
    }

    /// Reads a mailbox's stored list off the main thread (from each account's store, for
    /// every account's mailbox, put together newest first). The list on screen stays until
    /// it is read, so a quick read shows no loading screen; a slow one shows it after a
    /// frame or two.
    fn open_stored(
        &mut self,
        view: View,
        sources: Vec<StoredSource>,
        messages: bool,
        cx: &mut Context<Self>,
    ) -> u64 {
        static SERIAL: std::sync::atomic::AtomicU64 = std::sync::atomic::AtomicU64::new(0);
        let serial = SERIAL.fetch_add(1, std::sync::atomic::Ordering::Relaxed) + 1;
        self.opening = Some(Opening {
            view,
            from: self.mailbox,
            account_gen: self.account_gen,
            serial,
            shown: false,
        });
        cx.spawn(async move |this, cx| {
            let mails = cx
                .background_executor()
                .spawn(async move {
                    let mut found = false;
                    let mut whole = true;
                    let mut mails: Vec<Mail> = Vec::new();
                    let mut pages = Vec::new();
                    for (account, store, record, kept) in sources {
                        // The kept mail first; a mailbox it has nothing of yet, its record.
                        let page = kept
                            .and_then(|(db, view, label)| {
                                db.page_of(view, label.as_deref(), None, listing::PAGE, messages)
                                    .ok()
                            })
                            .filter(|page| !page.rows.is_empty() || page.end);
                        if let Some(mut page) = page {
                            found = true;
                            if let Some(next) = kept::next_token(!page.end, page.cursor) {
                                pages.push((account.clone(), next));
                            }
                            screened(Some(&store), view, &mut page.rows);
                            mails.extend(
                                page.rows
                                    .into_iter()
                                    .map(|row| kept::kept_mail(row, account.as_deref())),
                            );
                            continue;
                        }
                        let Some(rows) = store.load(&record) else {
                            whole = false;
                            continue;
                        };
                        found = true;
                        let mut rows = loaded(rows);
                        screened(Some(&store), view, &mut rows);
                        for mut mail in rows {
                            mail.refresh_time();
                            if account.is_some() {
                                mail.account = account.clone();
                            }
                            mails.push(mail);
                        }
                    }
                    listing::sort_newest_first(&mut mails);
                    found.then_some((mails, pages, whole))
                })
                .await;
            this.update(cx, |this, cx| this.stored_read(serial, mails, cx))
                .ok();
        })
        .detach();
        cx.spawn(async move |this, cx| {
            cx.background_executor()
                .timer(Opening::SKELETON_AFTER)
                .await;
            this.update(cx, |this, cx| this.stored_slow(serial, cx))
                .ok();
        })
        .detach();
        serial
    }

    fn opening_now(&self, serial: u64) -> Option<Landing> {
        let opening = self.opening.as_ref().filter(|o| o.serial == serial)?;
        Some(opening.landing(
            self.account_gen,
            self.mailbox,
            self.status == Status::Loading && self.mails.is_empty(),
        ))
    }

    /// The stored list is not read yet: the mailbox goes on screen, loading.
    fn stored_slow(&mut self, serial: u64, cx: &mut Context<Self>) {
        let Some(Landing::Enter) = self.opening_now(serial) else {
            return;
        };
        let Some(opening) = &mut self.opening else {
            return;
        };
        opening.shown = true;
        let view = opening.view;
        self.enter_mailbox(view);
        self.mails.clear();
        self.done.clear();
        self.history.clear();
        self.history_groups.clear();
        self.selected = 0;
        self.status = Status::Loading;
        cx.notify();
    }

    /// The stored list is read: shown, if that mailbox and account are still the ones asked
    /// for and nothing newer has arrived for it meanwhile.
    fn stored_read(&mut self, serial: u64, read: Option<StoredRead>, cx: &mut Context<Self>) {
        let Some(landing) = self.opening_now(serial) else {
            return;
        };
        let Some(view) = self.opening.take().map(|o| o.view) else {
            return;
        };
        let mails = read.map(|(mails, pages, whole)| {
            if landing != Landing::Stale {
                self.kept_pages(view, pages);
                // An account's list was not on disk (in every account's mailbox, one never
                // listed on its own): what shows lacks its mail, so the last check of this
                // mailbox no longer stands, and it is checked as it shows.
                if !whole {
                    self.checked.remove(&self.record_for(view));
                }
            }
            mails
        });
        match landing {
            Landing::Enter => {
                self.enter_mailbox(view);
                self.show_listed(view, mails, cx);
            }
            Landing::Fill => self.show_listed(view, mails, cx),
            Landing::Stale => {}
        }
    }

    /// Where a mailbox read from the kept mail goes on, so "load more" works before it is
    /// checked: the account shown's cursor, or each account's in every account's mailbox.
    fn kept_pages(&mut self, view: View, pages: Vec<(Option<String>, String)>) {
        if view.is_every() {
            let pages: HashMap<String, String> = pages
                .into_iter()
                .filter_map(|(account, next)| Some((account?, next)))
                .collect();
            if !pages.is_empty() {
                self.set_all_pages(view, pages);
            }
        } else if let Some((_, next)) = pages.into_iter().find(|(account, _)| account.is_none()) {
            self.next_pages.insert(view, next);
        }
    }

    /// The mailbox on screen is being checked for mail.
    pub(super) fn fetching(&self) -> bool {
        self.checks.running_for(self.mailbox, &self.query)
    }

    /// A check has its answer, or ran out of time. False when that is no longer wanted.
    pub(super) fn finish_check(&mut self, check: u64, cx: &mut Context<Self>) -> bool {
        if !self.checks.finish(check, self.mailbox, &self.query) {
            return false;
        }
        // Whatever the answer, rows that are already here are not hidden behind the skeleton.
        if self.status == Status::Loading && !self.mails.is_empty() {
            self.loaded();
        }
        cx.notify();
        true
    }

    /// Where the open mailbox's next page starts, if it is to be loaded.
    pub(super) fn more(&self) -> Option<&String> {
        self.next_pages
            .get(&self.mailbox)
            .filter(|_| !self.more_failed.contains(&self.mailbox))
    }

    /// How much has been seen to change. It only grows while an account is shown.
    pub(super) fn changes_seen(&self) -> u64 {
        let connected = self.connection.iter().chain(self.others.values());
        self.feed_changes + connected.map(|client| client.writes()).sum::<u64>()
    }

    /// A mailbox that is already on screen from what is kept. Gmail is asked only if
    /// something changed since it was last checked, or that was a while ago, and the screen
    /// does not say so.
    fn look_again(&mut self, cx: &mut Context<Self>) {
        let changes = self.changes_seen();
        let checked = self.checked.get(&self.record_for(self.mailbox));
        if self.fetching() || checked.is_some_and(|asked| asked.stands(changes)) {
            return;
        }
        self.refresh(cx);
        if self.fetching() {
            self.checks.quiet();
        }
    }

    /// Forgets what was checked and when: the lists it was true of are gone.
    pub(super) fn forget_checked(&mut self) {
        self.checked.clear();
        self.counted = None;
        self.paged.clear();
        self.relisted.clear();
        self.all_inboxes_whole = false;
        self.all_inboxes_reached = false;
        self.all_next.clear();
        self.every_reached.clear();
        self.shifted.clear();
    }

    /// An account came or went (turned on or off, removed): every account's mailboxes kept
    /// so far no longer hold what their accounts do. Their lists in memory go, and their
    /// last checks no longer stand, so each is checked again when it is next shown.
    pub(super) fn forget_every(&mut self) {
        self.cache.retain(|view, _| !view.is_every());
        for record in every_records(self.every_labels.len()) {
            self.checked.remove(&record);
        }
    }

    /// The open mailbox is being checked, and says so.
    pub(super) fn shows_checking(&self) -> bool {
        self.checks.shows_for(self.mailbox, &self.query)
    }

    /// Brings the open mailbox up to date: only what changed since it was last synced when
    /// that is known, otherwise a full fetch of its newest threads. Asked for while it is
    /// being checked, it is checked once more after that (`keep_up`), however many times
    /// it was asked meanwhile.
    pub(super) fn refresh(&mut self, cx: &mut Context<Self>) {
        self.more_failed.remove(&self.mailbox);
        if self.in_scheduled() {
            self.reread_scheduled(cx);
            self.show_scheduled(cx);
            return;
        }
        if self.fetching() {
            self.sync_owed = true;
            return;
        }
        if !self.sync_view(cx) {
            self.fetch_inbox(cx);
        }
    }

    /// Applies Gmail's change feed to the open mailbox. Returns false when it cannot (no
    /// starting point, nothing on screen, or a search-based mailbox) so the caller fetches.
    fn sync_view(&mut self, cx: &mut Context<Self>) -> bool {
        // A mailbox the kept mail has follows the account's whole feed there instead.
        if self.refresh_stored(cx) {
            return true;
        }
        let Some(client) = self.connection.clone() else {
            return false;
        };
        let view = self.mailbox;
        let label_id = match view {
            View::Label(index) => self.labels.get(index).map(|label| label.id.clone()),
            _ => None,
        };
        // The feed names conversations: a list of messages is listed again instead.
        if !view.syncs(label_id.as_deref()) || self.mails.is_empty() || self.messages_in(view) {
            return false;
        }
        let Some(start) = self.synced_to.get(&self.record_for(view)).cloned() else {
            return false;
        };
        if self.fetching() {
            return true;
        }
        let check = self.checks.start(view, &self.query);
        let asked = Asked::now(self.changes_seen());
        let count_ids = listing::count_ids(self.labels.iter().map(|l| l.id.as_str()));
        // Recounted when the feed brings changes. Labels this connection has not counted
        // yet (or not for a while) are counted once the changes are in the list
        // (`count_shown`), not before: on IMAP that can take a while. JMAP's counts are one
        // request, and come with the feed.
        let jmap = self.kind_of(&self.account_id) == Some(AccountKind::Jmap);
        let due = !jmap && listing::counts_due(&*client, &count_ids);
        let count = !due;
        let count_after = due.then(|| count_ids.clone());
        // From this Mac, a list has no token for its next page.
        let (find_page, listed) = (!self.paged.contains(&view), self.mails.len());
        cx.notify();
        let generation = self.account_gen;
        let stamp = self.tally.stamp();
        let store = self.store.clone();
        let stop = self.checks.stop_for(check);
        cx.spawn(async move |this, cx| {
            let result = within_unless(cx.background_executor(), stop, move || {
                // Read before the feed: what it brings into an inbox is screened with it.
                let screen = inbox_like(view)
                    .then(|| store.as_deref().map(crate::blocking::Screen::load))
                    .flatten();
                let synced = listing::sync(
                    &*client,
                    &start,
                    view,
                    label_id.as_deref(),
                    find_page,
                    listed,
                    count,
                    &count_ids,
                )?;
                let listing::Synced {
                    latest,
                    updates,
                    counts,
                    page,
                } = synced;
                anyhow::Ok(((latest, updates, counts, page), label_id, screen))
            })
            .await;
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: this answer is not for it.
                if this.account_gen != generation {
                    return;
                }
                let shown = this.shows_checking();
                if !this.finish_check(check, cx) {
                    return;
                }
                match result {
                    Ok(((latest, updates, counts, page), label_id, screen)) => {
                        this.check_failures = 0;
                        this.synced_to.insert(this.record_for(view), latest);
                        this.checked.insert(this.record_for(view), asked);
                        if let Some(next) = page {
                            this.paged.insert(view);
                            if let Some(next) = next {
                                this.next_pages.insert(view, next);
                            }
                        }
                        if let Some(counts) = counts {
                            this.take_counts(counts, stamp, asked);
                        }
                        if let Some(ids) = count_after {
                            this.count_shown(ids, cx);
                        }
                        // Count only; never log subjects or addresses.
                        eprintln!(
                            "nimbra: {view:?} synced ({} changed threads)",
                            updates.len()
                        );
                        if updates.is_empty() {
                            // Still to be read again, that having failed (`held`).
                            if this.held.is_some() {
                                this.load_selected(cx);
                            }
                            this.persist(cx);
                            this.prefetch(cx);
                            this.keep_up(cx);
                            cx.notify();
                            return;
                        }
                        let mut list: Vec<Mail> = this.mails.clone();
                        listing::apply_updates(&mut list, updates, view, label_id.as_deref());
                        // New mail from a blocked sender is screened (and moved away) by
                        // the notification check, which may run after this: never listed.
                        if let Some(screen) = &screen {
                            screen.drop_rows(view, &mut list);
                        }
                        this.install(list, cx);
                        this.keep_up(cx);
                    }
                    Err(error) if error.is::<mail::HistoryExpired>() => this.fetch_inbox(cx),
                    Err(error) => this.check_failed(shown, error, cx),
                }
            })
            .ok();
        })
        .detach();
        true
    }

    /// `keep_up` in a moment, once however many times it is asked meanwhile.
    fn keep_up_soon(&mut self, cx: &mut Context<Self>) {
        const SETTLE: Duration = Duration::from_secs(1);
        if std::mem::replace(&mut self.keep_up_due, true) {
            return;
        }
        cx.spawn(async move |this, cx| {
            cx.background_executor().timer(SETTLE).await;
            this.update(cx, |this, cx| {
                this.keep_up_due = false;
                this.keep_up(cx);
            })
            .ok();
        })
        .detach();
    }

    /// Brings the open mailbox up to date from the shown account's change feed, if that is
    /// owed and can be done now. Not while a list is loading (its answer may be from before
    /// the change) or a message is being written; then it stays owed, and the next look
    /// does it.
    pub(super) fn keep_up(&mut self, cx: &mut Context<Self>) {
        if !self.sync_owed || self.compose.is_some() || self.fetching() {
            return;
        }
        self.sync_owed = false;
        // A search is not run again by itself, of one account or of every one.
        if self.mailbox.base() == View::Search {
            return;
        }
        // All inboxes cannot be patched from one feed: list it again.
        if self.mailbox.is_every() {
            self.fetch_every(cx);
            self.checks.quiet();
            return;
        }
        if self.sync_view(cx) {
            self.checks.quiet();
            return;
        }
        // An empty list (Inbox Zero) or one with no starting point is listed again, as long
        // as the feed can tell what is in it: a search is not run again by itself.
        let label_id = match self.mailbox {
            View::Label(index) => self.labels.get(index).map(|label| label.id.clone()),
            _ => None,
        };
        if self.connection.is_some() && self.mailbox.syncs(label_id.as_deref()) {
            self.fetch_inbox(cx);
            self.checks.quiet();
        }
    }

    /// Reads, in the background, the content of the newest threads on screen, so opening them
    /// is instant: from the mail kept on this Mac, and only what is not there yet from the
    /// server, saved for after a restart.
    pub(super) fn prefetch(&mut self, cx: &mut Context<Self>) {
        const WORKERS: usize = 4;
        if self.connection.is_none() {
            return;
        }
        if self.prefetching || self.status != Status::Ready {
            return;
        }
        // Each thread with its own account's connection (All inboxes mixes accounts).
        let mut ids = Vec::new();
        let mut accounts = Vec::new();
        let mut sources = Vec::new();
        // The top few only, not the next few that are missing: each check would fetch more.
        for i in self.visible().into_iter().take(PREFETCH_AHEAD) {
            if i == self.selected {
                continue; // the one on show is loaded by itself
            }
            if let Some(mail) = self.mails.get(i).filter(|mail| !mail.loaded)
                && let (Some(id), Some(client)) = (mail.id.clone(), self.client_at(i))
            {
                let account = self.account_of(mail).to_string();
                ids.push(id);
                sources.push((client, self.db_of(&account), mail.row.clone()));
                accounts.push(account);
            }
        }
        if ids.is_empty() {
            return;
        }
        self.prefetching = true;
        let view = self.mailbox;
        let generation = self.account_gen;
        cx.spawn(async move |this, cx| {
            let fetched = within(cx.background_executor(), move || {
                let mut results: Vec<Option<anyhow::Result<Opened>>> =
                    (0..ids.len()).map(|_| None).collect();
                let chunk = ids.len().div_ceil(WORKERS).max(1);
                std::thread::scope(|scope| {
                    for ((ids, sources), out) in ids
                        .chunks(chunk)
                        .zip(sources.chunks(chunk))
                        .zip(results.chunks_mut(chunk))
                    {
                        scope.spawn(move || {
                            for ((id, (client, db, listed)), slot) in
                                ids.iter().zip(sources).zip(out)
                            {
                                *slot = Some(match read_kept(db.as_deref(), listed) {
                                    Some(kept) => Ok(Opened::Kept(kept)),
                                    // Ahead of being asked for: it gives way to the list.
                                    None => nimbra_core::quota::background(|| {
                                        read_row(&**client, id).map(Opened::Fetched)
                                    }),
                                });
                            }
                        });
                    }
                });
                Ok(ids
                    .into_iter()
                    .zip(accounts)
                    .zip(results.into_iter().flatten())
                    .collect::<Vec<_>>())
            })
            .await
            .unwrap_or_default();
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: this answer is not for it.
                if this.account_gen != generation {
                    return;
                }
                this.prefetching = false;
                let mut filled = 0;
                for ((id, account), result) in fetched {
                    match result {
                        Ok(Opened::Kept(kept)) => {
                            this.take_kept(&account, *kept);
                            filled += 1;
                        }
                        Ok(Opened::Fetched(messages)) => {
                            if let Some(row) = this.row_of(&id, &account)
                                && !this.mails[row].loaded
                            {
                                this.mails[row].fill(messages);
                                this.keep_loaded(&account, &this.mails[row]);
                                filled += 1;
                            }
                        }
                        Err(error) if error.is::<mail::SignedOut>() => {
                            this.fail(error, cx);
                            return;
                        }
                        // One thread failing (offline, deleted) does not stop the rest.
                        Err(_) => {}
                    }
                }
                if filled > 0 && this.mailbox == view {
                    // Count only; never log subjects or addresses.
                    eprintln!("nimbra: read {filled} threads ahead");
                    this.cache.insert(view, this.listed_light());
                    this.persist(cx);
                    cx.notify();
                }
            })
            .ok();
        })
        .detach();
    }

    /// Opens the encrypted mail store in the background and, if nothing has arrived from
    /// Gmail yet, shows what was saved last time straight away.
    pub(super) fn open_store(&mut self, cx: &mut Context<Self>) {
        // Ask once for permission to notify about new mail (macOS remembers the answer).
        static ASKED: std::sync::Once = std::sync::Once::new();
        ASKED.call_once(|| {
            crate::notify::show_while_active();
            let test = std::env::var_os("NIMBRA_NOTIFY_TEST").is_some();
            cx.spawn(async move |_, _| crate::notify::start_notifications(test).await)
                .detach();
        });
        self.connect_others(cx);
        if self.store.is_some() {
            self.refresh(cx);
            return;
        }
        // Where the window was left, when it is a mailbox of this account's own: opened
        // straight into, not by way of the Inbox.
        if self.mails.is_empty()
            && self.open_when_listed.is_none()
            && let Some(view) = self
                .restore_place
                .as_ref()
                .and_then(|place| first_view(place, &self.account_id))
        {
            self.restore_place = None;
            if view != self.mailbox {
                self.mailbox = view;
                self.arrival = None;
            }
        }
        let view = self.mailbox;
        let generation = self.account_gen;
        // Read at launch (`prefetch`), for this account, mailbox and connection: shown at
        // once, in the window's first frame.
        if let Some(opened) =
            prefetch::store(&self.account_id, view, self.connection.as_ref(), false)
        {
            self.store_opened(generation, opened, cx);
            return;
        }
        let prefetched = prefetch::running();
        let (account, client) = (self.account_id.clone(), self.connection.clone());
        let read = self.store_read(view, None);
        let reading = self.read_keychain(cx);
        // Started now, not when the main thread is next free (a launch keeps it busy).
        let opened = cx.background_executor().spawn(async move {
            // Still being read from launch: that, not the store a second time.
            match prefetched
                .then(|| prefetch::store(&account, view, client.as_ref(), true))
                .flatten()
            {
                Some(opened) => opened,
                None => read.run(Some(reading)),
            }
        });
        cx.spawn(async move |this, cx| {
            let opened = opened.await;
            this.update(cx, |this, cx| this.store_opened(generation, opened, cx))
                .ok();
        })
        .detach();
    }

    /// What `open_store` reads for the mailbox `view` of the account shown.
    fn store_read(&self, view: View, open: Option<OpenStore>) -> StoreRead {
        StoreRead {
            account: self.account_id.clone(),
            view,
            view_record: self.record_for(view),
            kept_label: self.kept_label(view),
            messages: self.messages_in(view),
            window: kept::window_of(&self.settings, &self.account_id),
            client: self.connection.clone(),
            open,
            others: self.labels_unread_accounts(),
        }
    }

    /// The other accounts on whose labels nothing is known yet (`labels_whole`): read from
    /// their stores with the shown account's (`StoreRead::others`).
    fn labels_unread_accounts(&self) -> Vec<String> {
        self.settings
            .on_accounts()
            .filter(|a| a.id != self.account_id && !self.labels_whole.contains(&a.id))
            .map(|a| a.id.clone())
            .collect()
    }

    /// The other accounts' labels and counts as their stores kept them (`KeptElsewhere`),
    /// taken in at once: every account's labels merged once. Nothing newer is replaced: a
    /// whole list known here (`read_labels`), or counts kept or restored already.
    fn keep_elsewhere(&mut self, elsewhere: Vec<KeptElsewhere>) {
        let mut changed = false;
        for kept in elsewhere {
            let account = kept.account;
            if account == self.account_id || self.settings.is_off(&account) {
                continue;
            }
            if !self.settings.accounts.iter().any(|a| a.id == account) {
                continue;
            }
            if let Some(labels) = kept.labels {
                changed |= self.keep_read_labels(&account, labels);
            }
            if let Some(tally) = kept.tally
                && !self.tallies_kept.contains_key(&account)
            {
                self.restore_tally(&account, tally);
            }
        }
        if changed {
            self.merge_every_labels();
        }
    }

    /// `open_store` for an account switched to whose store is open already (it was
    /// connected while another was shown): read as it is, in the background, without the
    /// keychain or opening it again. What is on screen of it meanwhile (`LeftView`) stays.
    pub(super) fn reopen_store(&mut self, open: OpenStore, cx: &mut Context<Self>) {
        self.connect_others(cx);
        let generation = self.account_gen;
        let read = self.store_read(self.mailbox, Some(open));
        let opened = cx
            .background_executor()
            .spawn(async move { read.run(None) });
        cx.spawn(async move |this, cx| {
            let opened = opened.await;
            this.update(cx, |this, cx| this.store_opened(generation, opened, cx))
                .ok();
        })
        .detach();
    }

    /// Keeps a picture of the open email in the account's store, for the next launch to
    /// open with (`mail_views::FirstLook`).
    pub(super) fn keep_first_look(&mut self) {
        let Some(store) = self.store.clone() else {
            return;
        };
        self.mail_views.keep_first_look(move |kept| {
            if store.save(crate::mail_views::KEPT_LOOK, &kept).is_err() {
                eprintln!("nimbra: could not keep the open email's look");
            }
        });
    }

    /// The store opened (`open_store`): what it kept is shown, and brought up to date.
    fn store_opened(
        &mut self,
        generation: u64,
        opened: anyhow::Result<StoreOpened>,
        cx: &mut Context<Self>,
    ) {
        if self.account_gen != generation {
            return;
        }
        let Ok(StoreOpened {
            view,
            store,
            saved,
            mails,
            next,
            db,
            unsent,
            later,
            snoozed,
            first_look,
            tally,
            elsewhere,
        }) = opened
        else {
            eprintln!("nimbra: mail store unavailable; continuing without it");
            self.inbox_saved_empty = false;
            self.tell_failure(store_unavailable());
            if !self.outbox.changes.is_empty() {
                self.went_offline(cx);
            }
            self.fetch_inbox(cx);
            return;
        };
        // Read after what was handed to the writer until now, not above: a
        // catch-up from before a switch may just have taken what it sent out of it.
        // One that does so from here on is counted (`drop_caught_up`).
        let reading = store.read_soon::<Outbox>("outbox");
        self.outbox_pending = Some(0);
        cx.spawn(async move |this, cx| {
            let read = reading.await.ok().flatten();
            this.update(cx, |this, cx| this.outbox_read(generation, read, cx))
                .ok();
        })
        .detach();
        self.scheduled = later;
        self.snoozed = snoozed;
        if let Some(first) = first_look {
            self.mail_views.set_first_look(first);
        }
        self.store = Some(store);
        self.inbox_rows_saved = None;
        // The counts last known, until the first check: the sidebar, the account's row and
        // the badge show them from launch.
        if let Some(kept) = tally {
            self.restore_tally(&self.account_id.clone(), kept);
        }
        // The other accounts' labels and counts as their stores kept them: every Space's
        // sidebar lists them from its first frame, not as each account connects.
        self.keep_elsewhere(elsewhere);
        // Scheduled follows this account's list, and the others'.
        self.read_scheduled_away(cx);
        // Snoozes kept here for another account, or elsewhere for this one.
        self.refile_snoozes();
        if let Some(db) = db {
            self.db_opened(self.account_id.clone(), db, cx);
        }
        self.scan_contacts(self.account_id.clone(), cx);
        // Not only after a full listing: opening into what is saved often has none.
        self.load_photo(self.account_id.clone(), cx);
        if view == View::Inbox {
            self.inbox_saved_empty = mails.as_ref().is_some_and(Vec::is_empty);
        }
        for job in unsent.jobs {
            self.pick_up_send(job, cx);
        }
        if unsent.incomplete {
            self.tell_failure(t!("sending-recovery-incomplete"));
        }
        if !self.outbox.changes.is_empty() || self.waiting_mail().next().is_some() {
            self.went_offline(cx);
        }
        if !self.scheduled.is_empty() || !self.snoozed.is_empty() {
            self.watch_schedule(cx);
        }
        // Something is already on screen (a sign-in in this session): just refresh.
        if !self.mails.is_empty() || self.mailbox != view {
            self.restore_place = None;
            self.refresh(cx);
            return;
        }
        // Kept in an older rows' format: listed afresh once (`Meta::current`).
        if let Some(saved) = saved.map(Saved::current) {
            if saved.account.contains('@') {
                let generation = self.account_gen;
                self.remember_account(&saved.account, cx);
                if self.account_gen != generation {
                    return;
                }
            }
            self.account = saved.account.into();
            self.me_initials = saved.initials.into();
            // What is saved only fills in: what was counted this session is newer,
            // here or while another account was shown.
            for (label, count) in saved.counts {
                self.counts.entry(label).or_insert(count);
            }
            if let Some(newer) = self.account_counts.get(&self.account_id) {
                self.counts.extend(newer.clone());
            }
            self.labels = saved.labels;
            self.labels_listed = true;
            self.synced_to = saved.synced_to;
        }
        // A fresh JMAP inbox already requests the folders with its sync point.
        if self.kind_of(&self.account_id) == Some(AccountKind::Jmap)
            && view == View::Inbox
            && self.labels.is_empty()
            && mails.as_ref().is_none_or(Vec::is_empty)
        {
            self.refresh_send_as(cx);
        } else {
            self.refresh_labels(true, cx);
        }
        if let Some(mut mails) = mails {
            let shown = self.account_id.clone();
            self.pending.apply(
                view,
                &shown,
                &mut mails,
                false,
                |_| false,
                |m| m.account.clone().unwrap_or_else(|| shown.clone()),
                |a| spaces::in_shown_space(&self.settings, a),
            );
            if mails.is_empty() {
                // Known to be empty, so checking it again needs no loading screen.
                self.cache.insert(view, Vec::new());
            }
            eprintln!("nimbra: opened {} stored threads", mails.len());
            // Where the kept list goes on: "load more" works before any check.
            if let Some(next) = next {
                self.next_pages.insert(view, next);
            }
            self.done = vec![false; mails.len()];
            self.mails = mails;
            self.selected = 0;
            self.loaded();
            self.load_selected(cx);
        }
        // Bring it up to date: only what changed, when the store knows from where.
        self.refresh(cx);
        self.go_back_to_place(cx);
        cx.notify();
    }

    /// Once the account's store is open at launch: the mailbox it was left in, if it was
    /// this account and nothing else was asked for meanwhile (a notification's message).
    /// Every account's mailbox opens at once too, with what the stores open so far keep:
    /// each other account's fills in as its store opens (`other_store_opened`).
    pub(super) fn go_back_to_place(&mut self, cx: &mut Context<Self>) {
        let Some(place) = self.restore_place.as_ref() else {
            return;
        };
        if self.store.is_none() {
            return;
        }
        if place.account != self.account_id || self.open_when_listed.is_some() {
            self.restore_place = None;
            return;
        }
        let Some(place) = self.restore_place.take() else {
            return;
        };
        let view = if let Some(view) = place.plain_view() {
            Some(view)
        } else if let Some(id) = &place.label {
            self.labels
                .iter()
                .position(|l| &l.id == id)
                .map(View::Label)
        } else if let Some(name) = &place.every_label {
            self.refresh_every_labels();
            self.every_labels
                .iter()
                .position(|l| l.name.eq_ignore_ascii_case(name))
                .map(|index| View::every(View::Label(index)))
        } else {
            None
        };
        if let Some(view) = view.filter(|view| *view != self.mailbox) {
            self.select_mailbox(view, cx);
        }
    }

    /// Another account's store opened (at launch, or once it signed in): every account's
    /// mailbox on screen that it takes part in lists again, now with its mail. Listed before
    /// it was open, that mailbox went without it.
    pub(super) fn other_store_opened(&mut self, account: &str, cx: &mut Context<Self>) {
        let view = self.mailbox;
        if !view.is_every() || view.base() == View::Search || self.status == Status::SignedOut {
            return;
        }
        if self
            .every_accounts(view)
            .iter()
            .any(|(id, ..)| id == account)
        {
            self.refresh(cx);
        }
    }

    /// Keeps where the window is (`place.rs`) when it changed, in the background. Not
    /// while last time's place is still to be opened, which it would overwrite. (The first
    /// account's id is empty, so an empty one is an account too.)
    pub(super) fn save_place(&mut self, cx: &mut Context<Self>) {
        if self.restore_place.is_some() || self.status == Status::SignedOut {
            return;
        }
        let Some(mut place) = self.place_now() else {
            return;
        };
        // With it, where each other Space was left.
        let shown = self.settings.active_space_id();
        place.spaces = self
            .space_places
            .iter()
            .filter(|(space, _)| self.settings.spaces_on() && space.as_str() != shown)
            .map(|(space, left)| (space.clone(), left.clone()))
            .collect();
        if self.place_saved.as_ref() == Some(&place) {
            return;
        }
        self.place_saved = Some(place.clone());
        cx.background_spawn(async move { crate::place::save(place) })
            .detach();
    }

    /// Saves the open mailbox and the sidebar state, in the background. Search results are
    /// never stored.
    pub(super) fn persist(&mut self, _cx: &mut Context<Self>) {
        let Some(store) = self.store.clone() else {
            return;
        };
        // All inboxes mixes accounts: it is never saved in any one account's store.
        if matches!(self.mailbox, View::Search | View::Every(_)) || self.status != Status::Ready {
            return;
        }
        // Keep the store small: the newest threads of a mailbox, and the full text of the
        // newest of those (`listing::kept`).
        // Never with a reply on its way shown in its conversation (`outgoing::kept_row`).
        let keepable: Vec<_> = self
            .mails
            .iter()
            .zip(&self.done)
            .filter(|(_, done)| !**done)
            .filter(|(mail, _)| !mail.id.as_deref().is_some_and(super::composer::made_up))
            .take(listing::KEEP_THREADS)
            .map(|(mail, _)| super::outgoing::kept_row(&mail.row))
            .collect();
        let rows = listing::kept(keepable.iter().map(|row| &**row));
        // The Inbox is saved on every check, with the text of its newest threads: not
        // again when none of its rows changed since it was (`rows_print`).
        let record = self.record_for(self.mailbox);
        let inbox_print = (self.mailbox == View::Inbox).then(|| rows_print(&record, &rows));
        // Saved again now and then all the same: a write that failed (its error is only
        // logged) is made again, and never left behind the sync point saved with it.
        let unchanged = inbox_print.as_ref().is_some_and(|print| {
            self.inbox_rows_saved.as_ref().is_some_and(|saved| {
                std::sync::Weak::as_ptr(&saved.store) == Arc::as_ptr(&store)
                    && saved.print.hash == print.hash
                    && saved.when.elapsed() < ROWS_SAVED_FOR
            })
        });
        if self.mailbox == View::Inbox && !unchanged {
            self.inbox_saved_empty = rows.is_empty();
            self.inboxes_saved_empty
                .insert(self.account_id.clone(), rows.is_empty());
        }
        let saved = Saved {
            account: self.account.to_string(),
            initials: self.me_initials.to_string(),
            counts: self.counts.clone(),
            labels: self.labels.clone(),
            synced_to: self.synced_to.clone(),
            rows: nimbra_core::listing::ROWS,
        };
        // Written in turn on the store's thread, which also turns them into JSON. The list
        // first: a sync point ahead of its list would miss what changed. A mailbox the kept
        // mail has needs no record of its own (it is read from there), but for the Inbox,
        // whose record says at launch, before any store opens, whether it is empty.
        if (!self.lists_kept(self.mailbox) || self.mailbox == View::Inbox) && !unchanged {
            self.inbox_rows_saved = inbox_print.map(|print| RowsSaved {
                store: Arc::downgrade(&store),
                print,
                when: std::time::Instant::now(),
            });
            store.save_soon(&record, rows);
        }
        store.save_soon("meta", saved);
    }

    /// Shows a thread from a notification ("acct:<account>:<thread>", or a bare id for the
    /// account shown): stays in the inbox on screen if that lists it (All inboxes, a split
    /// tab that takes it, its account's Inbox), else goes to its account's Inbox (All
    /// inboxes for another account's), and opens it. If the list does not have it yet, it
    /// is fetched by its id and put in, and it opens as soon as a listing has it.
    pub(super) fn open_thread(&mut self, id: String, cx: &mut Context<Self>) {
        if self.compose.is_some() {
            // Leave a message being written alone; just bring the app forward.
            return;
        }
        let (account, thread) = match id
            .strip_prefix("acct:")
            .and_then(|rest| rest.split_once(':'))
        {
            Some((account, thread)) => (account.to_string(), thread.to_string()),
            None => (self.account_id.clone(), id),
        };
        // The sample's arrivals (`sample_spaces.rs`).
        if self.open_sample_thread(&account, &thread, cx) {
            return;
        }
        // An account of another Space: that Space first, on that account.
        self.show_space_of(&account, cx);
        let shown = account == self.account_id;
        // "more" stands for several new threads: their inbox is the answer.
        let labels = if thread == "more" {
            vec!["INBOX".to_string()]
        } else {
            self.known_labels(&account, &thread)
                .unwrap_or_else(|| vec!["INBOX".to_string()])
        };
        let go = notification_view(self.mailbox, &self.account_id, &account, &labels);
        if let Some(view) = go {
            self.select_mailbox_now(view, cx);
        }
        self.unread_only = false;
        if thread == "more" {
            if go.is_none() {
                self.refresh(cx);
            }
            return;
        }
        if self.open_listed(&account, &thread, cx) {
            return;
        }
        self.open_when_listed = Some(Wanted {
            account,
            id: thread,
            listings: Wanted::LISTINGS,
        });
        self.fetch_wanted(cx);
        // Opened when it is listed, so it has to be listed again.
        if shown || !self.fetching() {
            self.refresh(cx);
        }
    }

    /// The labels of a thread as the app has it (on screen or in a mailbox kept in memory).
    fn known_labels(&self, account: &str, id: &str) -> Option<Vec<String>> {
        let shown = self.account_id.as_str();
        let on_screen = self.mails.iter().map(|m| (m, self.account_of(m)));
        // A row that names no account is the shown account's.
        let kept = self
            .cache
            .values()
            .flatten()
            .map(|m| (m, m.account.as_deref().unwrap_or(shown)));
        let found: Vec<(&Mail, &str)> = on_screen
            .chain(kept)
            .filter(|(_, whose)| *whose == account)
            .collect();
        found
            .iter()
            .find(|(m, _)| m.id.as_deref() == Some(id))
            .or_else(|| found.iter().find(|(m, _)| same_conversation(m, id)))
            .map(|(m, _)| m.labels.clone())
    }

    /// The thread a notification asked for (`open_when_listed`), when the list does not
    /// have it yet (the server's listing lags, or the list is a stored copy): fetched by its
    /// id from its own account, put in its inbox as a new arrival is, and opened.
    fn fetch_wanted(&mut self, cx: &mut Context<Self>) {
        let Some(wanted) = self.open_when_listed.clone() else {
            return;
        };
        let Some(client) = self.client_for(Some(&wanted.account)) else {
            return;
        };
        cx.spawn(async move |this, cx| {
            let id = wanted.id.clone();
            let found = cx
                .background_executor()
                .spawn(async move { client.summary(&id, false) })
                .await;
            let Ok(summary) = found else {
                return; // offline, or gone: the listings may still have it
            };
            this.update(cx, |this, cx| {
                let still = this
                    .open_when_listed
                    .as_ref()
                    .is_some_and(|w| w.account == wanted.account && w.id == wanted.id);
                if !still || !summary.labels.iter().any(|l| l == "INBOX") {
                    return;
                }
                this.arrived(&wanted.account, vec![Mail::from_summary(summary)], cx);
                if this.open_listed(&wanted.account, &wanted.id, cx) {
                    this.open_when_listed = None;
                }
            })
            .ok();
        })
        .detach();
    }

    /// New threads in an account's inbox (`arrivals`), put in its Inbox, the split tabs
    /// that take them and All inboxes now, before their notifications show, rather than at
    /// the next listing: on screen if one of those is, and kept (`pending`) for when one is
    /// opened, from memory or the store.
    pub(super) fn arrived(&mut self, account: &str, rows: Vec<Mail>, cx: &mut Context<Self>) {
        let mut rows = rows;
        // A reply to a snoozed thread brought it back: its snooze is over now, whatever is
        // on screen, so it does not come back again at its time.
        let theirs: Vec<Mail> = rows
            .iter()
            .map(|m| {
                let mut m = m.clone();
                m.account.get_or_insert_with(|| account.to_string());
                m
            })
            .collect();
        self.unsnooze_answered(&theirs);
        // The change feed's arrivals are conversations: a list of messages is never given
        // one; the check that follows the feed lists the new messages instead.
        if self.messages_in(View::Inbox) {
            rows.retain(|m| m.id.as_deref().is_some_and(mail::is_message_row));
        }
        if rows.is_empty() {
            return;
        }
        for mail in &rows {
            self.pending.add(View::Inbox, account, mail);
            for split in SPLIT_TABS {
                if split.holds(&mail.labels, None) == Some(true) {
                    self.pending.add(split, account, mail);
                }
            }
        }
        let shown = self.account_id.clone();
        // Every account's mailboxes list only the Space shown's: another Space's new mail
        // waits in `pending` for its own (`spaces::in_shown_space`).
        let lists = |view: View| {
            inbox_like(view)
                && if view.is_every() {
                    spaces::in_shown_space(&self.settings, account)
                } else {
                    account == shown
                }
        };
        // The lists kept in memory for a return, which a switch of account keeps too.
        let kept: Vec<View> = self
            .cache
            .keys()
            .copied()
            .filter(|view| *view != self.mailbox && lists(*view))
            .collect();
        for view in kept {
            if let Some(list) = self.cache.get_mut(&view) {
                self.pending.apply(
                    view,
                    &shown,
                    list,
                    false,
                    |_| false,
                    |m| m.account.clone().unwrap_or_else(|| shown.clone()),
                    |a| spaces::in_shown_space(&self.settings, a),
                );
            }
        }
        let here = lists(self.mailbox);
        if !here || self.status != Status::Ready {
            return;
        }
        let mut fresh = self.listed();
        self.pending.apply(
            self.mailbox,
            &shown,
            &mut fresh,
            false,
            |_| false,
            |m| m.account.clone().unwrap_or_else(|| shown.clone()),
            |a| spaces::in_shown_space(&self.settings, a),
        );
        // Put in as a listing would be, without counting as one: what is kept in `pending`
        // stays until Gmail's own listing agrees, and a notice on screen stays up. A
        // thread asked for stays asked for.
        let pending = std::mem::take(&mut self.pending);
        let notice = self.notice.clone();
        let wanted = self.open_when_listed.take();
        self.install(fresh, cx);
        self.pending = pending;
        self.notice = notice;
        if self.open_when_listed.is_none() {
            self.open_when_listed = wanted;
        }
        cx.notify();
    }

    /// A snoozed thread of `account` came back (`wake_due`, or another account's check):
    /// in its inbox now, unread, as a new arrival is (`arrived`); out of Snoozed and
    /// Reminders; and counted in its inbox's unread number, which was read before it woke.
    pub(super) fn woke(&mut self, account: &str, item: &Snooze, cx: &mut Context<Self>) {
        let shown = self.account_id.clone();
        let mut mail = Mail::from(item.mail.clone());
        mail.unread = true;
        for label in ["INBOX", "UNREAD"] {
            if !mail.labels.iter().any(|l| l == label) {
                mail.labels.push(label.into());
            }
        }
        // Not in Snoozed or Reminders any more, on screen or kept for a return.
        let gone = |m: &Mail| {
            m.id.as_deref() == Some(item.thread_id.as_str())
                && m.account.as_deref().unwrap_or(&shown) == account
        };
        for view in [View::Snoozed, View::Reminders] {
            for kept in [view, View::every(view)] {
                if kept != self.mailbox
                    && let Some(list) = self.cache.get_mut(&kept)
                {
                    list.retain(|m| !gone(m));
                }
            }
        }
        if matches!(self.mailbox.base(), View::Snoozed | View::Reminders) {
            for index in 0..self.mails.len() {
                if gone(&self.mails[index]) {
                    self.done[index] = true;
                    self.picked.remove(&index);
                }
            }
            if self.done.get(self.selected) == Some(&true) {
                self.selected = self.visible().first().copied().unwrap_or(0);
                self.load_selected(cx);
            }
        }
        // Its inbox has one more unread thread; its other labels too, unless it was unread
        // already (and so counted there).
        let was_unread = item.mail.unread;
        let counted = |counts: &mut HashMap<String, (u32, u32)>| {
            for label in mail.labels.iter().filter(|l| *l != "UNREAD") {
                if (label == "INBOX" || !was_unread)
                    && let Some((unread, _)) = counts.get_mut(label)
                {
                    *unread += 1;
                }
            }
        };
        // Still in the list, hidden since it was snoozed from here (kept for Undo): it is back,
        // so it shows again and is no longer the snooze's to undo.
        if !matches!(self.mailbox.base(), View::Snoozed | View::Reminders)
            && let Some(index) = self.mails.iter().position(&gone)
            && self.done.get(index) == Some(&true)
        {
            if let Some(position) = self.history.iter().position(|&row| row == index) {
                self.forget_cleared(position, cx);
            }
            self.removed_by
                .remove(&(item.thread_id.clone(), account.to_string()));
            self.done[index] = false;
            self.mails[index].unread = true;
            self.mails[index].labels = mail.labels.clone();
        }
        // Listing messages one by one: its messages hidden here since it was snoozed show
        // again, and the next check lists them (never the conversation's row among them).
        let messages = self.messages_in(View::Inbox);
        if messages && !matches!(self.mailbox.base(), View::Snoozed | View::Reminders) {
            let of_it = |m: &Mail| {
                m.id.as_deref().is_some_and(|id| {
                    mail::is_message_row(id) && mail::thread_of_row(id) == item.thread_id
                }) && m.account.as_deref().unwrap_or(&shown) == account
            };
            while let Some(index) = (0..self.mails.len())
                .find(|&i| self.done.get(i) == Some(&true) && of_it(&self.mails[i]))
            {
                if let Some(position) = self.history.iter().position(|&row| row == index) {
                    self.forget_cleared(position, cx);
                }
                if let Some(id) = self.mails[index].id.clone() {
                    self.removed_by.remove(&(id, account.to_string()));
                }
                self.done[index] = false;
                self.mails[index].unread = true;
                for label in ["INBOX", "UNREAD"] {
                    if !self.mails[index].labels.iter().any(|l| l == label) {
                        self.mails[index].labels.push(label.into());
                    }
                }
            }
        }
        self.tally.touch(account);
        if account == shown {
            counted(&mut self.counts);
        } else {
            if let Some(unread) = self.account_unread.get_mut(account) {
                *unread += 1;
            }
            if let Some(counts) = self.account_counts.get_mut(account) {
                counted(counts);
            }
        }
        if !messages {
            self.arrived(account, vec![mail], cx);
        }
    }

    /// Opens the thread with this id of `account` if it is in the list. Returns whether it
    /// was. By both: two accounts' threads can have the same id.
    /// A thread's id finds, in a list of messages, its newest message listed (the list is
    /// newest first); a message's (`mail::message_row_id`), in a list of conversations, its
    /// conversation: a notification opens what it is about in either.
    pub(super) fn open_listed(&mut self, account: &str, id: &str, cx: &mut Context<Self>) -> bool {
        let theirs = |m: &Mail| self.account_of(m) == account;
        let Some(index) = self
            .mails
            .iter()
            .position(|m| m.id.as_deref() == Some(id) && theirs(m))
            .or_else(|| {
                self.mails
                    .iter()
                    .zip(&self.done)
                    .position(|(m, done)| !done && same_conversation(m, id) && theirs(m))
            })
        else {
            return false;
        };
        if self.done.get(index) == Some(&true) {
            return false;
        }
        self.open(index);
        self.open_selected(cx);
        self.show_list(false, cx);
        cx.notify();
        true
    }

    /// Reads Gmail's change feed every 30 seconds while the app is open: shows a
    /// notification for each thread with a new unread message in the inbox, and applies
    /// any change to the open mailbox.
    pub(super) fn watch_for_mail(&mut self, cx: &mut Context<Self>) {
        const EVERY: Duration = Duration::from_secs(30);
        cx.spawn(async move |this, cx| {
            // The first look happens as soon as the account is ready, so it only takes stock
            // of what is already unread; anything arriving after that is announced.
            let mut first = true;
            let mut failed = false;
            let mut unready_since = None;
            // Waits on the server left running by a switch (each ends within its slice), by
            // connection: switched back to one, its wait is taken up again rather than a
            // second started beside it, as whichever of two sees a change first takes it.
            let mut left_waiting: Vec<(Arc<mail::Client>, LeftWait)> = Vec::new();
            loop {
                let (ready, interval, cooling) = this
                    .update(cx, |this, _| {
                        (
                            this.connection.is_some(),
                            nimbra_core::watching::check_interval(this.settings.check_every),
                            this.cooling_left(&this.account_id),
                        )
                    })
                    .unwrap_or((false, EVERY, None));
                let waiting = if ready {
                    unready_since = None;
                    Duration::ZERO
                } else {
                    unready_since
                        .get_or_insert_with(std::time::Instant::now)
                        .elapsed()
                };
                let wait = watch_wait(first, ready, waiting, failed, interval, cooling);
                // Until the next look, unless the server says sooner that something changed
                // (IMAP IDLE / JMAP push). Providers that cannot say return at once: the rest
                // is waited. Wall-clock time is checked beside Instant because Instant pauses
                // during macOS sleep.
                let began = std::time::Instant::now();
                let began_wall = std::time::SystemTime::now();
                let start_gen = this.update(cx, |this, _| this.account_gen).ok();
                loop {
                    let current_wait = if !ready || first {
                        wait
                    } else {
                        this.update(cx, |this, _| {
                            let every =
                                nimbra_core::watching::check_interval(this.settings.check_every);
                            every.max(this.cooling_left(&this.account_id).unwrap_or_default())
                        })
                        .unwrap_or(wait)
                    };
                    let elapsed =
                        wall_elapsed(began.elapsed(), began_wall.elapsed().ok(), current_wait);
                    let left = current_wait.saturating_sub(elapsed);
                    if left.is_zero() {
                        break;
                    }
                    let slice = left.min(nimbra_core::watching::SLICE);
                    let current = this
                        .update(cx, |this, _| (this.account_gen, this.connection.clone()))
                        .ok();
                    let Some((generation, client)) = current else {
                        break;
                    };
                    if Some(generation) != start_gen {
                        break;
                    }
                    let sliced = std::time::Instant::now();
                    let (woke, switched) = match client {
                        Some(client) => {
                            let left = left_waiting
                                .iter()
                                .position(|(waited, _)| Arc::ptr_eq(waited, &client));
                            let mut waiting = match left {
                                Some(at) => left_waiting.swap_remove(at).1,
                                None => {
                                    let waiter = client.clone();
                                    Box::pin(
                                        cx.background_executor()
                                            .spawn(async move { waiter.wait_for_change(slice) }),
                                    )
                                }
                            };
                            // Those that ended are let go: their accounts are checked by
                            // `watch_other_accounts`.
                            left_waiting.retain_mut(|(_, wait)| {
                                futures::FutureExt::now_or_never(wait.as_mut()).is_none()
                            });
                            loop {
                                let mut answer = None;
                                crate::integration::pause(async {
                                    answer = Some(waiting.as_mut().await);
                                })
                                .await;
                                if let Some(woke) = answer {
                                    break (woke, false);
                                }
                                // Cut short. Accounts switched: the account shown now is
                                // watched at once, not after the rest of the one left's
                                // slice (whose wait ends by itself; it is checked in the
                                // background meanwhile). Otherwise (the Mac woke, the network
                                // changed) the same wait goes on.
                                let now = this.update(cx, |this, _| this.account_gen).ok();
                                if now != Some(generation) {
                                    left_waiting.push((client.clone(), waiting));
                                    break (false, true);
                                }
                            }
                        }
                        None => (false, false),
                    };
                    if woke || switched {
                        break;
                    }
                    // Cut short when the Mac wakes, the network changes, or accounts switch.
                    if crate::integration::pause(
                        cx.background_executor()
                            .timer(slice.saturating_sub(sliced.elapsed())),
                    )
                    .await
                    {
                        break;
                    }
                }
                let Ok(client) = this.update(cx, |this, _| {
                    this.connection
                        .clone()
                        .map(|c| (c, this.account_gen, this.account_id.clone()))
                }) else {
                    break; // the window is gone
                };
                // The account checked, kept for its notifications: another may be shown by then.
                let Some((client, generation, account)) = client else {
                    continue; // not signed in or still connecting
                };
                // The label list too, now and then: Gmail's change feed does not carry it.
                this.update(cx, |this, cx| this.refresh_labels(false, cx))
                    .ok();
                let from = this
                    .update(cx, |this, _| this.notify_feeds.get(&account).cloned())
                    .ok()
                    .flatten();
                // Its own folders looked at for new mail on every check, while it notifies.
                let watch = this
                    .update(cx, |this, _| this.notifies_filed())
                    .unwrap_or(false);
                client.watch_elsewhere(watch);
                let asked = from.clone();
                let check = {
                    let client = client.clone();
                    within(cx.background_executor(), move || {
                        match from {
                            // First look: just remember where the feed is now.
                            None => client.profile().map(|(_, at)| (at, None, false)),
                            Some(from) => match client.history(&from) {
                                Ok(changes) => Ok((changes.latest.clone(), Some(changes), false)),
                                Err(error) if error.is::<mail::HistoryExpired>() => {
                                    client.profile().map(|(_, at)| (at, None, true))
                                }
                                Err(error) => Err(error),
                            },
                        }
                    })
                    .await
                };
                failed = check.is_err();
                this.update(cx, |this, cx| {
                    this.feed_checked(&account, check.as_ref().err(), cx)
                })
                .ok();
                let Ok((at, changes, expired)) = check else {
                    continue; // offline, timed out or signed out: try again next time
                };
                first = false;
                let (fresh, filed, store, notify_filed) = this
                    .update(cx, |this, cx| {
                        let notify_filed = this.notifies_filed();
                        // Account removed or signed out meanwhile: nothing to update.
                        if this.client_for(Some(&account)).is_none() {
                            return (Vec::new(), Vec::new(), None, notify_filed);
                        }
                        // Checked meanwhile from the same place by the other accounts' loop
                        // (around a switch): what came in was told there, and its place is
                        // as far or further.
                        if this.notify_feeds.get(&account) != asked.as_ref() {
                            return (Vec::new(), Vec::new(), None, notify_filed);
                        }
                        let store = this.store_of(&account);
                        this.notify_feeds.insert(account.clone(), at);
                        // Its own folders' unread, for a badge that counts them.
                        this.count_elsewhere(Some(&account), cx);
                        let changed = changes.as_ref().is_some_and(|c| !c.threads.is_empty());
                        let same_shown = this.account_gen == generation;
                        if same_shown {
                            if changed || expired {
                                this.feed_changes += 1;
                                this.sync_owed = true;
                            }
                            // First look, just after the account was opened: mail that arrived
                            // while its list was loading is behind this point, and no later look
                            // would bring it. All inboxes is listed afresh anyway.
                            if changes.is_none() && !this.mailbox.is_every() {
                                this.sync_owed = true;
                            }
                            this.keep_up(cx);
                        } else if (changed || expired) && this.mailbox.is_every() {
                            this.feed_changes += 1;
                            this.sync_owed = true;
                            this.keep_up(cx);
                        }
                        let Some(changes) = changes else {
                            // First look (or expired): what blocked senders left in the inbox.
                            if same_shown {
                                this.sweep_blocked(this.account_id.clone(), cx);
                            }
                            return (Vec::new(), Vec::new(), store, notify_filed);
                        };
                        // Mail filed in the account's own folders: screened, and with Notify
                        // about: All folders told about.
                        let filed = if this.screens_filed() {
                            changes.new_unread_elsewhere
                        } else {
                            Vec::new()
                        };
                        (changes.new_unread_inbox, filed, store, notify_filed)
                    })
                    .unwrap_or_default();
                if fresh.is_empty() && filed.is_empty() {
                    continue;
                }
                let pictures = this
                    .update(cx, |this, _| {
                        this.settings
                            .notifies_account(&account)
                            .then(|| this.notification_pictures())
                    })
                    .ok()
                    .flatten();
                // Blocked senders' mail is moved away first, and never notifies.
                let Ok((rows, alerts)) = within(cx.background_executor(), move || {
                    // Sender and subject for the first few; the rest are summed up.
                    let news = news_of(&*client, store.as_deref(), &fresh, filed, notify_filed);
                    let rows = arrivals(&*client, &news, &fresh);
                    let alerts = pictures.map(|pictures| {
                        let faces = faces_of(&news.named, pictures.as_ref());
                        (news, faces)
                    });
                    Ok((rows, alerts))
                })
                .await
                else {
                    continue;
                };
                this.update(cx, |this, cx| {
                    if this.client_for(Some(&account)).is_none() {
                        return;
                    }
                    // In the lists first, so the notification opens a thread that is there.
                    this.arrived(&account, rows, cx);
                    if let Some((news, faces)) = alerts {
                        deliver_new_mail(
                            &this.settings,
                            &account,
                            &news,
                            &faces,
                            crate::notify::show_from,
                        );
                    }
                })
                .ok();
            }
        })
        .detach();
    }

    /// The accounts that are not shown: their change feeds are read on the same schedule
    /// as the shown one's, for notifications, unread counts and All inboxes; and the
    /// snoozes and scheduled sends kept in their stores are carried out when due.
    pub(super) fn watch_other_accounts(&mut self, cx: &mut Context<Self>) {
        const EVERY: Duration = Duration::from_secs(30);
        cx.spawn(async move |this, cx| {
            // Take stock soon after launch so secondary accounts do not sit unmonitored for
            // a full check interval before establishing their baseline cursors.
            let mut first = true;
            let launched = std::time::Instant::now();
            // Own each check until it finishes. A slow queue skips only its own
            // next tick and cannot start another copy of the same work.
            let mut active: HashMap<String, gpui::Task<()>> = HashMap::new();
            loop {
                let wait = if first {
                    Duration::from_secs(3)
                } else {
                    this.update(cx, |this, _| {
                        let every =
                            nimbra_core::watching::check_interval(this.settings.check_every);
                        // Sooner while changes wait there for a connection.
                        let waiting = !this.away_waiting.is_empty();
                        if waiting {
                            crate::outbox::RETRY_EVERY
                        } else {
                            every
                        }
                    })
                    .unwrap_or(EVERY)
                };
                crate::integration::pause(cx.background_executor().timer(wait)).await;
                let Ok(others) = this.update(cx, |this, _| this.others.clone()) else {
                    break;
                };
                // Until they have connected, or a minute after launch: one account alone,
                // or one that never connects, is not looked for every few seconds.
                if !others.is_empty() || launched.elapsed() >= Duration::from_secs(60) {
                    first = false;
                }
                active.retain(|_, task| !task.is_ready());
                for (id, client) in others {
                    if active.contains_key(&id) {
                        continue;
                    }
                    let this = this.clone();
                    let key = id.clone();
                    let task = cx.spawn(async move |cx| {
                        Self::check_other_account(this, cx, id, client).await;
                    });
                    active.insert(key, task);
                }
                // What the other accounts' stores sent meanwhile leaves Scheduled: read each
                // time, without waiting on the checks still out.
                this.update(cx, |this, cx| this.read_scheduled_away(cx))
                    .ok();
            }
        })
        .detach();
    }

    /// Keep the queue and feed in order for this account, without waiting
    /// on any other account before applying its arrivals.
    async fn check_other_account(
        this: gpui::WeakEntity<Self>,
        cx: &mut gpui::AsyncApp,
        id: String,
        client: Arc<mail::Client>,
    ) {
        let ready = this.update(cx, |this, _| {
            this.others
                .get(&id)
                .is_some_and(|now| Arc::ptr_eq(now, &client))
                && this.cooling_left(&id).is_none()
        });
        if !matches!(ready, Ok(true)) {
            return;
        }
        Self::catch_up_away(&this, cx, &id, &client).await;
        let setup = this.update(cx, |this, _| {
            // Shown meanwhile (switched to), or signed out: not this loop's.
            let still_away = this
                .others
                .get(&id)
                .is_some_and(|now| Arc::ptr_eq(now, &client));
            (still_away && this.cooling_left(&id).is_none()).then(|| {
                // A store can hold scheduled mail for another account.
                let mut connected = this.others.clone();
                if let Some(client) = &this.connection {
                    connected.insert(this.account_id.clone(), client.clone());
                }
                (
                    connected,
                    this.writes.clone(),
                    this.notify_feeds.get(&id).cloned(),
                    this.other_stores.get(&id).cloned(),
                    this.db_of(&id),
                    this.account_labels.get(&id).cloned(),
                    this.tally.stamp(),
                    this.settings
                        .notifies_account(&id)
                        .then(|| this.notification_pictures()),
                    this.screens_filed(),
                    this.notifies_filed(),
                )
            })
        });
        let Ok(Some((
            connected,
            writes,
            from,
            store,
            db,
            labels,
            stamp,
            pictures,
            screen_filed,
            notify_filed,
        ))) = setup
        else {
            return;
        };
        client.watch_elsewhere(notify_filed);
        // Not shown: none of its mailboxes is open.
        client.watch_open(None);
        let asked = from.clone();
        let account = id.clone();
        let current = client.clone();
        let executor = cx.background_executor().clone();
        let checked = within(&executor, move || {
            let swept = from.is_none();
            let (at, fresh, filed, changed) = match from {
                None => (client.profile()?.1, Vec::new(), Vec::new(), false),
                Some(from) => match client.history(&from) {
                    Ok(changes) => (
                        changes.latest.clone(),
                        changes.new_unread_inbox,
                        if screen_filed {
                            changes.new_unread_elsewhere
                        } else {
                            Vec::new()
                        },
                        !changes.threads.is_empty(),
                    ),
                    Err(error) if error.is::<mail::HistoryExpired>() => {
                        (client.profile()?.1, Vec::new(), Vec::new(), true)
                    }
                    Err(error) => return Err(error),
                },
            };
            // Its labels as its store last kept them, when not listed this
            // session (`read_labels`).
            let labels = labels.filter(|l| !l.is_empty()).unwrap_or_else(|| {
                store
                    .as_ref()
                    .and_then(|store| store.load::<Saved>("meta"))
                    .map(|saved| saved.labels)
                    .unwrap_or_default()
            });
            let ids = listing::count_ids(labels.iter().map(|l| l.id.as_str()));
            let counts = catch_up_other(&*client, db.as_deref(), &ids, changed);
            // Blocked senders: moved away, and no notification.
            if swept && let Some(store) = &store {
                crate::blocking::sweep(&*client, store);
            }
            let news = news_of(&*client, store.as_deref(), &fresh, filed, notify_filed);
            let rows = arrivals(&*client, &news, &fresh);
            // The inbox's, from the counts when they were just asked (not
            // when blocked mail was just swept out of it).
            let unread = counts
                .as_ref()
                .filter(|_| !swept)
                .and_then(|counts| counts.get("INBOX"))
                .map_or_else(|| listing::inbox_unread(&*client), |c| c.0);
            let alerts = pictures.map(|pictures| {
                let faces = faces_of(&news.named, pictures.as_ref());
                (news, faces)
            });
            // Snoozes and scheduled sends kept with this account, and how
            // many of those may have gone without the server saying so.
            let mut unsure = 0;
            let mut scheduled_changed = false;
            let woken = store.as_ref().map_or_else(Vec::new, |store| {
                nimbra_core::snooze::carry_out_due_with_report(
                    &account,
                    store,
                    &connected,
                    || writes.begin(),
                    |report| {
                        scheduled_changed = true;
                        if report == scheduled::SendReport::Unknown {
                            unsure += 1;
                        }
                    },
                )
            });
            let woken = (woken, unsure, scheduled_changed);
            anyhow::Ok((at, alerts, changed, unread, woken, rows, counts))
        })
        .await;
        // What its store did (snoozes woken, scheduled mail sent) is done whatever its
        // connection is by now; only the feed's answer belongs to the one that asked.
        let (checked, kept) = match checked {
            Ok((at, alerts, changed, unread, kept, rows, counts)) => {
                (Ok((at, alerts, changed, unread, rows, counts)), Some(kept))
            }
            Err(error) => (Err(error), None),
        };
        this.update(cx, |this, cx| {
            // A switch keeps the client. A sign-out or new connection
            // invalidates both successful results and late errors.
            let current_now = this
                .client_for(Some(&id))
                .is_some_and(|now| Arc::ptr_eq(&now, &current));
            let mut feed = None;
            if current_now {
                this.feed_checked(&id, checked.as_ref().err(), cx);
                if let Ok((at, alerts, changed, unread, rows, counts)) = checked {
                    // Checked meanwhile from the same place by the shown account's loop
                    // (around a switch): what came in was told there, so it is not told
                    // twice, and the place it reached is not taken back.
                    let told = this.notify_feeds.get(&id) != asked.as_ref();
                    let (alerts, rows) = if told {
                        (None, Vec::new())
                    } else {
                        this.notify_feeds.insert(id.clone(), at);
                        (alerts, rows)
                    };
                    // Not over a change made here since it was asked.
                    if this.tally.fresh(&id, stamp) {
                        this.account_unread.insert(id.clone(), unread);
                        if let Some(counts) = counts {
                            crate::tally::keep(
                                &this.account_id,
                                &id,
                                counts,
                                &mut this.counts,
                                &mut this.account_counts,
                            );
                        }
                        this.keep_tally(&id);
                    }
                    this.count_elsewhere(Some(&id), cx);
                    feed = Some((alerts, changed, rows));
                }
            }
            // Still signed in, whichever connection it has now.
            if let Some((woken, unsure, scheduled_changed)) = kept
                && this.keeps(&id)
            {
                if scheduled_changed {
                    this.read_scheduled_away(cx);
                }
                if !woken.is_empty() {
                    // Its store's list changed: the chips and Snoozed follow it.
                    this.reread_snoozed_of(id.clone(), cx);
                }
                // Never sent again by itself: in Drafts, off the schedule.
                if unsure > 0 {
                    this.tell_failure(t!("scheduling-maybe-sent", n = unsure));
                }
                // In its inbox (and All inboxes) now, not at the next check, and
                // counted: the unread number above was read before it woke.
                for item in &woken {
                    let whose = super::threads::owner_of(item, &id).to_string();
                    this.woke(&whose, item, cx);
                }
                if this.settings.notifications {
                    // Back from a snooze, as when the account is the one shown.
                    for item in &woken {
                        let whose = item.mail.account.as_deref().unwrap_or(&id);
                        crate::notify::show(
                            &format!("acct:{whose}:{}", item.thread_id),
                            &if item.no_reply {
                                t!("app-mailbox-no-reply-yet")
                            } else {
                                t!("app-mailbox-back-from-snooze")
                            },
                            &item.mail.subject,
                            this.settings.notify_sound,
                        );
                    }
                }
            }
            if let Some((alerts, changed, rows)) = feed {
                if changed {
                    this.feed_changes += 1;
                }
                // In All inboxes first, so the notification opens a thread that is there.
                this.arrived(&id, rows, cx);
                if let Some((news, faces)) = alerts {
                    deliver_new_mail(&this.settings, &id, &news, &faces, crate::notify::show_from);
                }
                if changed && this.mailbox.is_every() && this.mailbox.base() != View::Search {
                    // Listed again once for the accounts whose answers come in together.
                    this.sync_owed = true;
                    this.keep_up_soon(cx);
                }
            }
            cx.notify();
        })
        .ok();
    }

    pub(super) fn fetch_inbox(&mut self, cx: &mut Context<Self>) {
        // Scheduled is listed from this Mac's lists: nothing to fetch.
        if self.in_scheduled() {
            self.show_scheduled(cx);
            return;
        }
        if self.mailbox.base() == View::Search && self.search_kept_only(cx) {
            return;
        }
        if self.mailbox.is_every() {
            self.fetch_every(cx);
            return;
        }
        // Listed from the kept mail (and kept, the first time), when it keeps the mailbox.
        if self.refresh_stored(cx) {
            return;
        }
        let Some(client) = self.connection.clone() else {
            return;
        };
        // The loading screen is only for a mailbox never listed before; one known to be
        // empty keeps showing as empty while it is checked again.
        if self.mails.is_empty() && !self.cache.contains_key(&self.mailbox) {
            self.status = Status::Loading;
        }
        let view = self.mailbox;
        let check = self.checks.start(view, &self.query);
        let asked = Asked::now(self.changes_seen());
        // A search lists what the kept mail has meanwhile.
        if view == View::Search {
            self.search_kept_first(check, cx);
        }
        cx.notify();
        let label_id = match view {
            View::Label(index) => self.labels.get(index).map(|label| label.id.clone()),
            View::Search => Some(self.query.clone()),
            _ => None,
        };
        let interactive = first_page_waited_on(
            view,
            self.kind_of(&self.account_id) == Some(AccountKind::Jmap),
            self.mails.is_empty() && self.status == Status::Loading,
        );
        let need_labels = self.needs_listing_labels();
        let known_labels: Vec<String> = self.labels.iter().map(|l| l.id.clone()).collect();
        let count = need_labels
            || self
                .counted
                .is_none_or(|at| !at.stands(self.changes_seen()));
        // A label is only known to hold by its id. A list of messages is listed again
        // each time: the change feed names conversations.
        let messages = self.messages_in(view);
        let syncs = view.syncs(label_id.as_deref()) && !messages;
        let generation = self.account_gen;
        let stamp = self.tally.stamp();
        let store = self.store.clone();
        let stop = self.checks.stop_for(check);
        cx.spawn(async move |this, cx| {
            let result = within_unless(cx.background_executor(), stop, move || {
                let mut page = crate::checking::interactive_if(interactive, || {
                    let first = if messages {
                        first_messages_page
                    } else {
                        listing::first_page
                    };
                    first(
                        &*client,
                        view,
                        label_id.as_deref(),
                        listing::PAGE,
                        need_labels,
                        &known_labels,
                        count,
                    )
                })?;
                if let Some(store) = &store {
                    crate::blocking::Screen::load(store).drop_threads(view, &mut page.threads);
                }
                // Rows are made here: each takes the local time and its formatting.
                let threads: Vec<Mail> = page
                    .threads
                    .into_iter()
                    .map(|summary| Mail::listed(summary, view))
                    .collect();
                anyhow::Ok((
                    page.email,
                    page.history_id,
                    threads,
                    page.labels,
                    page.counts,
                    page.next_page,
                ))
            })
            .await;
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: this answer is not for it.
                if this.account_gen != generation {
                    return;
                }
                // Ignore the answer if the user has moved to another mailbox or search
                // meanwhile, or a newer check is out.
                let shown = this.shows_checking();
                if !this.finish_check(check, cx) {
                    return;
                }
                match result {
                    Ok((email, history_id, threads, labels, counts, next_page)) => {
                        this.check_failures = 0;
                        this.checked.insert(this.record_for(view), asked);
                        this.paged.insert(view);
                        // Unless something was cleared while it was on its way.
                        if !this.writes.any() {
                            this.shifted.remove(&view);
                        }
                        let more = next_page.is_some();
                        match next_page {
                            Some(page) => this.next_pages.insert(view, page),
                            None => this.next_pages.remove(&view),
                        };
                        // A search keeps what the kept mail found beside the server's
                        // answer, which may not match it (Gmail: whole words only).
                        let mut threads = threads;
                        if view == View::Search {
                            this.with_found_here(check, &mut threads, |_| true, |_| more);
                        }
                        if syncs {
                            this.synced_to.insert(this.record_for(view), history_id);
                        }
                        this.take_counts(counts, stamp, asked);
                        if let Some(labels) = labels {
                            this.take_listing_labels(labels);
                        }
                        this.show_inbox(email, threads, cx);
                        // A change seen while this was loading may have come after it.
                        this.keep_up(cx);
                    }
                    Err(error) => {
                        // No answer to wait for: a result opened from the search panel stays
                        // as the kept mail listed it.
                        this.search_opened = None;
                        this.check_failed(shown, error, cx);
                    }
                }
            })
            .ok();
        })
        .detach();
    }

    /// An account's labels: the one shown's, and another's as its store last kept them or as
    /// listed while it was shown (`account_labels`).
    pub(super) fn labels_of(&self, account: &str) -> &[mail::Label] {
        if account == self.account_id {
            return &self.labels;
        }
        self.account_labels.get(account).map_or(&[], Vec::as_slice)
    }

    /// Adds a label just made in another account to what is known of its labels.
    pub(super) fn learn_label(&mut self, account: &str, label: mail::Label) {
        let labels = self.account_labels.entry(account.to_string()).or_default();
        if !labels.iter().any(|l| l.id == label.id) {
            labels.push(label);
            nimbra_core::listing::sort_labels(labels);
            self.merge_every_labels();
        }
    }

    /// Every account's labels by name (`every_labels`): the one shown's, and the others' as
    /// their stores last kept them, read as each store opened (`read_labels`) or handed over
    /// when the account stopped being shown. An open label of every account's stays open by
    /// name when the list moves under it. Nothing is read from disk here: a store's read
    /// waits for its queued writes, and this runs on the window's thread.
    pub(super) fn refresh_every_labels(&mut self) {
        let accounts = &self.settings.accounts;
        self.account_labels
            .retain(|id, _| accounts.iter().any(|account| account.id == *id));
        self.labels_whole
            .retain(|id| accounts.iter().any(|account| account.id == *id));
        self.merge_every_labels();
    }

    /// Another account's labels as its store kept them, read as it opened. A whole list
    /// known here already is newer (`labels_whole`), and theirs are left; labels only made
    /// this session (`learn_label`) are added to theirs.
    pub(super) fn read_labels(&mut self, account: &str, read: Vec<mail::Label>) {
        if self.keep_read_labels(account, read) {
            self.merge_every_labels();
        }
    }

    /// `read_labels` without merging every account's labels again. Whether they were taken.
    fn keep_read_labels(&mut self, account: &str, read: Vec<mail::Label>) -> bool {
        if !self.labels_whole.insert(account.to_string()) {
            return false;
        }
        let labels = self.account_labels.entry(account.to_string()).or_default();
        if labels.is_empty() {
            *labels = read;
        } else {
            let known: HashSet<String> = labels.iter().map(|l| l.id.clone()).collect();
            labels.extend(read.into_iter().filter(|l| !known.contains(&l.id)));
            nimbra_core::listing::sort_labels(labels);
        }
        true
    }

    /// Every account's labels by name again, from the lists in memory (the account shown's
    /// and `account_labels`), keeping a label of every account's open if it still exists.
    pub(super) fn merge_every_labels(&mut self) {
        let open = match self.mailbox.base() {
            View::Label(index) if self.mailbox.is_every() => {
                self.every_labels.get(index).map(|l| l.name.to_lowercase())
            }
            _ => None,
        };
        // The Space shown's accounts' (`spaces.rs`).
        self.every_labels = listing::labels_by_name(
            self.settings
                .space_accounts()
                .map(|account| (account.id.as_str(), self.labels_of(&account.id))),
        );
        if let Some(name) = open {
            match self
                .every_labels
                .iter()
                .position(|l| l.name.to_lowercase() == name)
            {
                Some(index) => self.mailbox = View::every(View::Label(index)),
                None => self.mailbox = View::ALL_INBOXES,
            }
        }
    }

    /// The accounts that take part in every account's `view`, with their connections and,
    /// for a label, their label of that name: Gmail's own mailboxes leave out the accounts
    /// with their own servers, and a label those without one by its name. Only the Space
    /// shown's accounts: every account's mailboxes are a Space's.
    pub(super) fn every_accounts(
        &self,
        view: View,
    ) -> Vec<(String, Arc<mail::Client>, Option<String>)> {
        self.settings
            .space_accounts()
            .filter(|account| listing::takes_part(view, account.kind() != AccountKind::Gmail))
            // A search of one account (not the one shown) asks only it.
            .filter(|account| {
                view.base() != View::Search
                    || match &self.search_scope {
                        Scope::All => true,
                        Scope::Account(id) => account.id == *id,
                    }
            })
            .filter_map(|account| {
                let label = match view.base() {
                    View::Search => Some(self.query.clone()),
                    View::Label(index) => Some(
                        self.every_labels
                            .get(index)?
                            .ids
                            .iter()
                            .find(|(id, _)| *id == account.id)?
                            .1
                            .clone(),
                    ),
                    _ => None,
                };
                Some((
                    account.id.clone(),
                    self.client_for(Some(&account.id))?,
                    label,
                ))
            })
            .collect()
    }

    /// Every account's mailbox (All inboxes is every account's inbox): the first pages of
    /// each account's, fetched side by side, merged newest first, each row marked with its
    /// account. Also each account's count of it. An account that fails is left out (with a
    /// note); all failing is an error.
    fn fetch_every(&mut self, cx: &mut Context<Self>) {
        if self.connection.is_none() {
            return;
        }
        self.refresh_every_labels();
        let view = self.mailbox;
        // As far as it was scrolled: listing again must not drop the pages below the first.
        // Cleared rows do not count, or each listing after a Done would reach further.
        let accounts: Vec<_> = self
            .every_accounts(view)
            .into_iter()
            .map(|(id, client, label)| {
                let listed = self
                    .mails
                    .iter()
                    .zip(&self.done)
                    .filter(|(mail, done)| !**done && self.account_of(mail) == id)
                    .count();
                let db = self.db_of(&id);
                let store = self.store_of(&id);
                (id, client, label, listed, db, store)
            })
            .collect();
        let inbox = view == View::ALL_INBOXES;
        if self.mails.is_empty() && !self.cache.contains_key(&view) {
            self.status = Status::Loading;
            let inbox_record = record(View::Inbox, self.messages_in(View::Inbox));
            // As when Nimbra opens: what was saved picks what to draw until Gmail answers.
            self.all_inboxes_saved_empty = inbox
                && !self.inbox_has_mail()
                && self
                    .settings
                    .space_accounts()
                    .all(|account| crate::store::Store::saved_empty(&account.id, &inbox_record));
        }
        let check = self.checks.start(view, &self.query);
        let stops: Vec<_> = accounts
            .iter()
            .map(|_| self.checks.stop_for(check))
            .collect();
        let seen = Asked::now(self.changes_seen());
        // A search lists what the kept mail has meanwhile.
        if view.base() == View::Search {
            self.search_kept_first(check, cx);
        }
        cx.notify();
        let generation = self.account_gen;
        let counted = self.every_count_ids();
        let messages = self.messages_in(view);
        let mut listing = EveryListing {
            view,
            check,
            seen,
            stamp: self.tally.stamp(),
            generation,
            asked: accounts.len(),
            answered: 0,
            failed: 0,
            first_error: None,
            listed: false,
            carried: HashSet::new(),
            unchecked: HashSet::new(),
        };
        cx.spawn(async move |this, cx| {
            let executor = cx.background_executor().clone();
            // A deadline each, so that one account cannot hold up the others.
            let mut pending: futures::stream::FuturesUnordered<_> = accounts
                .into_iter()
                .zip(stops)
                .enumerate()
                .map(|(order, ((id, client, label, listed, db, store), stop))| {
                    let account = id.clone();
                    let ids = counted.clone();
                    // As far as it was scrolled, from the server or the kept mail, but only so
                    // far: the rows below stay (`with_rows_below`), and a depth that followed
                    // them grew with every check.
                    let count = listing::all_inboxes_count(listed);
                    let listing = within_unless(&executor, stop, move || {
                        let (mut part, refills) = match db {
                            // Kept: the account's feed applied, then its kept rows.
                            Some(db)
                                if nimbra_core::mailstore::stored_name(
                                    view.base(),
                                    label.as_deref(),
                                )
                                .is_some() =>
                            {
                                every_kept(
                                    &*client,
                                    &db,
                                    &account,
                                    view,
                                    label.as_deref(),
                                    count,
                                    messages,
                                )?
                            }
                            _ if messages => crate::checking::searching(view, || {
                                account_messages(&*client, &account, view, label.as_deref(), count)
                                    .map(|part| (part, false))
                            })?,
                            _ => crate::checking::searching(view, || {
                                listing::account_view::<Mail>(
                                    &*client,
                                    &account,
                                    view,
                                    label.as_deref(),
                                    count,
                                )
                                .map(|part| (part, false))
                            })?,
                        };
                        screened(store.as_deref(), view, &mut part.0);
                        // The sidebar's counts of every account's mailboxes, while here.
                        Ok((part, client.counts(&ids), refills))
                    });
                    async move { (order, id, listing.await) }
                })
                .collect();
            // What has come after a moment shows, and the slower accounts' rows go in as
            // they come: one account slow to answer never holds up the others.
            let grace = if view.base() == View::Search {
                crate::checking::SEARCH_GRACE
            } else {
                crate::checking::EVERY_GRACE
            };
            let mut answers =
                crate::checking::answered_within(&executor, &mut pending, grace).await;
            loop {
                // In the accounts' order, whatever order they answered in.
                answers.sort_by_key(|(order, _, _)| *order);
                let results = answers.into_iter().map(|(_, id, result)| (id, result));
                let more = this
                    .update(cx, |this, cx| {
                        this.every_answered(&mut listing, results, cx)
                    })
                    .unwrap_or(false);
                if !more {
                    return;
                }
                let Some(answer) = pending.next().await else {
                    return;
                };
                answers = vec![answer];
            }
        })
        .detach();
    }

    /// Some of every account's answers to `fetch_every` are in (all of them, but for a
    /// search): put on screen, the slower accounts' rows going in at their dates. Whether
    /// more are still wanted.
    fn every_answered(
        &mut self,
        listing: &mut EveryListing,
        results: impl Iterator<
            Item = (
                String,
                anyhow::Result<(EveryPart, HashMap<String, (u32, u32)>, bool)>,
            ),
        >,
        cx: &mut Context<Self>,
    ) -> bool {
        let view = listing.view;
        if self.account_gen != listing.generation {
            return false;
        }
        let mut parts = Vec::new();
        if !listing.listed {
            self.every_reached.remove(&view);
        }
        // The accounts in this answer, and those of them that answered with their rows.
        let mut answering = HashSet::new();
        let mut fresh = HashSet::new();
        let mut counted = Vec::new();
        let mut refilled = Vec::new();
        for (id, mut result) in results {
            listing.answered += 1;
            answering.insert(id.clone());
            if let Ok(((rows, next, _), ..)) = &mut result
                && self.mailbox == view
            {
                let own = self.listed_rows().filter(|m| self.account_of(m) == id);
                let from = self.all_next.get(&view).and_then(|pages| pages.get(&id));
                *next = kept::with_rows_below(rows, next.take(), own, from);
            }
            if let Ok((_, _, true)) = &result {
                refilled.push(id.clone());
            }
            if result.is_err() {
                listing.unchecked.insert(id.clone());
            }
            if result.is_ok() {
                fresh.insert(id.clone());
                self.every_reached
                    .entry(view)
                    .or_default()
                    .insert(id.clone());
            }
            parts.push((
                id.clone(),
                result.map(|(part, counts, _)| {
                    // Not over a change made here since it was asked.
                    if self.tally.fresh(&id, listing.stamp) && !counts.is_empty() {
                        crate::tally::keep(
                            &self.account_id,
                            &id,
                            counts,
                            &mut self.counts,
                            &mut self.account_counts,
                        );
                        counted.push(id.clone());
                    }
                    part
                }),
            ));
        }
        for id in counted {
            self.keep_tally(&id);
        }
        let search = view.base() == View::Search;
        // Only the latest search's answers say who has been heard from: a late answer to a
        // search since replaced must not take the place of the current one's.
        if search && self.checks.is_latest(listing.check) {
            match &mut self.search_heard {
                Some((check, heard)) if *check == listing.check => heard.extend(fresh.clone()),
                _ => self.search_heard = Some((listing.check, fresh.clone())),
            }
        }
        // Kept whether or not this answer is still wanted.
        if !refilled.is_empty() {
            self.refill(&refilled, cx);
        }
        // The check runs (and its line shows) until the last account has answered.
        let done = listing.answered >= listing.asked;
        let shown = self.shows_checking();
        if done {
            if !self.finish_check(listing.check, cx) {
                return false;
            }
        } else if !self
            .checks
            .is_current(listing.check, self.mailbox, &self.query)
        {
            return false;
        }
        self.keep_every_records(view, &parts);
        let listing::AllInboxes {
            rows,
            pages,
            unread,
            failed,
            first_error,
        } = listing::all_inboxes(parts);
        listing.failed += failed;
        if listing.first_error.is_none() {
            listing.first_error = first_error;
        }
        // Nothing to show yet, and more to come: the list keeps loading.
        if !done && !listing.listed && rows.is_empty() {
            return true;
        }
        let inbox = view == View::ALL_INBOXES;
        if inbox {
            let stamp = listing.stamp;
            let fresh: Vec<_> = unread
                .into_iter()
                .filter(|(id, _)| self.tally.fresh(id, stamp))
                .collect();
            self.account_unread.extend(fresh);
            self.all_inboxes_reached =
                listing.failed == 0 && listing.asked >= self.settings.space_accounts().count();
        }
        // A late account's next page goes with the others'.
        let mut all_pages = if listing.listed {
            self.all_next.get(&view).cloned().unwrap_or_default()
        } else {
            HashMap::new()
        };
        all_pages.extend(pages);
        self.set_all_pages(view, all_pages);
        if !self.writes.any() {
            self.shifted.remove(&view);
        }
        if self.mailbox != view {
            return false;
        }
        let mut quiet = false;
        if done {
            // Some accounts asking to slow down, in the background: said like the rest only
            // once it keeps happening.
            let busy = listing.first_error.as_ref().is_some_and(kept::is_busy);
            if listing.failed == listing.asked
                && let Some(error) = listing.first_error.take()
            {
                self.search_opened = None;
                self.check_failed(shown, error, cx);
                return false;
            }
            quiet = if listing.failed == 0 {
                self.check_failures = 0;
                false
            } else if busy {
                self.check_failures += 1;
                let quiet = kept::quiet_failure(true);
                if !quiet {
                    self.check_failures = 0;
                }
                quiet
            } else {
                false
            };
        }
        // A result opened from the search panel waits for every account's answer
        // (`search_opened`): it stays listed while open, whichever of them finds it.
        let opened = if search && !done {
            self.search_opened.clone()
        } else {
            None
        };
        if !listing.listed {
            let mut rows = rows;
            if search || !done || !listing.unchecked.is_empty() {
                // Some accounts are still to answer: their rows from before stay on screen
                // until they do, rather than leaving the list for a moment. In a search,
                // the kept mail's hits of an account stay until its server has answered.
                // One that could not be checked keeps the rows it had: a busy computer or
                // server never empties the list.
                let waiting: Vec<Mail> = self
                    .listed()
                    .into_iter()
                    .filter(|m| {
                        let id = self.account_of(m);
                        crate::listing::earlier_rows_stay(
                            search,
                            done,
                            answering.contains(id),
                            self.search_heard_from(listing.check, id),
                            listing.unchecked.contains(id),
                        )
                    })
                    .collect();
                listing.carried = waiting
                    .iter()
                    .map(|m| self.account_of(m).to_string())
                    .collect();
                // The accounts heard from keep what the kept mail found beside their answer.
                if search {
                    let pages = self.all_next.get(&view);
                    self.with_found_here(
                        listing.check,
                        &mut rows,
                        |id| self.search_heard_from(listing.check, id),
                        |id| pages.is_some_and(|pages| pages.contains_key(id)),
                    );
                }
                crate::listing::insert_by_date(
                    &mut rows,
                    waiting,
                    |m| self.thread_key(m),
                    |m| m.timestamp_ms,
                );
            }
            self.install(rows, cx);
            listing.listed = true;
        } else {
            // A carried account's rows from before give way to what it answered. In a search
            // every account's rows on screen are the kept mail's hits, carried or put in
            // later (`search_kept_first`): they go back in with its server's answer, beside
            // what it found (`with_found_here`), so a hit only this Mac found stays.
            let replaced: HashSet<String> = if search {
                fresh.clone()
            } else {
                listing.carried.intersection(&fresh).cloned().collect()
            };
            let mut rows = rows;
            if search {
                let pages = self.all_next.get(&view);
                self.with_found_here(
                    listing.check,
                    &mut rows,
                    |id| replaced.contains(id),
                    |id| pages.is_some_and(|pages| pages.contains_key(id)),
                );
            }
            listing.carried.retain(|id| !replaced.contains(id));
            if !rows.is_empty() || !replaced.is_empty() {
                // Late rows: in at their dates.
                self.insert_late_rows(rows, &replaced, cx);
            }
        }
        if opened.is_some() {
            self.search_opened = opened;
        }
        if done && listing.failed == 0 {
            self.checked.insert(self.record_for(view), listing.seen);
        }
        // Checked: the background fills may start (they wait for a first check).
        self.fill_ready = true;
        self.tend_fills(cx);
        // After the listing, which clears the notice.
        if quiet {
            self.sync_owed = true;
        } else if done && listing.failed > 0 {
            self.say_failure(t!("app-mailbox-not-checked", n = listing.failed));
        }
        // Count only; never addresses or subjects.
        eprintln!(
            "nimbra: every account's {:?} listed ({} threads, {} of {} accounts in)",
            view.base(),
            self.mails.len(),
            listing.answered,
            listing.asked
        );
        if done && !quiet {
            self.keep_up(cx);
        }
        !done
    }

    /// Each account's own record of every account's `view` (Snoozed, Reminders and the
    /// others its kept mail does not hold), from what the account just answered: every
    /// account's mailbox opens from those records (`stored_sources`) until the accounts
    /// answer, so one saved when the account was last shown on its own would show, at each
    /// launch, what has long left the mailbox. An empty answer empties the record.
    fn keep_every_records(&self, view: View, parts: &[(String, anyhow::Result<EveryPart>)]) {
        if view.base() == View::Search || view == View::ALL_INBOXES {
            return;
        }
        let sources = self
            .stored_sources(view)
            .into_iter()
            .map(|(account, store, record, kept)| (account, store, record, kept.is_some()));
        for (store, record, rows) in records_answered(sources, parts) {
            store.save_soon(&record, rows);
        }
    }

    /// A search's answer of `check` from the servers (`answer`), with what the kept mail
    /// found for it (`search_found_here`) of the accounts `heard` put in at its dates
    /// (`listing::with_found_here`): an account whose answer has a next page (`more`) takes
    /// only the hits as new as its last row.
    pub(super) fn with_found_here(
        &self,
        check: u64,
        answer: &mut Vec<Mail>,
        heard: impl Fn(&str) -> bool,
        more: impl Fn(&str) -> bool,
    ) {
        let Some((of, here)) = &self.search_found_here else {
            return;
        };
        if *of != check {
            return;
        }
        let here: Vec<Mail> = here
            .iter()
            .filter(|m| heard(self.account_of(m)))
            .cloned()
            .collect();
        crate::listing::with_found_here(
            answer,
            here,
            |m| self.account_of(m).to_string(),
            |account| more(account),
            |m| self.thread_key(m),
            |m| m.timestamp_ms,
        );
    }

    /// Whether `account`'s server has answered every account's search of `check`.
    pub(super) fn search_heard_from(&self, check: u64, account: &str) -> bool {
        self.search_heard
            .as_ref()
            .is_some_and(|(of, heard)| *of == check && heard.contains(account))
    }

    /// A slower account's rows, put in at their dates (`fetch_every`), in place of its rows
    /// from before when it is one of `replaced`; the open thread, the
    /// picked ones and the undo history follow their threads, and the thread held in place
    /// (`list_anchor`) stays where it is on screen.
    pub(super) fn insert_late_rows(
        &mut self,
        rows: Vec<Mail>,
        replaced: &HashSet<String>,
        cx: &mut Context<Self>,
    ) {
        let mut list = self.listed();
        crate::listing::replace_late(
            &mut list,
            rows,
            |m| replaced.contains(self.account_of(m)),
            |m| self.thread_key(m),
            |m| m.timestamp_ms,
        );
        self.install(list, cx);
    }

    /// The account shown's sidebar counts as the server has them, asked for at `stamp`
    /// (`Tally::stamp`): dropped if a change made here since is not in them, so they are
    /// asked for again with the next check. Merged (`tally::keep`): a label the answer has
    /// no count for keeps the one it had.
    pub(super) fn take_counts(&mut self, counts: crate::tally::Counts, stamp: u64, asked: Asked) {
        if counts.is_empty() || !self.tally.fresh(&self.account_id, stamp) {
            return;
        }
        self.counts.extend(counts);
        self.counted = Some(asked);
        self.keep_tally(&self.account_id.clone());
        // A mailbox on screen listed whole says better than the server's count of it.
        self.count_listed();
    }

    /// Asks `account`'s Drafts count again a little after one of its drafts went away
    /// (sent, discarded or deleted): Gmail's own count is a few seconds behind, so the one
    /// asked for as the change came in can still have the draft, and nothing else asks
    /// again until the account changes or its counts are due (`listing::COUNT_EVERY`).
    /// Asked twice, for a server slower than the first wait.
    pub(super) fn recount_drafts_soon(&mut self, account: &str, cx: &mut Context<Self>) {
        let Some(client) = self.client_for(Some(account)) else {
            return;
        };
        if self.is_demo() {
            return;
        }
        let account = account.to_string();
        cx.spawn(async move |this, cx| {
            for wait in DRAFTS_SETTLE {
                cx.background_executor().timer(wait).await;
                let Ok(stamp) = this.update(cx, |this, _| this.tally.stamp()) else {
                    return;
                };
                let client = client.clone();
                let counts = cx
                    .background_executor()
                    .spawn(async move { client.counts(&["DRAFT".to_string()]) })
                    .await;
                let taken = this.update(cx, |this, cx| {
                    // Gone, or not over a change made here since it was asked.
                    let known =
                        account == this.account_id || this.account_counts.contains_key(&account);
                    if counts.is_empty() || !known || !this.tally.fresh(&account, stamp) {
                        return;
                    }
                    crate::tally::keep(
                        &this.account_id,
                        &account,
                        counts,
                        &mut this.counts,
                        &mut this.account_counts,
                    );
                    // A mailbox on screen listed whole says better than the server.
                    this.count_listed();
                    this.keep_tally(&account);
                    cx.notify();
                });
                if taken.is_err() {
                    return;
                }
            }
        })
        .detach();
    }

    /// Counts the shown account's labels `ids` for the sidebar in the background, once its
    /// list is on screen (`kept::Refreshed::count_after`): what this connection has not
    /// counted yet, or not for `listing::COUNT_EVERY`. On IMAP each folder is asked on its
    /// own, so a page or a change asked for meanwhile goes between two.
    pub(super) fn count_shown(&mut self, ids: Vec<String>, cx: &mut Context<Self>) {
        let Some(client) = self.connection.clone() else {
            return;
        };
        if ids.is_empty() || self.is_demo() {
            return;
        }
        let generation = self.account_gen;
        let stamp = self.tally.stamp();
        let asked = Asked::now(self.changes_seen());
        cx.spawn(async move |this, cx| {
            let counts = cx
                .background_executor()
                .spawn(async move { client.counts(&ids) })
                .await;
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: not its counts.
                if this.account_gen != generation {
                    return;
                }
                this.take_counts(counts, stamp, asked);
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    /// Keeps what `account`'s sidebar counts, inbox and own folders were last found to hold
    /// in its store (`tally::Kept`), for the next launch; nothing when it is what was kept
    /// last. Not blocking: the store writes it on its own thread.
    pub(super) fn keep_tally(&mut self, account: &str) {
        let shown = account == self.account_id;
        let store = if shown {
            self.store.as_ref()
        } else {
            self.other_stores.get(account)
        };
        let Some(store) = store.cloned() else {
            return;
        };
        let counts = if shown {
            self.counts.clone()
        } else {
            self.account_counts
                .get(account)
                .cloned()
                .unwrap_or_default()
        };
        let inbox = if shown {
            self.counts.get("INBOX").map(|(unread, _)| *unread)
        } else {
            self.account_unread.get(account).copied()
        };
        let kept = crate::tally::Kept {
            counts,
            inbox,
            elsewhere: self.unread_elsewhere.get(account).copied(),
        };
        if self.tallies_kept.get(account) == Some(&kept) {
            return;
        }
        self.tallies_kept.insert(account.to_string(), kept.clone());
        store.save_soon(crate::tally::RECORD, kept);
    }

    /// Fills in `account`'s counts from what its store kept (`tally::Kept`), where nothing
    /// newer was found this session: its sidebar counts, and for an account not shown its
    /// inbox's unread; its unread outside the inbox while the badge counts them.
    pub(super) fn restore_tally(&mut self, account: &str, kept: crate::tally::Kept) {
        self.tallies_kept.insert(account.to_string(), kept.clone());
        let mut elsewhere = self.unread_elsewhere.get(account).copied();
        let wants_elsewhere = self.wants_elsewhere();
        if account == self.account_id {
            kept.restore(
                &mut self.counts,
                None,
                wants_elsewhere.then_some(&mut elsewhere),
            );
        } else {
            let mut inbox = self.account_unread.get(account).copied();
            let counts = self.account_counts.entry(account.to_string()).or_default();
            kept.restore(
                counts,
                Some(&mut inbox),
                wants_elsewhere.then_some(&mut elsewhere),
            );
            if let Some(inbox) = inbox {
                self.account_unread.insert(account.to_string(), inbox);
            }
        }
        if let Some(elsewhere) = elsewhere {
            self.unread_elsewhere.insert(account.to_string(), elsewhere);
        }
    }

    /// The open mailbox, when it is listed whole (every row in, no next page), gives its
    /// own sidebar count: Drafts its rows, the inbox, its tabs and the labels their unread
    /// rows (a label's archived ones too). Under every account's mailbox, each account
    /// listed whole gives its own. The server's count is for what changed elsewhere, and
    /// comes later.
    pub(super) fn count_listed(&mut self) {
        let view = self.mailbox;
        if self.status != Status::Ready || !self.query.is_empty() || self.is_demo() {
            return;
        }
        let label_id = match view.base() {
            View::Label(index) if !view.is_every() => {
                self.labels.get(index).map(|label| label.id.clone())
            }
            _ => None,
        };
        let Some((label, total)) = listing::count_of(view, label_id.as_deref()) else {
            return;
        };
        // The accounts listed whole here.
        let whole: Vec<String> = if view.is_every() {
            let more = self.all_next.get(&view);
            self.every_reached
                .get(&view)
                .into_iter()
                .flatten()
                .filter(|account| more.is_none_or(|pages| !pages.contains_key(*account)))
                .cloned()
                .collect()
        } else if self.paged.contains(&view) && !self.next_pages.contains_key(&view) {
            vec![self.account_id.clone()]
        } else {
            Vec::new()
        };
        let visible = self.visible();
        let found: Vec<(String, u32)> = whole
            .into_iter()
            .map(|account| {
                let rows = visible
                    .iter()
                    .map(|&i| &self.mails[i])
                    .filter(|m| self.account_of(m) == account);
                let value = crate::tally::listed(rows, total);
                (account, value)
            })
            .collect();
        for (account, value) in found {
            let changed = if account == self.account_id {
                crate::tally::set(&mut self.counts, &label, total, value)
            } else if label == "INBOX" {
                self.account_unread.insert(account.clone(), value) != Some(value)
            } else {
                let counts = self.account_counts.entry(account.clone()).or_default();
                crate::tally::set(counts, &label, total, value)
            };
            if changed {
                self.tally.touch(&account);
            }
        }
    }

    /// The labels every account's mailboxes are counted by in the sidebar: the system ones
    /// with a count (see `listing::count_of`).
    fn every_count_ids(&self) -> Vec<String> {
        listing::count_ids(std::iter::empty())
    }

    /// Shows a freshly fetched listing, reusing thread contents already in memory and
    /// keeping the open thread and any just-cleared threads as they were.
    pub(super) fn show_inbox(&mut self, email: String, fresh: Vec<Mail>, cx: &mut Context<Self>) {
        // A different Google account than the one the store was saved for: start clean.
        if self.account.contains('@') && self.account.as_ref() != email.as_str() {
            if let Some(store) = &self.store {
                store.clear_soon();
            }
            self.inbox_rows_saved = None;
            if let Some(db) = self.db_of(&self.account_id) {
                db.clear_soon();
            }
            self.inboxes_saved_empty.remove(&self.account_id);
            self.cache.clear();
            self.outbox = Outbox::default();
            self.outbox_pending = None;
            self.counts.clear();
            self.labels.clear();
            self.labels_listed = false;
            self.forget_checked();
            if let Some(client) = &self.connection {
                client.forget_rows();
            }
        }
        self.me_initials = crate::data::account_initials_of(&self.settings.accounts, &email).into();
        let generation = self.account_gen;
        self.remember_account(&email, cx);
        if self.account_gen != generation {
            return; // it was a second sign-in to an account already here
        }
        self.load_photo(self.account_id.clone(), cx);
        self.account = email.into();

        self.install(fresh, cx);
    }

    /// Fetches the messages of the open thread the first time it is shown.
    /// The user opened this thread themselves (clicked it, moved to it with the keyboard,
    /// or clicked its text): mark it read, here and in Gmail, and fetch its content.
    ///
    /// A thread that is only shown because a mailbox was just opened stays unread until
    /// then; see `load_selected`.
    pub(super) fn open_selected(&mut self, cx: &mut Context<Self>) {
        self.reader_idle = false;
        self.images_on_open(cx);
        self.kept_unread = None;
        // One left before its content came is read now.
        if let Some((id, account)) = self.read_on_load.take()
            && let Some(row) = self.row_of(&id, &account)
        {
            self.set_unread(row, false, cx);
        }
        match self.settings.mark_read {
            // Once its content is here when it is not yet: which of its messages are unread
            // decides which come open (`listing::Earlier::expanded`).
            crate::settings::MarkRead::Open => match self.mails.get(self.selected) {
                Some(m) if !m.loaded && m.unread => self.read_on_load = Some(self.thread_key(m)),
                _ => self.set_unread(self.selected, false, cx),
            },
            crate::settings::MarkRead::Never => {}
            // Read once it has stayed open for two seconds.
            crate::settings::MarkRead::Delay => {
                let id = self.mails.get(self.selected).and_then(|m| m.id.clone());
                cx.spawn(async move |this, cx| {
                    cx.background_executor()
                        .timer(nimbra_core::notifying::MARK_READ_DELAY)
                        .await;
                    this.update(cx, |this, cx| {
                        let still = this.mails.get(this.selected).and_then(|m| m.id.clone());
                        if still.is_some() && still == id && this.kept_unread.is_none() {
                            this.set_unread(this.selected, false, cx);
                        }
                    })
                    .ok();
                })
                .detach();
            }
        }
        self.load_selected(cx);
    }

    /// Fetches the content of the thread on show, without marking it read.
    pub(super) fn load_selected(&mut self, cx: &mut Context<Self>) {
        self.pictures.new_view(std::time::Instant::now());
        // Edit draft waits on one row: another row opened, it waits no more.
        if let Some(((thread, account), _)) = &self.draft_wanted
            && self.mails.get(self.selected).is_none_or(|m| {
                message_window::key_of(m) != *thread || self.account_of(m) != account
            })
        {
            self.draft_wanted = None;
        }
        // None opened beside the list yet: nothing is fetched for the top thread.
        if self.reader_waits() {
            return;
        }
        let Some(mail) = self.mails.get(self.selected) else {
            return;
        };
        // A draft being saved is not asked for until its save is answered
        // (`composer_saved` opens it then): what Gmail lists for it is about to change.
        if self.draft_saving(mail) {
            return;
        }
        if self.mailbox.base() == View::Drafts && !self.is_demo() {
            self.prefetch_draft(self.selected, cx);
        }
        let Some(thread) = self.mails.get(self.selected).map(|m| self.thread_key(m)) else {
            return;
        };
        // The one left opens as it first showed, next time.
        if self.opened.as_ref() != Some(&thread) {
            // Shown in its own formatting for a search's sake only (`open_found`): no more.
            if self.original_for_found.take_if(|k| *k != thread).is_some() {
                self.original = false;
            }
            if let Some(left) = self.opened.replace(thread) {
                self.first_look(&left);
            }
            // An answer asked for in the one left is not for this one.
            self.answer_on_load.take_if(|answer| answer.here.is_none());
            // Already here (kept): opened where the search found its words.
            self.open_found(self.selected);
        }
        self.read_beside(cx);
        let mail = &self.mails[self.selected];
        let (false, Some(id)) = (mail.loaded, mail.id.clone()) else {
            return;
        };
        let account = self.account_of(mail).to_string();
        self.load_body(id, account, cx);
    }

    /// A conversation opened from a search opens the message the search found (the latest
    /// is open anyway), its quoted history too when only that has the words, and scrolls
    /// to them (`found_scroll`).
    fn open_found(&mut self, row: usize) {
        let found = (self.mailbox.base() == View::Search)
            .then(|| super::finder::found_place(&self.mails[row], &self.search_words))
            .flatten();
        self.found_scroll.set(found.is_some());
        let Some((k, quoted)) = found else {
            return;
        };
        if let Some(e) = k.checked_sub(1) {
            self.mails[row].earlier[e].expanded = true;
        }
        // Only its quoted history has them: shown, as its "•••" would.
        if quoted {
            let mail = &self.mails[row];
            let key = crate::mail_views::message_key(&self.original_thread(mail), mail, k);
            self.history_shown.insert(key);
            // Gmail-style history is only in its HTML (the native reader leaves it out):
            // this conversation shows in its own formatting, until another is opened.
            let blocks = if k == 0 {
                &mail.body
            } else {
                &mail.earlier[k - 1].blocks
            };
            let in_blocks = blocks
                .iter()
                .any(|b| !super::finder::found_ranges(&b.text, &self.search_words).is_empty());
            if !in_blocks && !self.original {
                self.original = true;
                self.original_for_found = Some(self.thread_key(mail));
            }
        }
    }

    /// The row of a thread, listed or in a mailbox left (`cache`), which its own window may
    /// still show.
    pub(super) fn row_or_cached(&self, id: &str, account: &str) -> Option<&Mail> {
        self.row_of(id, account)
            .map(|at| &self.mails[at])
            .or_else(|| {
                self.cache
                    .values()
                    .flatten()
                    .find(|mail| mail.id.as_deref() == Some(id) && self.account_of(mail) == account)
            })
    }

    /// Gives a row its messages as read from the mail kept on this Mac (`read_kept`), unless
    /// they are here already or it changed since. Where it is listed, if it still is: its
    /// mailbox may have been left, and its own window still be waiting for them.
    fn take_kept(&mut self, account: &str, kept: Row) -> Option<usize> {
        let id = kept.id.clone()?;
        let at = self.row_of(&id, account);
        let row = match at {
            Some(at) => &mut self.mails[at],
            None => self.cache.values_mut().flatten().find(|mail| {
                mail.id.as_deref() == Some(id.as_str())
                    && mail.account.as_deref().unwrap_or(&self.account_id) == account
            })?,
        };
        if !row.loaded {
            let mut kept = Mail::from(kept);
            kept.account = row.account.clone();
            *row = crate::data::merge(&[kept], vec![row.clone()]).pop()?;
        }
        at
    }

    /// Reads the conversations above and below the open one from the mail kept on this Mac,
    /// as the list holds none of their messages: moving to one shows it at once. The open one
    /// too when it has a draft, which `load_body` asks the server for first.
    fn read_beside(&self, cx: &mut Context<Self>) {
        let visible = self.visible();
        let Some(at) = visible.iter().position(|row| *row == self.selected) else {
            return;
        };
        let open = crate::data::has_draft(&self.mails[self.selected]).then_some(at);
        let beside: Vec<_> = [open, at.checked_sub(1), at.checked_add(1)]
            .into_iter()
            .flatten()
            .filter_map(|at| self.mails.get(*visible.get(at)?))
            .filter(|mail| !mail.loaded)
            .filter_map(|mail| {
                let account = self.account_of(mail).to_string();
                Some((mail.row.clone(), self.db_of(&account)?, account))
            })
            .collect();
        if beside.is_empty() {
            return;
        }
        let generation = self.account_gen;
        cx.spawn(async move |this, cx| {
            let read = cx
                .background_spawn(async move {
                    beside
                        .into_iter()
                        .filter_map(|(row, db, account)| {
                            Some((account, read_kept(Some(&db), &row)?))
                        })
                        .collect::<Vec<_>>()
                })
                .await;
            this.update(cx, |this, cx| {
                if this.account_gen != generation || read.is_empty() {
                    return;
                }
                for (account, kept) in read {
                    this.take_kept(&account, *kept);
                }
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    /// Fetches a thread's content.
    pub(super) fn load_body(&mut self, id: String, account: String, cx: &mut Context<Self>) {
        let key: ThreadKey = (id.clone(), account.clone());
        // A row made up for a new draft has what it shows already (or, kept from an
        // earlier run, nothing): never asked of the provider.
        if super::composer::made_up(&id) {
            if let Some(row) = self.row_of(&id, &account) {
                self.mails[row].loaded = true;
            }
            cx.notify();
            return;
        }
        let Some(client) = self.client_for(Some(&account)) else {
            // Another account's, which is not connected: nothing is on its way.
            if self.connection.is_some() {
                self.body_failed.insert(key);
                cx.notify();
            }
            return;
        };
        let generation = self.account_gen;
        self.body_failed.remove(&key);
        let opened = key.clone();
        cx.notify();
        // Kept on this Mac and unchanged since: opened from there, at once and offline too;
        // else asked of the server, and kept.
        let db = self.db_of(&account);
        let listed = self
            .row_or_cached(&id, &account)
            .map(|mail| mail.row.clone());
        // A draft changes in place (same message count, often the same snippet): its kept
        // copy may be from before its last save, so it is asked of the server first.
        let draft = listed
            .as_ref()
            .is_some_and(|row| crate::data::has_draft(row));
        let jmap = self.kind_of(&account) == Some(AccountKind::Jmap);
        let checker = client.clone();
        cx.spawn(async move |this, cx| {
            let thread_id = id.clone();
            let result = within(cx.background_executor(), move || {
                let kept = || read_kept(db.as_deref(), listed.as_ref()?);
                if !draft && let Some(row) = kept() {
                    return Ok(Opened::Kept(row));
                }
                // A draft just saved has a new message: asked for once more if not found.
                let read =
                    || crate::checking::interactive_if(jmap, || read_row(&*client, &thread_id));
                let fetched = if draft {
                    super::composer::once_more(read, mail::is_gone, || {
                        std::thread::sleep(std::time::Duration::from_millis(1500))
                    })
                } else {
                    read()
                };
                match fetched {
                    Ok(messages) => Ok(Opened::Fetched(messages)),
                    // Offline: the kept copy is better than nothing.
                    Err(error) => match kept().filter(|_| draft) {
                        Some(row) => Ok(Opened::Kept(row)),
                        None => Err(error),
                    },
                }
            })
            .await;
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: this answer is not for it.
                if this.account_gen != generation {
                    return;
                }
                // Unless marked unread meanwhile.
                if this.read_on_load.take_if(|k| *k == opened).is_some()
                    && this.kept_unread.as_ref() != Some(&opened.0)
                    && let Some(row) = this.row_of(&opened.0, &opened.1)
                {
                    this.set_unread(row, false, cx);
                }
                let result = match result {
                    Ok(Opened::Kept(row)) => {
                        if let Some(at) = this.take_kept(&account, *row) {
                            this.open_found(at);
                        }
                        this.answer_waiting(&key, cx);
                        cx.notify();
                        return;
                    }
                    Ok(Opened::Fetched(messages)) => Ok(messages),
                    Err(error) => Err(error),
                };
                match result {
                    Ok(mut messages) => {
                        this.leave_out_own_drafts(&mut messages);
                        this.add_on_its_way(&account, &id, &mut messages);
                        // The inbox may have been reloaded meanwhile, so look the thread up again.
                        if let Some(row) = this.row_of(&id, &account) {
                            this.mails[row].fill(messages);
                            this.open_found(row);
                            this.keep_loaded(&account, &this.mails[row]);
                            this.persist(cx);
                        } else if let Some(mail) = this.cache.values_mut().flatten().find(|m| {
                            m.id.as_deref() == Some(id.as_str())
                                && m.account.as_deref().unwrap_or(&this.account_id) == account
                        }) {
                            // Its mailbox was left; its own window may still be waiting for it.
                            // Kept too, as on screen: that list keeps no text the store has
                            // when it is left again (`listed_light`).
                            mail.fill(messages);
                            let row = mail.row.clone();
                            this.keep_loaded(&account, &row);
                        }
                        this.answer_waiting(&key, cx);
                        cx.notify();
                    }
                    Err(error) => {
                        // A draft not found twice may have been sent or discarded where the
                        // change feed did not say: the server is asked whether it still has
                        // it, and its row goes if not (one still saving stays).
                        if error.is::<super::composer::StillSaving>() {
                            this.recheck_kept(&account, checker, id.clone(), cx);
                        }
                        this.body_failed.insert(key.clone());
                        this.fail(error, cx);
                        this.answer_waiting(&key, cx);
                    }
                }
            })
            .ok();
        })
        .detach();
    }

    /// Sends a change to Gmail. If it removed the thread from the list and Gmail refuses,
    /// the thread is put back.
    pub(super) fn sync(
        &mut self,
        index: usize,
        change: mail::Change,
        removed: bool,
        cx: &mut Context<Self>,
    ) {
        // Trashing a row made up for a new draft deletes that draft (`trash_made_up`).
        if change == mail::Change::Trash
            && let Some(id) = self.mails.get(index).and_then(|m| m.id.clone())
            && super::composer::made_up(&id)
        {
            let account = self.account_of(&self.mails[index]).to_string();
            self.pending.remove(View::Drafts, &account, &id);
            self.trash_made_up(&id, cx);
            return;
        }
        let (Some(client), Some(id)) = (
            self.client_at(index),
            self.mails.get(index).and_then(|m| m.id.clone()),
        ) else {
            return;
        };
        // In Drafts, deleting deletes the draft itself, for good once Undo is over, as
        // Gmail does; its conversation's other messages stay where they are.
        let key = (id.clone(), self.account_of(&self.mails[index]).to_string());
        if change == mail::Change::Untrash && self.discarding.remove(&key) {
            self.pending.forget(View::Drafts, &key.1, &id);
            return;
        }
        if change == mail::Change::Trash && removed && self.mailbox.base() == View::Drafts {
            self.pending.remove(View::Drafts, &key.1, &id);
            self.discarding.insert(key.clone());
            cx.spawn(async move |this, cx| {
                cx.background_executor().timer(UNDO_DELAY).await;
                this.update(cx, |this, cx| this.discard_listed(client, key, cx))
                    .ok();
            })
            .detach();
            return;
        }
        // Out of a label to the inbox: out of the label too (`label_to_leave`).
        if change == mail::Change::Unarchive
            && removed
            && let Some(label) = self.label_to_leave(index)
        {
            self.leave_label(index, label, cx);
            return;
        }
        let account = self.account_of(&self.mails[index]).to_string();
        let mut mail = self.mails[index].clone();
        // `reflect` keeps no HTML of a thread the store has.
        if mail.html.is_some() && self.store_has(&account, &mail) {
            mail.html = None;
        }
        self.reflect(&account, &mail, change);
        self.sync_thread(client, account, id, change, removed, cx);
    }

    /// Deletes the draft behind a row deleted in Drafts (`sync`), unless Undo took it back.
    fn discard_listed(
        &mut self,
        client: Arc<mail::Client>,
        key: ThreadKey,
        cx: &mut Context<Self>,
    ) {
        if !self.discarding.remove(&key) {
            return;
        }
        let (thread, account) = key;
        let working = self.writes.begin();
        cx.spawn(async move |this, cx| {
            let result = cx
                .background_executor()
                .spawn({
                    let thread = thread.clone();
                    async move {
                        let _working = working;
                        // A row of one message (conversations off) names its thread.
                        client
                            .draft_for_thread(mail::thread_of_row(&thread))
                            .and_then(|draft| client.delete_draft(&draft.id))
                    }
                })
                .await;
            this.update(cx, |this, cx| {
                this.tally.touch(&account);
                this.recount_drafts_soon(&account, cx);
                if let Err(error) = result
                    && !mail::is_gone(&error)
                    && !error.is::<mail::DraftGone>()
                {
                    // Listed again in Drafts, where it still is.
                    this.pending.forget(View::Drafts, &account, &thread);
                    this.say_failure(t!(
                        "app-mailbox-draft-not-deleted",
                        error = error_text(&error)
                    ));
                    cx.notify();
                }
            })
            .ok();
        })
        .detach();
    }

    /// Whether `account`'s store has the thread's messages for `load_body` to read again
    /// (`in_store`), as `listed_light` asks for the shown account.
    fn store_has(&self, account: &str, mail: &Mail) -> bool {
        self.db_of(account).is_some()
            && in_store(
                mail,
                kept::window_of(&self.settings, account)
                    .cutoff_ms(chrono::Utc::now().timestamp_millis()),
            )
    }

    /// What `change` to `mail` (of `account`) does to the other mailboxes, at once: the
    /// same thread kept in memory elsewhere shows its star and read state, and it shows in
    /// the mailbox it goes to and leaves the ones it goes from (`pending`), before they are
    /// listed again.
    pub(super) fn reflect(&mut self, account: &str, mail: &Mail, change: mail::Change) {
        use mail::Change::*;
        let Some(thread) = mail.id.clone() else {
            return;
        };
        let mut now = mail.clone();
        match change {
            Star => now.starred = true,
            Unstar => now.starred = false,
            MarkRead => now.unread = false,
            MarkUnread => now.unread = true,
            _ => {}
        }
        // Kept in `pending` for a while: without its text when the store can give it back.
        if self.store_has(account, &now) {
            without_text(&mut now.row);
        }
        let pending = &mut self.pending;
        for kept in pending.rows_of(account, &thread) {
            kept.starred = now.starred;
            kept.unread = now.unread;
        }
        let (into, out_of) = reflected(change);
        // A shared mailbox's thread is never in the account's own mailboxes: archived,
        // trashed or marked spam, it goes to that mailbox's folder, listed from the server.
        let into = if mail.labels.iter().any(|l| l == mail::SHARED) {
            &[]
        } else {
            into
        };
        for &view in into {
            pending.add(view, account, &now);
        }
        for &view in out_of {
            pending.remove(view, account, &thread);
        }
        // Undone (or put back): no longer kept out of where the change it undoes took it
        // from, so those lists show it again as they list it.
        if let Some(undone) = change.inverse() {
            let (_, left) = reflected(undone);
            for &view in left.iter().filter(|view| !into.contains(view)) {
                pending.forget(view, account, &thread);
            }
        }
        // Out of the lists kept for a return at once, not only when one is shown: a listing
        // of one of them can agree with the change (and end it in `pending`) before another
        // is shown from memory. Undo puts it back in them.
        let back = matches!(change, Untrash | NotSpam | Unarchive);
        let changed = crate::pending::Changed {
            thread: (thread, account.to_string()),
            starred: now.starred,
            unread: now.unread,
            left: if back { &[] } else { out_of },
            back,
        };
        match &mut self.reflecting {
            Some(together) => together.push(changed),
            None => self.reflect_kept(&[changed]),
        }
    }

    /// `reflect`'s changes in the lists kept for a return.
    fn reflect_kept(&mut self, changes: &[crate::pending::Changed]) {
        crate::pending::reflect(
            &mut self.cache,
            &mut self.pruned,
            changes,
            self.mailbox,
            &self.account_id,
        );
    }

    /// `sync` for a thread by its id and account, listed or not.
    pub(super) fn sync_thread(
        &mut self,
        client: Arc<mail::Client>,
        account: String,
        id: String,
        change: mail::Change,
        removed: bool,
        cx: &mut Context<Self>,
    ) {
        // In every kept mailbox of its account at once; the change feed confirms it.
        self.relabel_kept(&account, &id, change);
        // Read or gone from the inbox here: its notification goes too.
        if matches!(
            change,
            mail::Change::MarkRead
                | mail::Change::Archive
                | mail::Change::Trash
                | mail::Change::Spam
        ) {
            crate::notify::withdraw(&account, &id);
        }
        // It follows what waits for the connection, so it waits too.
        if account == self.account_id {
            if self.outbox.changes.iter().any(|(queued, _)| *queued == id) {
                self.outbox.changes.push((id, change.into()));
                self.save_outbox();
                self.went_offline(cx);
                return;
            }
            // What waits in its store is not known until that is read (`outbox_read`).
            if self.outbox_pending.is_some()
                && let Some(store) = &self.store
            {
                let read = store.read_soon::<Outbox>("outbox");
                cx.spawn(async move |this, cx| {
                    read.await.ok();
                    this.update(cx, |this, cx| {
                        if this.outbox_pending.is_some() {
                            this.start_step(client, account, id, change, removed, cx);
                        } else {
                            this.sync_thread(client, account, id, change, removed, cx);
                        }
                    })
                    .ok();
                })
                .detach();
                return;
            }
        } else if self.away_waiting.contains(&account)
            && let Some(store) = self.other_stores.get(&account).cloned()
        {
            // Queued after what waits for this thread there, if anything does. Asked on the
            // store's writer, which adds it in the same step.
            let queued = {
                let id = id.clone();
                store.update_soon("outbox", move |outbox: &mut Outbox| {
                    let waiting = outbox.changes.iter().any(|(queued, _)| *queued == id);
                    if waiting {
                        outbox.changes.push((id, change.into()));
                    }
                    waiting
                })
            };
            self.away_queued += 1;
            cx.spawn(async move |this, cx| {
                let queued = matches!(queued.await, Ok(Ok(true)));
                this.update(cx, |this, cx| {
                    if queued {
                        this.refresh_away(&account, cx);
                    } else {
                        this.start_step(client, account, id, change, removed, cx);
                    }
                })
                .ok();
            })
            .detach();
            return;
        }
        self.start_step(client, account, id, change, removed, cx);
    }

    /// Makes a change to a thread with its account's connection. While a selection is
    /// acted on (`gathering`), kept to go out with the others (`start_steps`).
    fn start_step(
        &mut self,
        client: Arc<mail::Client>,
        account: String,
        id: String,
        change: mail::Change,
        removed: bool,
        cx: &mut Context<Self>,
    ) {
        if let Some(gathered) = &mut self.gathering {
            gathered.push(Gathered {
                client,
                account,
                id,
                change,
                removed,
            });
            return;
        }
        self.start_steps(
            vec![Gathered {
                client,
                account,
                id,
                change,
                removed,
            }],
            None,
            None,
            cx,
        );
    }

    /// Acts on a selection: what `f` starts with `start_step` goes out together, a batch
    /// of each account's threads at a time (`start_steps`), rather than a request each.
    pub(super) fn gather(
        &mut self,
        cx: &mut Context<Self>,
        f: impl FnOnce(&mut Self, &mut Context<Self>),
    ) {
        self.gather_after(None, cx, |this, cx| {
            // The lists kept for a return are changed together too, once `f` is over:
            // nothing it does looks at them.
            this.reflecting.get_or_insert_default();
            f(this, cx);
            let together = this.reflecting.take().unwrap_or_default();
            this.reflect_kept(&together);
        });
    }

    /// `gather`, with the changes going out only once `after` is over (a move: its label
    /// first). They are in line for their threads at once, so an Undo still follows them.
    pub(super) fn gather_after(
        &mut self,
        after: Option<Over>,
        cx: &mut Context<Self>,
        f: impl FnOnce(&mut Self, &mut Context<Self>),
    ) {
        let outer = self.gathering.replace(Vec::new());
        f(self, cx);
        let gathered = std::mem::replace(&mut self.gathering, outer).unwrap_or_default();
        match &mut self.gathering {
            // Inside another gathering: that one starts them.
            Some(outer) if after.is_none() => outer.extend(gathered),
            _ => {
                // Two threads or more: an action of its own in the queue (`queue.rs`).
                let job = self.begin_job(&gathered, cx);
                self.start_steps(gathered, after, job, cx);
            }
        }
    }

    /// Makes changes with their accounts' connections: those of one account and one change
    /// together, `BATCH` at a time, in the order they were made (`Step::run_all`).
    fn start_steps(
        &mut self,
        gathered: Vec<Gathered>,
        after: Option<Over>,
        job: Option<u64>,
        cx: &mut Context<Self>,
    ) {
        for batch in batches(gathered) {
            let first = &batch[0];
            let (client, account, change) =
                (first.client.clone(), first.account.clone(), first.change);
            if batch.iter().any(|g| g.removed) {
                self.shifted.insert(self.mailbox);
            }
            let ids: Vec<(String, bool)> =
                batch.iter().map(|g| (g.id.clone(), g.removed)).collect();
            // On disk before it goes out, and off it once settled: a change never heard
            // back about (a crash, power lost) is made by the next run (`outbox::recover`).
            let store = self.store_of(&account);
            let made: Vec<_> = ids
                .iter()
                .map(|(id, _)| (id.clone(), change.into()))
                .collect();
            let steps: Vec<_> = batch
                .into_iter()
                .map(|g| self.steps.start(g.account, g.id, g.change))
                .collect();
            let working = self.changing.begin();
            // In line now, behind the changes made before it (`turns.rs`), so what is made
            // after it (an Undo, which waits for it) never takes its place. What it waits
            // for (`after`) is ahead of it in line.
            let turn = self.turns.wait(&account);
            let after = after.clone();
            cx.spawn(async move |this, cx| {
                let turn = turn.await;
                if let Some(after) = after {
                    after.await.ok();
                }
                // Its action, or a thread of it, cancelled meanwhile: ended here, never
                // sent, and put back.
                let all = vec![true; ids.len()];
                let send = match job {
                    Some(job) => this
                        .update(cx, |this, cx| {
                            let threads: Vec<(&str, &str)> = ids
                                .iter()
                                .map(|(id, _)| (account.as_str(), id.as_str()))
                                .collect();
                            let send = this.jobs.turn(job, &threads);
                            this.queue_changed();
                            cx.notify();
                            send
                        })
                        .unwrap_or(all),
                    None => all,
                };
                let going: Vec<_> = made
                    .iter()
                    .zip(&send)
                    .filter(|(_, send)| **send)
                    .map(|(made, _)| made.clone())
                    .collect();
                let write_down = Going::writer(&store, &going);
                let results = cx
                    .background_executor()
                    .spawn(async move {
                        let _working = working;
                        let (mut sent, mut ended) = (Vec::new(), Vec::new());
                        for (index, step) in steps.into_iter().enumerate() {
                            if send[index] {
                                sent.push((index, step));
                            } else {
                                ended.push((index, step));
                            }
                        }
                        let mut results: Vec<Option<anyhow::Result<()>>> =
                            std::iter::repeat_with(|| None).take(send.len()).collect();
                        let ended_steps: Vec<_> = ended.iter().map(|(_, s)| s.clone()).collect();
                        let ended_results =
                            leaving::Step::end_all(&ended_steps, || super::queue::Cancelled.into());
                        for ((index, _), result) in ended.iter().zip(ended_results) {
                            results[*index] = Some(result);
                        }
                        if !sent.is_empty() {
                            write_down();
                            let sent_steps: Vec<_> = sent.iter().map(|(_, s)| s.clone()).collect();
                            let sent_results = leaving::Step::run_all(&sent_steps, &*client);
                            for ((index, _), result) in sent.iter().zip(sent_results) {
                                results[*index] = Some(result);
                            }
                        }
                        results
                            .into_iter()
                            .map(|result| {
                                result.unwrap_or_else(|| Err(anyhow::anyhow!("no answer")))
                            })
                            .collect::<Vec<_>>()
                    })
                    .await;
                drop(turn);
                this.update(cx, |this, cx| {
                    for ((id, removed), result) in ids.into_iter().zip(results) {
                        this.step_ended(account.clone(), id, change, removed, result, job, cx);
                    }
                    if let Some(store) = &store {
                        outbox::settled(store, made);
                    }
                    if job.is_some() {
                        cx.notify();
                    }
                })
                .ok();
            })
            .detach();
        }
    }

    /// Puts changes that could not go out in their account's offline queue, to be made once
    /// the connection is back. Whether it has a queue to keep them in.
    fn keep_for_later(
        &mut self,
        account: &str,
        changes: Vec<(String, outbox::Action)>,
        cx: &mut Context<Self>,
    ) -> bool {
        if account == self.account_id {
            self.outbox.changes.extend(changes);
            self.save_outbox();
            self.went_offline(cx);
        } else if self.queue_away(account, changes, cx) {
            self.notice = Some(t!("app-mailbox-account-offline"));
            cx.notify();
        } else {
            return false;
        }
        true
    }

    /// Before `action` goes to the server for threads `ids` of `account` outside
    /// `start_steps` (a label, a move, a delete for good): written down first
    /// (`outbox::setting_out`), so it is not lost if the app stops on its way. `None` when
    /// something before it waits for the connection: it is put in line after that and is
    /// not to be sent now.
    pub(super) fn going_out(
        &mut self,
        account: &str,
        ids: &[String],
        action: outbox::Action,
        cx: &mut Context<Self>,
    ) -> Option<Going> {
        let made: Vec<_> = ids.iter().map(|id| (id.clone(), action.clone())).collect();
        let waits = if account == self.account_id {
            let queued = |(id, _): &(String, outbox::Action)| ids.contains(id);
            self.outbox.changes.iter().any(queued)
        } else {
            self.away_waiting.contains(account)
        };
        if waits && self.keep_for_later(account, made.clone(), cx) {
            return None;
        }
        Some(Going {
            account: account.to_string(),
            store: self.store_of(account),
            made,
        })
    }

    /// `going_out`'s change came back from the server: off the record, and in line for the
    /// connection if it could not go out. Whether it was kept for later.
    pub(super) fn came_back(
        &mut self,
        going: Going,
        error: Option<&anyhow::Error>,
        cx: &mut Context<Self>,
    ) -> bool {
        let offline = error.is_some_and(|error| error.is::<mail::Offline>());
        let kept = offline && self.keep_for_later(&going.account, going.made.clone(), cx);
        if let Some(store) = &going.store {
            outbox::settled(store, going.made);
        }
        kept
    }

    /// `came_back` for each account's part of work that stops at the first account it fails
    /// for (`delete_each`, `empty_each`): those before it went through, and it and those
    /// after it are kept for the connection if it failed offline. Whether they were.
    pub(super) fn all_came_back(
        &mut self,
        goings: Vec<Going>,
        failed: Option<(&str, &anyhow::Error)>,
        cx: &mut Context<Self>,
    ) -> bool {
        let mut reached = false;
        let mut kept = failed.is_some();
        for going in goings {
            reached |= failed.is_some_and(|(account, _)| account == going.account);
            let error = failed.filter(|_| reached).map(|(_, error)| error);
            kept &= self.came_back(going, error, cx) || error.is_none();
        }
        kept
    }

    /// A change to a thread came back from the server: settled in order, kept for the
    /// connection if it could not go out, or undone here if it was refused.
    #[allow(clippy::too_many_arguments)]
    fn step_ended(
        &mut self,
        account: String,
        id: String,
        change: mail::Change,
        removed: bool,
        result: anyhow::Result<()>,
        job: Option<u64>,
        cx: &mut Context<Self>,
    ) {
        let settled = self.steps.settle(&account, &id);
        // A count asked for while it was on its way may not have it yet.
        if !matches!(change, mail::Change::Star | mail::Change::Unstar) {
            self.tally.touch(&account);
        }
        // Offline: keep the change in its account's queue and send it when the
        // connection is back. Asked now, not when it was made: the account shown may
        // have changed.
        let shown = account == self.account_id;
        let waiting: Vec<_> = settled
            .into_iter()
            .filter(|(_, end)| *end == End::Offline)
            .map(|(step, _)| (step.id.clone(), step.change.clone()))
            .collect();
        // An account with no store has nowhere to keep it: undone, and said.
        let kept = if waiting.is_empty() {
            shown || self.other_stores.contains_key(&account)
        } else {
            self.keep_for_later(&account, waiting, cx)
        };
        // A move's label, before its action may go (`queue::Jobs::prune`).
        let move_label = job
            .and_then(|job| self.jobs.get(job))
            .and_then(|job| match &job.kind {
                super::queue::Kind::Move { label, .. } => Some(label.clone()),
                super::queue::Kind::Change(_) => None,
            });
        // Counted in its action; of an action's failures, only the first is said.
        let say = match job {
            Some(job) => self.job_step_ended(job, (&account, &id), &result, kept),
            None => true,
        };
        let Err(error) = result else {
            return;
        };
        if kept && error.is::<mail::Offline>() {
            return;
        }
        // Taken out of a list but no longer there at all (deleted elsewhere): it stays
        // out here too, and out of the lists kept for a return.
        if removed && mail::is_gone(&error) {
            self.forget_kept(&account, &id, cx);
            for list in self.cache.values_mut() {
                list.retain(|m| {
                    m.id.as_deref() != Some(id.as_str())
                        || m.account.as_deref().unwrap_or(&self.account_id) != account
                });
            }
            self.persist(cx);
            return;
        }
        // Refused, or cancelled before it went out: put back as it was, wherever the thread
        // is by now. A cancel is not said.
        let cancelled = error.is::<super::queue::Cancelled>();
        if cancelled || job.is_some() {
            self.put_back(&account, &id, change, removed, cx);
            // A move cancelled: its label, on first (the move waits for it), comes off.
            if cancelled
                && let Some(label) = move_label
                && let Some(row) = self.row_of(&id, &account)
            {
                self.moved.remove(&(id.clone(), account.clone()));
                self.remove_label(row, label, cx);
            }
        } else {
            // As before: a star or a read flag refused alone is left to the next check.
            if let Some(undo) = change.inverse() {
                self.relabel_kept(&account, &id, undo);
            }
            if removed && let Some(row) = self.row_of(&id, &account) {
                self.done[row] = false;
                if let Some(position) = self.history.iter().rposition(|i| *i == row) {
                    self.forget_cleared(position, cx);
                }
            }
        }
        if cancelled {
            cx.notify();
        } else if say {
            self.fail(error, cx);
        }
    }

    /// "Load more" at the end of the list: the next page of the mailbox.
    /// Where each account's next page in every account's `view` starts.
    pub(super) fn set_all_pages(&mut self, view: View, pages: HashMap<String, String>) {
        if view == View::ALL_INBOXES {
            self.all_inboxes_whole = self.all_inboxes_reached && pages.is_empty();
        }
        if pages.is_empty() {
            self.next_pages.remove(&view);
            self.all_next.remove(&view);
        } else {
            // That there is a next page. The accounts' tokens are in `all_next`.
            self.next_pages.insert(view, String::new());
            self.all_next.insert(view, pages);
        }
    }

    /// The next page of every account that has one, merged into every account's mailbox.
    fn load_more_of_all(&mut self, from_top: bool, cx: &mut Context<Self>) {
        // A check here lists every account again as deep as it was when it started: a page
        // landing first would be cut away by it. This one waits, and starts as soon as the
        // check is in (its answer redraws the list, which asks again).
        if self.loading_more || self.fetching() {
            return;
        }
        let view = self.mailbox;
        let pages = self.all_next.get(&view).cloned().unwrap_or_default();
        let labels: HashMap<String, Option<String>> = self
            .every_accounts(view)
            .into_iter()
            .map(|(id, _, label)| (id, label))
            .collect();
        let asked: Vec<_> = pages
            .iter()
            .filter_map(|(id, page)| {
                Some((
                    id.clone(),
                    self.client_for(Some(id))?,
                    labels.get(id)?.clone(),
                    page.clone(),
                    self.db_of(id),
                    self.store_of(id),
                ))
            })
            .collect();
        if asked.is_empty() {
            // Theirs are accounts that are not connected.
            self.more_failed.insert(view);
            return;
        }
        self.loading_more = true;
        self.pause_fills();
        cx.notify();
        let generation = self.account_gen;
        let count = if from_top { self.mails.len() + 30 } else { 30 };
        let query = self.query.clone();
        let started = pages.clone();
        let messages = self.messages_in(view);
        cx.spawn(async move |this, cx| {
            let executor = cx.background_executor();
            let results = futures::future::join_all(asked.into_iter().map(
                |(id, client, label, page, db, store)| {
                    let from = (!from_top).then(|| page.clone());
                    let account = id.clone();
                    let listing = within(executor, move || {
                        more_of_account(
                            &*client,
                            db.as_deref(),
                            store.as_deref(),
                            &account,
                            view.base(),
                            label.as_deref(),
                            count,
                            from.as_deref(),
                            messages,
                        )
                    });
                    async move {
                        let (listing, refills) = match listing.await {
                            Ok((listed, refills)) => (Ok(listed), refills),
                            Err(error) => (Err(error), false),
                        };
                        ((id, page, listing), refills)
                    }
                },
            ))
            .await;
            let refilled: Vec<String> = results
                .iter()
                .filter(|(_, refills)| *refills)
                .map(|((id, _, _), _)| id.clone())
                .collect();
            let results: Vec<kept::MoreOf> = results.into_iter().map(|(more, _)| more).collect();
            this.update(cx, |this, cx| {
                if this.account_gen != generation {
                    return;
                }
                this.loading_more = false;
                this.refill(&refilled, cx);
                // Another search was run meanwhile: these are not its results.
                if this.mailbox != view || (view.base() == View::Search && this.query != query) {
                    cx.notify();
                    return;
                }
                // A check listed the mailbox again meanwhile, and its pages start elsewhere:
                // these would leave a gap. Drawing asks again from where they start now.
                if this.all_next.get(&view) != Some(&started) {
                    cx.notify();
                    return;
                }
                let mut pages = this.all_next.get(&view).cloned().unwrap_or_default();
                let mut list = this.listed();
                let before = list.len();
                // A listing made meanwhile has other pages: what is not from them is left.
                let known: HashSet<ThreadKey> = this
                    .mails
                    .iter()
                    .map(|mail| this.thread_key(mail))
                    .collect();
                let first_error = kept::more_of_every(&mut list, &known, &mut pages, results);
                if from_top && list.len() == before && !pages.is_empty() {
                    this.more_failed.insert(view); // or it would ask without end
                }
                this.set_all_pages(view, pages);
                this.install(list, cx);
                match first_error {
                    Some(error) => this.page_failed(view, error, cx),
                    None => this.page_failures = 0,
                }
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    /// Waits a moment with the next page: changes are still on their way.
    fn ask_again_soon(&mut self, cx: &mut Context<Self>) {
        self.loading_more = true;
        let generation = self.account_gen;
        cx.spawn(async move |this, cx| {
            cx.background_executor()
                .timer(Duration::from_millis(300))
                .await;
            this.update(cx, |this, cx| {
                if this.account_gen == generation {
                    this.loading_more = false;
                    cx.notify(); // drawing it asks again
                }
            })
            .ok();
        })
        .detach();
    }

    /// The next page is due: what is left below the list's view is less than a few of its
    /// heights. In points, so it holds at any interface zoom. Never before the list has
    /// been laid out (its height is not known yet).
    pub(super) fn near_list_end(&self) -> bool {
        let left =
            from_screen(self.list_scroll.max_offset().y) + from_screen(self.list_scroll.offset().y);
        page_due(left, from_screen(self.list_scroll.bounds().size.height))
    }

    /// Whether the list has a height yet (it is laid out once drawn).
    pub(super) fn list_laid_out(&self) -> bool {
        from_screen(self.list_scroll.bounds().size.height) > 0.
    }

    pub(super) fn load_more(&mut self, cx: &mut Context<Self>) {
        if self.loading_more || self.more().is_none() {
            return;
        }
        // From the kept mail's cursor: clearing threads moves nothing there.
        if !self.mailbox.is_every()
            && let Some(token) = self.more().cloned()
            && kept::as_kept(&token).is_some()
        {
            if !self.load_more_kept(token, cx) {
                self.more_failed.insert(self.mailbox);
            }
            return;
        }
        // With threads cleared from the list, what follows moved up, and a page token from
        // before could start past it: ask from the top, once the clearing is through, for
        // as many as are listed and a page. Rows already read cost nothing.
        let from_top = self.shifted.contains(&self.mailbox) && self.mails.len() + 30 <= 500;
        if from_top && self.writes.any() {
            self.ask_again_soon(cx);
            return;
        }
        if self.mailbox.is_every() {
            self.load_more_of_all(from_top, cx);
            return;
        }
        let count = if from_top { self.mails.len() + 30 } else { 30 };
        let (Some(client), Some(page)) = (self.connection.clone(), self.more().cloned()) else {
            return;
        };
        if self.loading_more {
            return;
        }
        self.loading_more = true;
        self.pause_fills();
        cx.notify();
        let view = self.mailbox;
        let label_id = match view {
            View::Label(index) => self.labels.get(index).map(|label| label.id.clone()),
            View::Search => Some(self.query.clone()),
            _ => None,
        };
        let generation = self.account_gen;
        let query = self.query.clone();
        let asked = page.clone();
        let interactive = view.base() == View::Search
            || self.kind_of(&self.account_id) == Some(AccountKind::Jmap);
        let messages = self.messages_in(view);
        let store = self.store.clone();
        cx.spawn(async move |this, cx| {
            let result = within(cx.background_executor(), move || {
                let page = (!from_top).then_some(page.as_str());
                let (mut threads, next) = crate::checking::interactive_if(interactive, || {
                    list_page(&*client, view, label_id.as_deref(), count, page, messages)
                })?;
                if let Some(store) = &store {
                    crate::blocking::Screen::load(store).drop_threads(view, &mut threads);
                }
                anyhow::Ok((threads, next))
            })
            .await;
            this.update(cx, |this, cx| {
                // A different account was opened meanwhile: this answer is not for it.
                if this.account_gen != generation {
                    return;
                }
                this.loading_more = false;
                this.tend_fills(cx);
                if this.mailbox != view || (view == View::Search && this.query != query) {
                    cx.notify();
                    return;
                }
                if !page_still_next(this.next_pages.get(&view), &asked) {
                    cx.notify(); // drawing asks again, from where the next page starts now
                    return;
                }
                match result {
                    Ok((threads, next)) => {
                        this.page_failures = 0;
                        match next {
                            Some(page) => this.next_pages.insert(view, page),
                            None => this.next_pages.remove(&view),
                        };
                        let known: HashSet<String> =
                            this.mails.iter().filter_map(|m| m.id.clone()).collect();
                        let fresh: Vec<Mail> = threads
                            .into_iter()
                            .filter(|s| !known.contains(&s.id))
                            .map(|summary| Mail::listed(summary, view))
                            .collect();
                        if from_top && fresh.is_empty() && this.next_pages.contains_key(&view) {
                            this.more_failed.insert(view); // or it would ask without end
                        }
                        if from_top {
                            // Mail that came meanwhile is in it too, and belongs on top.
                            let mut list = this.listed();
                            list.extend(fresh);
                            list.sort_by_key(|mail| std::cmp::Reverse(mail.timestamp_ms));
                            this.install(list, cx);
                        } else {
                            this.done.extend(std::iter::repeat_n(false, fresh.len()));
                            this.mails.extend(fresh);
                            this.cache.insert(this.mailbox, this.listed_light());
                            this.persist(cx);
                        }
                    }
                    Err(error) => this.page_failed(view, error, cx),
                }
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    /// Sent (`view`) opened or reloaded: the copies its accounts kept are filed in it now
    /// (`file_kept_copies`).
    fn file_sent_copies(&mut self, view: View, cx: &mut Context<Self>) {
        let accounts: Vec<String> = if view.is_every() {
            self.settings
                .accounts
                .iter()
                .map(|a| a.id.clone())
                .collect()
        } else {
            vec![self.account_id.clone()]
        };
        for account in accounts {
            self.file_kept_copies(&account, false, cx);
        }
    }

    /// Checks for mail. With the sample data, everything that was cleared arrives again.
    pub(super) fn reload(&mut self, cx: &mut Context<Self>) {
        self.reload_gen += 1;
        // An invitation that could not be read is read again, the next time it is shown.
        self.invites.retain(|_, events| events.is_some());
        if !self.is_demo() {
            self.counted = None;
            self.relisted.clear();
            self.refresh_labels(true, cx);
            self.refresh(cx);
            // One that was running quietly is what was asked for now.
            self.checks.show();
            if self.mailbox.base() == View::Sent {
                self.file_sent_copies(self.mailbox, cx);
            }
            return;
        }
        self.done.fill(false);
        self.history.clear();
        self.picked.clear();
        self.history_groups.clear();
        self.back.clear();
        self.forward.clear();
        self.selected = 0;
        self.palette = false;
        cx.notify();
    }
}

/// A thread's messages, as `load_body` and `prefetch` found them.
enum Opened {
    /// Kept on this Mac, still current.
    Kept(Box<Row>),
    /// From the server.
    Fetched(Vec<mail::Message>),
}

/// A listed row with its messages, from the mail kept on this Mac (`db`): only when they are
/// there and still the ones it lists (`data::merge`). Blocking (disk).
fn read_kept(db: Option<&nimbra_core::mailstore::MailStore>, listed: &Row) -> Option<Box<Row>> {
    let mut kept = db?.thread_listed(listed).ok()??;
    kept.account = listed.account.clone();
    listing::merge(&[kept], vec![listed.clone()])
        .pop()
        .filter(|row| row.loaded)
        .map(Box::new)
}

/// One account's part of every account's mailbox: its rows, where its next page starts,
/// and its count (`listing::AccountInbox`).
type EveryPart = listing::AccountInbox<Mail>;

/// What each account's own record of every account's mailbox becomes
/// (`keep_every_records`): of `sources` (an account, its store, its record, and whether its
/// kept mail holds the mailbox), each that the kept mail does not hold and whose account
/// answered in `parts`, with the rows it answered, kept as `persist` keeps a list.
fn records_answered<S>(
    sources: impl IntoIterator<Item = (Option<String>, S, String, bool)>,
    parts: &[(String, anyhow::Result<EveryPart>)],
) -> Vec<(S, String, Vec<crate::data::Row>)> {
    sources
        .into_iter()
        .filter(|(_, _, _, kept)| !kept)
        .filter_map(|(account, store, record, _)| {
            let account = account?;
            let (mails, ..) = parts
                .iter()
                .find(|(id, _)| *id == account)?
                .1
                .as_ref()
                .ok()?;
            let rows = listing::kept(
                mails
                    .iter()
                    .filter(|mail| !mail.id.as_deref().is_some_and(super::composer::made_up))
                    .map(|mail| &*mail.row),
            );
            Some((store, record, rows))
        })
        .collect()
}

/// A listing of every account's mailbox (`fetch_every`) while its answers come in.
/// The mailboxes a change to a thread puts it in, and the ones it takes it out of, before
/// their listings show it (`Nimbra::reflect`). Trash and Spam take it out of every mailbox
/// that does not list them, Drafts too.
fn reflected(change: mail::Change) -> (&'static [View], &'static [View]) {
    use mail::Change::*;
    const LEFT: &[View] = &[
        View::Inbox,
        View::Primary,
        View::Updates,
        View::Promotions,
        View::Social,
        View::Starred,
        View::Important,
        View::Drafts,
        View::Sent,
        View::Done,
        View::AllMail,
    ];
    match change {
        Star => (&[View::Starred], &[]),
        Unstar => (&[], &[View::Starred]),
        Archive => (&[View::Done], &[View::Inbox]),
        Unarchive => (&[View::Inbox], &[View::Done]),
        Trash => (&[View::Trash], LEFT),
        Untrash => (&[], &[View::Trash]),
        Spam => (&[View::Spam], LEFT),
        NotSpam => (&[View::Inbox], &[View::Spam]),
        MarkRead | MarkUnread => (&[], &[]),
    }
}

struct EveryListing {
    view: View,
    check: u64,
    seen: Asked,
    /// When the counts were asked for (`Tally::stamp`).
    stamp: u64,
    generation: u64,
    /// How many accounts were asked, and how many have answered.
    asked: usize,
    answered: usize,
    /// How many of them failed, and the first error.
    failed: usize,
    first_error: Option<anyhow::Error>,
    /// Whether some of it is on screen.
    listed: bool,
    /// The accounts whose rows from before stayed on screen when the first answers went
    /// in, as they had not answered yet: replaced by what they answer, kept if they fail.
    carried: HashSet<String>,
    /// The accounts that could not be checked (an error, or out of time): their rows from
    /// before stay on screen (`listing::earlier_rows_stay`).
    unchecked: HashSet<String>,
}

/// The records (`record_of`) of every account's mailboxes, with `labels` of their labels
/// (`every_labels`): conversations and messages one by one, as `record_for` names them.
fn every_records(labels: usize) -> impl Iterator<Item = String> {
    crate::place::PLAIN
        .into_iter()
        .chain([View::Search])
        .chain((0..labels).map(View::Label))
        .flat_map(|base| {
            let view = View::every(base);
            [false, true].map(|messages| record_of(view, None, messages))
        })
}

/// One account's part of every account's `view` from its kept mail: its change feed
/// applied, then its newest `count` kept rows (listed from the server the first time),
/// where its next page starts, and its count. Blocking (network).
fn every_kept(
    client: &mail::Client,
    db: &nimbra_core::mailstore::MailStore,
    account: &str,
    view: View,
    label_id: Option<&str>,
    count: usize,
    messages: bool,
) -> anyhow::Result<(EveryPart, bool)> {
    let view = view.base();
    nimbra_core::mailstore::sync(client, db, &[])?;
    let page = kept::rows_down_to(client, db, view, label_id, count, messages)?;
    let refills = kept::refills(&page, messages);
    let unread = listing::mailbox_count(client, view, label_id);
    let rows = page
        .rows
        .into_iter()
        .map(|row| kept::kept_mail(row, Some(account)))
        .collect();
    Ok((
        (rows, kept::next_token(page.more, page.cursor), unread),
        refills,
    ))
}

/// One account's next page in every account's `view`, from `from` (the top when `None`):
/// from its kept mail when the token is the store's, else from the server. Rows marked with
/// the account, and whether a list of messages was kept (`kept::refills`). Blocking
/// (network).
#[allow(clippy::too_many_arguments)]
fn more_of_account(
    client: &mail::Client,
    db: Option<&nimbra_core::mailstore::MailStore>,
    store: Option<&crate::store::Store>,
    account: &str,
    view: View,
    label_id: Option<&str>,
    count: usize,
    from: Option<&str>,
    messages: bool,
) -> anyhow::Result<(kept::NextPage, bool)> {
    let kept = from.map_or(Some(None), |from| kept::as_kept(from).map(Some));
    if let (Some(db), Some(cursor)) = (db, kept)
        && nimbra_core::mailstore::stored_name(view, label_id).is_some()
    {
        let mut page = kept::page_of(client, db, view, label_id, cursor, count, messages)?;
        screened(store, view, &mut page.rows);
        let refills = kept::refills(&page, messages);
        let rows = page
            .rows
            .into_iter()
            .map(|row| kept::kept_mail(row, Some(account)))
            .collect();
        return Ok(((rows, kept::next_token(page.more, page.cursor)), refills));
    }
    // A cursor of kept mail that is not open any more: never sent to the server.
    if from.is_some_and(|from| kept::as_kept(from).is_some()) {
        anyhow::bail!("the kept mail is not open");
    }
    let (threads, next) = list_page(client, view, label_id, count, from, messages)?;
    let mut rows = threads
        .into_iter()
        .map(|summary| listing::of_account::<Mail>(summary, account))
        .collect();
    screened(store, view, &mut rows);
    Ok(((rows, next), false))
}

/// Whether a row is of the conversation `id` names (a thread's id, or one of its messages'
/// rows): a message's row of that thread, or that thread's row.
fn same_conversation(mail: &Mail, id: &str) -> bool {
    mail.id
        .as_deref()
        .is_some_and(|own| mail::thread_of_row(own) == mail::thread_of_row(id))
}

/// What a row opens to: a conversation's messages, or for a message listed on its own
/// (`mail::message_row_id`) that message alone, with none of its conversation's before it.
/// Blocking (network).
pub(super) fn read_row(client: &mail::Client, id: &str) -> anyhow::Result<Vec<mail::Message>> {
    if mail::is_message_row(id) {
        Ok(vec![client.message(id)?])
    } else {
        client.thread(id)
    }
}

/// A page of a mailbox from the server: its messages one by one with `messages`
/// (`Provider::messages_page`), else its conversations. Blocking (network).
pub(super) fn list_page(
    client: &mail::Client,
    view: View,
    label_id: Option<&str>,
    count: usize,
    from: Option<&str>,
    messages: bool,
) -> anyhow::Result<(Vec<mail::Summary>, Option<String>)> {
    if messages {
        client.messages_page(view, label_id, count, from)
    } else {
        client.threads_page(view, label_id, count, from)
    }
}

/// `listing::account_view` of a mailbox's messages one by one: an account's first page of
/// them in every account's `view`, marked with the account, where its next page starts,
/// and its count (of conversations). Blocking (network).
fn account_messages(
    client: &mail::Client,
    account: &str,
    view: View,
    label_id: Option<&str>,
    count: usize,
) -> anyhow::Result<EveryPart> {
    let view = view.base();
    let (messages, next) = client.messages_page(view, label_id, count, None)?;
    let unread = listing::mailbox_count(client, view, label_id);
    let rows = messages
        .into_iter()
        .map(|summary| listing::of_account(summary, account))
        .collect();
    Ok((rows, next, unread))
}

/// `listing::first_page` of a mailbox's messages one by one (`Provider::messages_page`):
/// the account's address and feed point, the first messages, and the labels and counts
/// when asked for. Blocking (network).
fn first_messages_page(
    client: &mail::Client,
    view: View,
    label_id: Option<&str>,
    count: usize,
    need_labels: bool,
    known_labels: &[String],
    counts_wanted: bool,
) -> anyhow::Result<listing::FirstPage> {
    let (email, history_id) = client.profile()?;
    let (threads, next_page) = client.messages_page(view, label_id, count, None)?;
    // Labels are a nicety; the mailbox still loads without them.
    let labels = need_labels.then(|| client.labels().unwrap_or_default());
    let ids = match &labels {
        Some(labels) => listing::count_ids(labels.iter().map(|l| l.id.as_str())),
        None => listing::count_ids(known_labels.iter().map(String::as_str)),
    };
    let counts = if counts_wanted || need_labels {
        client.counts(&ids)
    } else {
        HashMap::new()
    };
    Ok(listing::FirstPage {
        email,
        history_id,
        threads,
        labels,
        counts,
        next_page,
    })
}

/// Each feed produces a batch for just one account, including its overflow count.
/// Check again after picture lookup in case the user muted it while we waited.
pub(super) fn deliver_new_mail(
    settings: &crate::settings::Settings,
    account: &str,
    news: &nimbra_core::notifying::NewMail,
    faces: &[Option<Vec<u8>>],
    mut show: impl FnMut(&str, &str, &str, bool, Option<crate::notify::Sender<'_>>),
) {
    if !settings.notifies_account(account) || news.fresh.is_empty() {
        return;
    }
    for (mail, face) in news.named.iter().zip(faces) {
        show(
            &format!("acct:{account}:{}", mail.id),
            &mail.sender,
            &mail.subject,
            settings.notify_sound,
            Some(crate::notify::Sender {
                name: &mail.sender,
                address: &mail.sender_address,
                picture: face.as_deref(),
            }),
        );
    }
    if news.more > 0 {
        show(
            &format!("acct:{account}:more"),
            "Nimbra",
            &t!("app-mailbox-more-new", n = news.more),
            settings.notify_sound,
            None,
        );
    }
    eprintln!("nimbra: {} new unread threads", news.fresh.len());
}

/// Where notification pictures are looked up, and the sources to ask.
pub(super) type NotificationPictures = (
    std::sync::Arc<dyn super::pictures::Lookup>,
    Vec<nimbra_core::avatars::Source>,
);

/// How long new-mail notifications wait for their senders' pictures, all together. Past it
/// they show without one; a picture still on its way is kept for the list all the same.
const FACE_WAIT: std::time::Duration = std::time::Duration::from_secs(1);

/// The sender's picture for each mail to notify about, in order, or none for those not
/// found within `FACE_WAIT`. Each is looked up on a thread of its own, at once. Blocking (up
/// to `FACE_WAIT`): off the main thread.
pub(super) fn faces_of(
    named: &[mail::Summary],
    pictures: Option<&NotificationPictures>,
) -> Vec<Option<Vec<u8>>> {
    let Some((lookup, sources)) = pictures else {
        return vec![None; named.len()];
    };
    let deadline = std::time::Instant::now() + FACE_WAIT;
    let waiting: Vec<_> = named
        .iter()
        .map(|mail| {
            let (sent, face) = std::sync::mpsc::sync_channel(1);
            let (lookup, sources) = (lookup.clone(), sources.clone());
            let (address, authenticity) = (mail.sender_address.clone(), mail.authenticity);
            std::thread::spawn(move || {
                let _ = sent.send(super::pictures::for_notification(
                    lookup.as_ref(),
                    &sources,
                    &address,
                    authenticity,
                ));
            });
            face
        })
        .collect();
    waiting
        .into_iter()
        .map(|face| {
            let left = deadline.saturating_duration_since(std::time::Instant::now());
            face.recv_timeout(left).ok().flatten()
        })
        .collect()
}

/// New mail to tell about (`notifying::new_mail`): the inbox's (`inbox`), and with
/// `notify_filed` the mail filed in the account's own folders (`filed`,
/// `Changes::new_unread_elsewhere`). Blocked senders' are put away wherever they came, so
/// filed mail is screened even when it does not notify (the badge may count it). Blocking
/// (network).
fn news_of(
    client: &mail::Client,
    store: Option<&nimbra_core::store::Store>,
    inbox: &[String],
    filed: Vec<String>,
    notify_filed: bool,
) -> nimbra_core::notifying::NewMail {
    let filed: Vec<String> = filed.into_iter().filter(|t| !inbox.contains(t)).collect();
    if notify_filed {
        let all = inbox.iter().cloned().chain(filed).collect();
        return nimbra_core::notifying::new_mail(client, store, all);
    }
    if let Some(store) = store
        && !filed.is_empty()
    {
        crate::blocking::screen(client, store, filed);
    }
    nimbra_core::notifying::new_mail(client, store, inbox.to_vec())
}

/// Elapsed wait time using both monotonic and wall-clock time: macOS pauses `Instant`
/// during sleep, so wall-clock time ends the wait right after waking. A clock set back
/// (`wall == None`) falls back to `fallback` so the check runs instead of stalling.
fn wall_elapsed(monotonic: Duration, wall: Option<Duration>, fallback: Duration) -> Duration {
    monotonic.max(wall.unwrap_or(fallback))
}

/// How long the shown account may take to connect (`waiting`) before `watch_wait` stops
/// looking for it every few seconds: signed out, it is not.
const CONNECTING: Duration = Duration::from_secs(60);

/// How long `watch_for_mail` waits before its next look: 3 seconds while no connection is
/// ready yet (at launch, or right after an account switch while the keychain connects) for
/// up to `CONNECTING`, 15 seconds after a failed first look, 0 on a ready first look, and
/// otherwise `interval`, clamped up to any active cooldown.
fn watch_wait(
    first: bool,
    ready: bool,
    waiting: Duration,
    failed: bool,
    interval: Duration,
    cooling: Option<Duration>,
) -> Duration {
    let base = if !ready && waiting < CONNECTING {
        Duration::from_secs(3)
    } else if !ready {
        interval
    } else if first && failed {
        Duration::from_secs(15)
    } else if first {
        Duration::ZERO
    } else {
        interval
    };
    base.max(cooling.unwrap_or_default())
}

/// The rows of new mail that go in the lists: those `news` has of the inbox's (`inbox`),
/// never mail filed in a folder, which is not in the inbox or All inboxes.
fn arrivals(
    client: &mail::Client,
    news: &nimbra_core::notifying::NewMail,
    inbox: &[String],
) -> Vec<Mail> {
    const LISTED: usize = 20;
    let mut rows: Vec<Mail> = news
        .named
        .iter()
        .filter(|summary| inbox.contains(&summary.id))
        // A notification only needs the row. Opening the conversation (or the
        // normal prefetch policy) decides when to read its messages.
        .cloned()
        .map(Mail::from_summary)
        .collect();
    let unnamed = news
        .fresh
        .iter()
        .filter(|id| inbox.contains(id))
        .filter(|id| !news.named.iter().any(|named| &named.id == *id))
        .take(LISTED.saturating_sub(rows.len()));
    for id in unnamed {
        if let Ok(summary) = client.summary(id, false) {
            rows.push(Mail::from_summary(summary));
        }
    }
    rows
}

pub(super) fn stored(mails: &[Mail]) -> Vec<crate::data::Row> {
    mails
        .iter()
        .map(|mail| super::outgoing::kept_row(&mail.row).into_owned())
        .collect()
}

/// The mailbox to open first at launch, from where the window was left (`place`), when
/// that is one of `account`'s own plain mailboxes (not a label, nor every account's).
pub(super) fn first_view(place: &crate::place::Place, account: &str) -> Option<View> {
    (place.account == account)
        .then(|| place.plain_view())
        .flatten()
        .filter(|view| !view.is_every())
}

/// A wait on the server for a change (`mail::Provider::wait_for_change`), on its way.
type LeftWait = std::pin::Pin<Box<gpui::Task<bool>>>;

/// What the mail store is opened with (`Nimbra::open_store`, `prefetch`): the account, the
/// mailbox shown first and where its rows are kept, and the account's connection.
pub(super) struct StoreRead {
    pub(super) account: String,
    pub(super) view: View,
    pub(super) view_record: String,
    pub(super) kept_label: Option<Option<String>>,
    /// The mailbox lists messages one by one (`Nimbra::messages_in`).
    pub(super) messages: bool,
    pub(super) window: nimbra_core::mailstore::Window,
    pub(super) client: Option<Arc<mail::Client>>,
    /// The store and mail database already open for the account (it was connected while
    /// another was shown, `open_other_store`): read, not opened again.
    pub(super) open: Option<OpenStore>,
    /// The other accounts whose labels and counts are read from their stores alongside
    /// (`KeptElsewhere`), so every Space's sidebar has them before those accounts connect.
    pub(super) others: Vec<String>,
}

/// Another account's labels and counts, as its store last kept them: read with the shown
/// account's store (`StoreRead::others`), before that account connects.
pub(super) struct KeptElsewhere {
    pub(super) account: String,
    labels: Option<Vec<mail::Label>>,
    tally: Option<crate::tally::Kept>,
}

/// How long the shown account's store read waits for the other accounts' (`run`), once its
/// own is done: one still asking the keychain is read again as it connects.
const ELSEWHERE_WAIT: Duration = Duration::from_millis(150);

/// Starts reading what the stores of `accounts` last kept of their labels and counts, each
/// on a thread of its own (a store's key may wait on the keychain). One that can't be opened
/// sends nothing: it is read again as it connects (`open_other_store`).
fn read_kept_elsewhere(accounts: Vec<String>) -> std::sync::mpsc::Receiver<KeptElsewhere> {
    let (sent, read) = std::sync::mpsc::channel();
    for account in accounts {
        let sent = sent.clone();
        let _ = std::thread::Builder::new()
            .name("nimbra-kept-elsewhere".into())
            .spawn(move || {
                let Ok(store) = crate::store::Store::open_quietly(&account) else {
                    return;
                };
                let _ = sent.send(KeptElsewhere {
                    labels: store.load::<Saved>("meta").map(|saved| saved.labels),
                    tally: store.load::<crate::tally::Kept>(crate::tally::RECORD),
                    account,
                });
            });
    }
    read
}

/// An account's store and mail database, as they are open while it is not shown.
pub(super) struct OpenStore {
    pub(super) store: Arc<crate::store::Store>,
    pub(super) db: Option<Arc<nimbra_core::mailstore::MailStore>>,
}

/// The store, opened, and what the mailbox shown first has in it.
pub(super) struct StoreOpened {
    pub(super) view: View,
    store: Arc<crate::store::Store>,
    saved: Option<Saved>,
    mails: Option<Vec<Mail>>,
    next: Option<String>,
    db: Option<Arc<nimbra_core::mailstore::MailStore>>,
    unsent: nimbra_core::sending::Recovery,
    later: Vec<Scheduled>,
    snoozed: Vec<Snooze>,
    /// The open email as it was last drawn (`mail_views::FirstLook`).
    first_look: Option<crate::mail_views::FirstLook>,
    /// The counts last known (`tally::Kept`).
    tally: Option<crate::tally::Kept>,
    /// The other accounts' labels and counts, as their stores kept them.
    elsewhere: Vec<KeptElsewhere>,
}

/// A change on its way to the server outside `start_steps` (`Nimbra::going_out`), until
/// it comes back (`Nimbra::came_back`).
pub(super) struct Going {
    account: String,
    store: Option<Arc<crate::store::Store>>,
    made: Vec<(String, outbox::Action)>,
}

impl Going {
    /// What writes it down (`outbox::setting_out`), to call where it is sent, just before.
    /// Blocking (disk).
    pub(super) fn write_down(&self) -> impl FnOnce() + Send + 'static {
        Going::writer(&self.store, &self.made)
    }

    fn writer(
        store: &Option<Arc<crate::store::Store>>,
        made: &[(String, outbox::Action)],
    ) -> impl FnOnce() + Send + 'static {
        let (store, made) = (store.clone(), made.to_vec());
        move || {
            if let Some(store) = store
                && outbox::setting_out(&store, &made).is_err()
            {
                eprintln!("nimbra: could not write down a change on its way");
            }
        }
    }
}

impl StoreRead {
    /// Opens the store and reads the first mailbox's page, and the other accounts' labels
    /// and counts beside it (`others`). Blocking. `reading` (the keychain being read,
    /// `Nimbra::read_keychain`) ends once the store is open.
    pub(super) fn run(mut self, reading: Option<leaving::Working>) -> anyhow::Result<StoreOpened> {
        let others = std::mem::take(&mut self.others);
        if others.is_empty() {
            return self.read_own(reading);
        }
        let read = read_kept_elsewhere(others);
        let opened = self.read_own(reading)?;
        // What is read by then, and shortly after: never held up by another's keychain.
        let until = std::time::Instant::now() + ELSEWHERE_WAIT;
        let mut elsewhere = Vec::new();
        while let Ok(kept) =
            read.recv_timeout(until.saturating_duration_since(std::time::Instant::now()))
        {
            elsewhere.push(kept);
        }
        Ok(StoreOpened {
            elsewhere,
            ..opened
        })
    }

    /// The account's own part of `run`.
    fn read_own(self, reading: Option<leaving::Working>) -> anyhow::Result<StoreOpened> {
        let StoreRead {
            account,
            view,
            view_record,
            kept_label,
            messages,
            window,
            client,
            open,
            others: _,
        } = self;
        // Open already: what was left on its way was queued again as it opened (doing so
        // now would send twice what is on its way from here), and its counts were read.
        let reused = open.is_some();
        let (store, db) = match open {
            Some(OpenStore { store, db }) => (store, db),
            None => {
                let opened = crate::store::Store::open(&account);
                drop(reading);
                let store = Arc::new(opened?);
                if outbox::recover(&store).is_err() {
                    eprintln!("nimbra: could not queue the changes left on their way");
                }
                // The mail kept on this Mac, where the mailbox lists from; else (no
                // database, or a mailbox it does not keep) its record.
                let db = Nimbra::open_db(&store, window);
                (store, db)
            }
        };
        let saved: Option<Saved> = store.load("meta");
        let kept = match (&db, &kept_label) {
            (Some(db), Some(label)) => db
                .page_of(view, label.as_deref(), None, listing::PAGE, messages)
                .ok(),
            _ => None,
        }
        .filter(|page| !page.rows.is_empty() || page.end);
        let (mut mails, next) = match kept {
            Some(page) => (
                Some(
                    page.rows
                        .into_iter()
                        .map(|row| kept::kept_mail(row, None))
                        .collect::<Vec<Mail>>(),
                ),
                kept::next_token(!page.end, page.cursor),
            ),
            None => (store.load(&view_record).map(loaded), None),
        };
        for mail in mails.iter_mut().flatten() {
            mail.refresh_time();
        }
        if let Some(mails) = &mut mails {
            screened(Some(&store), view, mails);
        }
        let later = scheduled::list(&store);
        let snoozed: Vec<Snooze> = store.load(nimbra_core::snooze::LIST).unwrap_or_default();
        if let Some(client) = &client {
            client.keep_rows_in(&store);
        }
        let unsent = client.map_or_else(Default::default, |client| {
            if let Some(mut older) = store.load::<Outbox>("outbox")
                && !older.mail.is_empty()
            {
                older.mail.retain(|mail| {
                    !Job::queued(&account, &client, &store, mail.clone())
                        .is_ok_and(|job| job.keep())
                });
                // Only the mail: the changes may have moved on meanwhile.
                let left = older.mail;
                let moved = store.update("outbox", |outbox: &mut Outbox| outbox.mail = left);
                if moved.is_err() {
                    eprintln!("nimbra: could not move the offline queue over");
                }
            }
            Job::recover(&account, &client, &store)
        });
        let first_look = store
            .load::<crate::mail_views::Kept>(crate::mail_views::KEPT_LOOK)
            .and_then(crate::mail_views::Kept::read);
        let tally = (!reused)
            .then(|| store.load::<crate::tally::Kept>(crate::tally::RECORD))
            .flatten();
        Ok(StoreOpened {
            view,
            store,
            saved,
            mails,
            next,
            db,
            unsent,
            later,
            snoozed,
            first_look,
            tally,
            elsewhere: Vec::new(),
        })
    }
}

/// An account not shown, after a look at its change feed (`changed`: it named threads):
/// what changed brought into every mailbox its kept mail has (`db`: moved, read, deleted
/// elsewhere), and its sidebar counts of `ids`. They are counted when the feed changed, and
/// otherwise when due (`listing::counts_due`: once a session, then every
/// `listing::COUNT_EVERY`), so every account's labels have counts, not only the shown
/// one's. `None`: none were counted. Failing to bring the kept mail up to date only waits
/// for the next look. Blocking (network).
pub(super) fn catch_up_other(
    client: &mail::Client,
    db: Option<&nimbra_core::mailstore::MailStore>,
    ids: &[String],
    changed: bool,
) -> Option<crate::tally::Counts> {
    let mut counts = None;
    if changed && let Some(db) = db {
        match nimbra_core::mailstore::sync(client, db, ids) {
            Ok(synced) => counts = synced.counts,
            Err(_) => eprintln!("nimbra: could not bring an account's kept mail up to date"),
        }
    }
    if counts.is_none() && !ids.is_empty() && (changed || listing::counts_due(client, ids)) {
        counts = Some(client.counts(ids)).filter(|counts| !counts.is_empty());
    }
    counts
}

/// A list as it was kept, as rows to draw.
pub(super) fn loaded(rows: Vec<crate::data::Row>) -> Vec<Mail> {
    rows.into_iter().map(Mail::from).collect()
}

/// `mails` minus those `done`, the messages' text and HTML dropped (`without_text`) from
/// those `held` says the store has, but for the rows in `keep` (`Nimbra::listed_light`).
fn light(
    mails: &[Mail],
    done: &[bool],
    keep: &HashSet<usize>,
    held: impl Fn(&Mail) -> bool,
) -> Vec<Mail> {
    mails
        .iter()
        .enumerate()
        .zip(done)
        .filter(|(_, done)| !**done)
        .map(|((i, mail), _)| {
            let mut mail = mail.clone();
            if mail.loaded && !keep.contains(&i) && held(&mail) {
                without_text(&mut mail.row);
            }
            mail
        })
        .collect()
}

/// Whether the store has a thread's messages for `load_body` to open again, in a mailbox
/// it lists: a thread inside its window (a draft whatever its age). Never a row made up for
/// a new draft, whose messages are only in memory.
fn in_store(mail: &Mail, cutoff: Option<i64>) -> bool {
    mail.id
        .as_deref()
        .is_some_and(|id| !super::composer::made_up(id))
        && (cutoff.is_none_or(|cutoff| mail.timestamp_ms >= cutoff) || crate::data::has_draft(mail))
}

/// A thread without its messages' text and HTML, to be read again (`loaded` false). Every
/// message's headers stay, folded: what reads them from a list kept for a return (address
/// search, `vouched`, the composer's suggestions) still finds them, and it shows each
/// earlier message's line while it loads.
fn without_text(row: &mut crate::data::Row) {
    let headers: Vec<crate::data::Earlier> = row
        .earlier
        .iter()
        .map(|e| crate::data::Earlier {
            sender: e.sender.clone(),
            snippet: e.snippet.clone(),
            blocks: Vec::new(),
            expanded: false,
            header: e.header.clone(),
            html: None,
        })
        .collect();
    row.earlier = headers.into();
    row.body = Default::default();
    row.aside = Default::default();
    row.showing_aside = false;
    row.html = None;
    row.loaded = false;
}

#[cfg(test)]
mod light_tests {
    use super::*;

    /// The sample inbox with real-looking ids (`merge` goes by them), its first thread
    /// the one with earlier messages.
    fn threads() -> Vec<Mail> {
        let mut mails = crate::data::inbox();
        let with_earlier = mails
            .iter()
            .position(|m| !m.earlier.is_empty())
            .expect("a sample thread with earlier messages");
        mails.swap(0, with_earlier);
        for (i, m) in mails.iter_mut().enumerate() {
            m.id = Some(format!("t{i}"));
        }
        assert!(mails.len() >= 3 && mails.iter().all(|m| m.loaded));
        mails
    }

    #[test]
    fn a_cached_list_keeps_no_text_but_where_asked() {
        let mails = threads();
        let mut done = vec![false; mails.len()];
        done[2] = true;
        let kept = light(&mails, &done, &HashSet::from([1]), |_| true);
        assert_eq!(kept.len(), mails.len() - 1, "a thread done is left out");
        assert!(!kept[0].loaded && kept[0].html.is_none());
        assert!(kept[0].body.is_empty() && !kept[0].has_html());
        assert!(kept[0].earlier.iter().all(|e| e.blocks.is_empty()));
        assert_eq!(kept[0].subject, mails[0].subject, "the row itself stays");
        assert!(
            kept[1].loaded && kept[1].body.len() == mails[1].body.len(),
            "kept whole"
        );
        // What a message window does with its own copy (`with_content`): it comes back.
        let back = crate::data::merge(&mails[..1], vec![kept[0].clone()]).remove(0);
        assert!(back.loaded && back.html == mails[0].html);
        assert_eq!(
            back.earlier[0].blocks.len(),
            mails[0].earlier[0].blocks.len()
        );
    }

    #[test]
    fn a_cached_list_keeps_every_message_s_headers() {
        let mails = threads();
        let kept = light(&mails, &vec![false; mails.len()], &HashSet::new(), |_| true);
        let headers = |m: &Mail| -> Vec<crate::data::Header> {
            m.earlier.iter().map(|e| e.header.clone()).collect()
        };
        let addresses = |m: &Mail| -> Vec<String> {
            headers(m)
                .iter()
                .flat_map(|h| std::iter::once(&h.from).chain(&h.to).chain(&h.cc))
                .map(|p| p.address.clone())
                .collect()
        };
        // What address search and `vouched` read of a list kept for a return.
        assert!(!kept[0].loaded);
        assert_eq!(kept[0].earlier.len(), mails[0].earlier.len());
        assert!(!addresses(&kept[0]).is_empty());
        assert_eq!(addresses(&kept[0]), addresses(&mails[0]));
        assert!(
            kept[0]
                .earlier
                .iter()
                .zip(mails[0].earlier.iter())
                .all(|(k, m)| k.header.authenticity == m.header.authenticity
                    && k.sender == m.sender
                    && k.snippet == m.snippet)
        );
        assert!(
            kept[0]
                .earlier
                .iter()
                .all(|e| !e.expanded && e.html.is_none())
        );
    }

    #[test]
    fn a_draft_made_up_here_keeps_its_text() {
        let mut mails = threads();
        let id = "nimbra-draft-1";
        assert!(super::super::composer::made_up(id));
        mails[0].id = Some(id.into());
        mails[0].labels = vec!["DRAFT".into()];
        assert!(!in_store(&mails[0], None), "only in memory");
        let kept = light(&mails, &vec![false; mails.len()], &HashSet::new(), |m| {
            in_store(m, None)
        });
        assert!(kept[0].loaded && kept[0].body.len() == mails[0].body.len());
        assert!(!kept[1].loaded, "a thread the store has is still light");
    }

    #[test]
    fn a_thread_the_store_has_not_keeps_its_text() {
        let mut mails = threads();
        let cutoff = 1_000;
        mails[0].timestamp_ms = cutoff - 1; // past the window: a later page's
        mails[1].timestamp_ms = cutoff - 1;
        mails[1].labels = vec!["DRAFT".into()]; // kept whatever its age
        mails[2].timestamp_ms = cutoff;
        mails[3].id = None; // the sample data's
        assert!(!in_store(&mails[0], Some(cutoff)));
        assert!(in_store(&mails[1], Some(cutoff)));
        assert!(in_store(&mails[2], Some(cutoff)));
        assert!(in_store(&mails[0], None), "a window of everything");
        assert!(!in_store(&mails[3], None));
        let all = vec![false; mails.len()];
        let kept = light(&mails, &all, &HashSet::new(), |m| in_store(m, Some(cutoff)));
        assert!(kept[0].loaded && kept[0].html == mails[0].html);
        assert!(!kept[1].loaded && !kept[2].loaded);
        assert!(kept[3].loaded);
        // A mailbox the store does not list (Snoozed, a label not known yet): all whole.
        let kept = light(&mails, &all, &HashSet::new(), |_| false);
        assert!(kept.iter().zip(&mails).all(|(k, m)| k.loaded == m.loaded
            && k.body.len() == m.body.len()
            && k.html == m.html));
    }
}

/// The threads at the top of a list `prefetch` downloads: a thread in full is 120 units of
/// the 6,000 a minute, so not the whole screen.
const PREFETCH_AHEAD: usize = 3;

/// How many of the list's own heights before its end the next page starts loading: far
/// enough ahead that a page is there before a steady scroll reaches the end.
const LOOKAHEAD_SCREENS: f32 = 2.5;

/// Drops what an account blocks from a page of an inbox (`crate::blocking::Screen`: the Blocked
/// label and the blocked senders, from its store), so blocked mail never shows in one, not
/// even for the moment before it is moved away. Any other mailbox, or no store, is left as
/// it is. A page may come back shorter, even empty: where the next one starts is unchanged,
/// and an empty list with more to come asks for it (`next_page_coming`). Blocking (disk).
pub(super) fn screened<T: listing::Listed>(
    store: Option<&crate::store::Store>,
    view: View,
    rows: &mut Vec<T>,
) {
    if let Some(store) = store
        && inbox_like(view)
        && !rows.is_empty()
    {
        crate::blocking::Screen::load(store).drop_rows(view, rows);
    }
}

/// Whether the next page is due, with `left` points of list below its view and a view
/// `view_h` points tall. Not before the list has a height: it would always look due.
fn page_due(left: f32, view_h: f32) -> bool {
    view_h > 0. && left < view_h * LOOKAHEAD_SCREENS
}

/// Whether a page asked for from `asked` still follows the list: a check that listed the
/// mailbox again meanwhile starts its next page elsewhere (or has none), and appending this
/// one would leave a gap above it, or rows twice.
fn page_still_next(next: Option<&String>, asked: &str) -> bool {
    next.is_some_and(|next| next == asked)
}

/// Whether a mailbox's first page goes ahead of the account's other requests
/// (`quota::interactive`): a search, which someone is waiting on as they type, or a JMAP
/// mailbox's first load, its loading screen up (`first_load`: nothing listed, `Loading`).
/// A check of a mailbox already shown, even an empty one, waits its turn.
fn first_page_waited_on(view: View, jmap: bool, first_load: bool) -> bool {
    view.base() == View::Search || (jmap && first_load)
}

#[cfg(test)]
#[test]
fn opening_the_store_reports_incomplete_send_recovery() {
    let store = Arc::new(crate::store::Store::temp());
    store.save("sending-unreadable", &42_u32).unwrap();
    let read = StoreRead {
        account: String::new(),
        view: View::Inbox,
        view_record: "inbox".into(),
        kept_label: None,
        messages: false,
        window: Default::default(),
        client: Some(nimbra_core::testing::Fake::new("me@example.com")),
        open: Some(OpenStore {
            store: store.clone(),
            db: None,
        }),
        others: Vec::new(),
    };
    let opened = read.read_own(None).unwrap();
    assert!(opened.unsent.incomplete);
    assert!(opened.unsent.jobs.is_empty());
    assert_eq!(store.load::<u32>("sending-unreadable"), Some(42));
}

#[cfg(test)]
mod filed_mail_tests {
    use super::*;
    use nimbra_core::testing::Fake;

    fn ids(list: &[String]) -> Vec<&str> {
        list.iter().map(String::as_str).collect()
    }

    #[test]
    fn muting_one_feed_silences_its_threads_and_summary_but_keeps_unread_rows() {
        let fake = Fake::new("me@example.com");
        for id in ["a", "b", "c", "d"] {
            fake.add(Fake::thread(id, &["INBOX", "Label_1", "UNREAD"], 2));
        }
        fake.add(Fake::thread("filed", &["Label_1", "UNREAD"], 1));
        let client: Arc<mail::Client> = fake;
        let inbox = ["a", "b", "c", "d"].map(String::from);
        let news = news_of(
            &*client,
            None,
            &inbox,
            vec!["a".into(), "filed".into()],
            true,
        );
        let rows = arrivals(&*client, &news, &inbox);
        let faces = faces_of(&news.named, None);
        assert_eq!(news.more, 2);
        assert_eq!(rows.len(), 4);
        assert!(rows.iter().all(|row| row.unread));

        // Two feeds can use the same thread ids. The selected account can change
        // and a mute can be applied while pictures are being fetched.
        let mut settings = crate::settings::Settings {
            active: "team".into(),
            notify_sound: true,
            ..Default::default()
        };
        let alerts = |settings: &crate::settings::Settings, account: &str| {
            let mut shown = Vec::new();
            deliver_new_mail(
                settings,
                account,
                &news,
                &faces,
                |id, _, _, sound, sender| {
                    shown.push((id.to_owned(), sound, sender.is_some()));
                },
            );
            shown
        };
        settings.muted_accounts.insert("team".into());
        assert!(alerts(&settings, "team").is_empty());
        let shown = alerts(&settings, "");
        assert_eq!(shown.len(), 4);
        assert_eq!(shown[0], ("acct::a".into(), true, true));
        assert_eq!(shown[3], ("acct::more".into(), true, false));
        settings.active.clear();
        assert!(alerts(&settings, "team").is_empty());
        settings.muted_accounts.clear();
        settings.notify_sound = false;
        let shown = alerts(&settings, "team");
        assert_eq!(shown[0], ("acct:team:a".into(), false, true));
        assert!(shown.iter().all(|(_, sound, _)| !sound));
        settings.notifications = false;
        assert!(alerts(&settings, "team").is_empty());
        assert!(alerts(&settings, "").is_empty());
    }

    #[test]
    fn filed_mail_notifies_only_when_wanted_and_never_joins_the_lists() {
        let fake = Fake::new("me@example.com");
        *fake.labels.lock().unwrap() = vec![mail::Label::new("Label_1", "Work")];
        fake.add(Fake::thread("in", &["INBOX", "UNREAD"], 2));
        fake.add(Fake::thread("filed", &["Label_1", "UNREAD"], 1));
        let client: Arc<mail::Client> = fake.clone();
        let store = crate::store::Store::temp();
        let inbox = vec!["in".to_string()];
        let filed = || vec!["filed".to_string()];

        // Notify about: Inbox. The filed thread is screened but never told about.
        let news = news_of(&*client, Some(&store), &inbox, filed(), false);
        assert_eq!(ids(&news.fresh), ["in"]);
        // All folders: both are told about, but only the inbox's goes in the lists.
        let news = news_of(&*client, Some(&store), &inbox, filed(), true);
        assert_eq!(ids(&news.fresh), ["in", "filed"]);
        let rows = arrivals(&*client, &news, &inbox);
        let listed: Vec<String> = rows.iter().filter_map(|m| m.id.clone()).collect();
        assert_eq!(ids(&listed), ["in"]);
        assert!(!rows[0].loaded, "arrival only needs the summary");
    }

    #[test]
    fn a_blocked_sender_filed_in_a_folder_never_notifies() {
        let fake = Fake::new("me@example.com");
        *fake.labels.lock().unwrap() = vec![mail::Label::new("Label_1", "Work")];
        fake.add(Fake::thread("filed", &["Label_1", "UNREAD"], 1));
        let client: Arc<mail::Client> = fake.clone();
        let store = crate::store::Store::temp();
        nimbra_core::blocking::set(&store, "filed@example.com", true).unwrap();
        for notify_filed in [true, false] {
            let news = news_of(
                &*client,
                Some(&store),
                &[],
                vec!["filed".into()],
                notify_filed,
            );
            assert!(news.fresh.is_empty(), "{notify_filed}");
            assert!(news.named.is_empty());
        }
    }
}

#[cfg(test)]
mod paging_tests {
    use super::*;

    #[test]
    fn trash_and_spam_take_a_thread_out_of_drafts_as_well() {
        let (into, left) = reflected(mail::Change::Trash);
        assert_eq!(into, &[View::Trash]);
        assert!(left.contains(&View::Drafts) && left.contains(&View::Inbox));
        assert!(!left.contains(&View::Trash));
        assert!(reflected(mail::Change::Spam).1.contains(&View::Drafts));
        // Undone, it only leaves Trash: what Trash took it out of is forgotten instead.
        assert_eq!(reflected(mail::Change::Untrash).1, &[View::Trash]);
        assert!(reflected(mail::Change::MarkRead).1.is_empty());
    }

    fn row(id: &str, sender: &str) -> crate::data::Row {
        crate::data::Row {
            id: Some(id.into()),
            sender_address: sender.into(),
            labels: vec!["INBOX".into()],
            ..Default::default()
        }
    }

    #[test]
    fn an_inbox_page_comes_without_blocked_senders_threads() {
        let store = crate::store::Store::temp();
        assert!(crate::blocking::set(&store, "Spam@Ads.example", true).unwrap());
        let page = || {
            vec![
                row("a", "friend@example.com"),
                row("b", "spam@ads.example"),
                row("c", "Spam <spam@ads.example>"),
            ]
        };
        let ids = |rows: &[crate::data::Row]| {
            rows.iter().filter_map(|r| r.id.clone()).collect::<Vec<_>>()
        };
        for view in [View::Inbox, View::Primary, View::ALL_INBOXES] {
            let mut rows = page();
            screened(Some(&store), view, &mut rows);
            assert_eq!(ids(&rows), ["a"], "{view:?}");
        }
        // Every page may be all blocked: it comes back empty, and paging goes on.
        let mut rows = vec![row("b", "spam@ads.example")];
        screened(Some(&store), View::Inbox, &mut rows);
        assert!(rows.is_empty());
        // Any other mailbox keeps them, and so does a list with no store.
        let mut rows = page();
        screened(Some(&store), View::AllMail, &mut rows);
        assert_eq!(rows.len(), 3);
        let mut rows = page();
        screened(None, View::Inbox, &mut rows);
        assert_eq!(rows.len(), 3);
        // Unblocked, they are listed again.
        assert!(crate::blocking::set(&store, "spam@ads.example", false).unwrap());
        let mut rows = page();
        screened(Some(&store), View::Inbox, &mut rows);
        assert_eq!(rows.len(), 3);
    }

    #[test]
    fn the_next_page_starts_two_and_a_half_screens_before_the_end() {
        assert!(page_due(1999., 800.));
        assert!(!page_due(2000., 800.));
        assert!(page_due(0., 800.));
    }

    #[test]
    fn the_reach_grows_with_the_list() {
        assert!(!page_due(1500., 500.));
        assert!(page_due(1500., 1000.));
    }

    #[test]
    fn a_list_not_laid_out_yet_asks_for_nothing() {
        assert!(!page_due(0., 0.));
        assert!(!page_due(-10., 0.));
    }

    #[test]
    fn only_a_first_load_or_a_search_goes_ahead() {
        // A JMAP mailbox's loading screen: someone is waiting on it.
        assert!(first_page_waited_on(View::Inbox, true, true));
        // An empty JMAP mailbox checked again: in the background, like the rest.
        assert!(!first_page_waited_on(View::Inbox, true, false));
        // Other accounts' first loads keep their place, as before.
        assert!(!first_page_waited_on(View::Inbox, false, true));
        // A search always goes ahead.
        assert!(first_page_waited_on(View::Search, false, false));
        assert!(first_page_waited_on(View::Search, true, false));
    }

    #[test]
    fn a_page_lands_only_where_the_list_still_ends() {
        let next = "t2".to_string();
        assert!(page_still_next(Some(&next), "t2"));
        // Listed again meanwhile: the next page is another one, or there is none.
        assert!(!page_still_next(Some(&next), "t5"));
        assert!(!page_still_next(None, "t5"));
    }
}

#[cfg(test)]
mod opening_tests {
    use super::*;

    fn opening(shown: bool) -> Opening {
        Opening {
            view: View::Sent,
            from: View::Inbox,
            account_gen: 3,
            serial: 1,
            shown,
        }
    }

    #[test]
    fn a_quick_read_goes_to_the_mailbox_from_the_one_it_was_clicked_in() {
        assert_eq!(
            opening(false).landing(3, View::Inbox, false),
            Landing::Enter
        );
    }

    #[test]
    fn a_read_for_another_account_is_dropped() {
        assert_eq!(
            opening(false).landing(4, View::Inbox, false),
            Landing::Stale
        );
        assert_eq!(opening(true).landing(4, View::Sent, true), Landing::Stale);
    }

    #[test]
    fn a_read_is_dropped_once_another_mailbox_is_on_screen() {
        assert_eq!(
            opening(false).landing(3, View::Drafts, false),
            Landing::Stale
        );
        assert_eq!(opening(true).landing(3, View::Inbox, true), Landing::Stale);
    }

    #[test]
    fn a_slow_read_fills_the_loading_mailbox_unless_newer_mail_came_first() {
        assert_eq!(opening(true).landing(3, View::Sent, true), Landing::Fill);
        assert_eq!(opening(true).landing(3, View::Sent, false), Landing::Stale);
    }
}

#[cfg(test)]
mod first_view_tests {
    use super::*;

    fn place(account: &str, view: View) -> crate::place::Place {
        crate::place::Place {
            account: account.into(),
            view: Some(view.number()),
            label: None,
            every_label: None,
            spaces: Default::default(),
        }
    }

    #[test]
    fn a_launch_opens_straight_into_the_mailbox_it_was_left_in() {
        assert_eq!(first_view(&place("a1", View::Spam), "a1"), Some(View::Spam));
        assert_eq!(
            first_view(&place("a1", View::Inbox), "a1"),
            Some(View::Inbox)
        );
    }

    #[test]
    fn not_another_accounts_mailbox_nor_every_accounts() {
        assert_eq!(first_view(&place("a2", View::Spam), "a1"), None);
        assert_eq!(
            first_view(&place("a1", View::every(View::Inbox)), "a1"),
            None
        );
        let label = crate::place::Place {
            account: "a1".into(),
            view: None,
            label: Some("Label_1".into()),
            every_label: None,
            spaces: Default::default(),
        };
        assert_eq!(first_view(&label, "a1"), None);
    }
}

#[cfg(test)]
mod notification_tests {
    use super::*;

    fn labels(list: &[&str]) -> Vec<String> {
        list.iter().map(|l| l.to_string()).collect()
    }

    #[test]
    fn a_notification_opens_in_the_inbox_on_screen_when_that_lists_the_thread() {
        let inbox = labels(&["INBOX", "UNREAD", "CATEGORY_PERSONAL"]);
        // The shown account's thread: All inboxes, its Inbox and the split tab that takes
        // it stay; another tab or mailbox goes to its Inbox.
        assert_eq!(notification_view(View::ALL_INBOXES, "a", "a", &inbox), None);
        assert_eq!(notification_view(View::Inbox, "a", "a", &inbox), None);
        assert_eq!(notification_view(View::Primary, "a", "a", &inbox), None);
        assert_eq!(
            notification_view(View::Updates, "a", "a", &inbox),
            Some(View::Inbox)
        );
        assert_eq!(
            notification_view(View::Starred, "a", "a", &inbox),
            Some(View::Inbox)
        );
        assert_eq!(
            notification_view(View::every(View::Starred), "a", "a", &inbox),
            Some(View::Inbox)
        );
        // Another account's: All inboxes (or every account's tab that takes it) stays;
        // the shown account's Inbox or tabs do not list it.
        assert_eq!(notification_view(View::ALL_INBOXES, "a", "b", &inbox), None);
        assert_eq!(
            notification_view(View::every(View::Primary), "a", "b", &inbox),
            None
        );
        assert_eq!(
            notification_view(View::Inbox, "a", "b", &inbox),
            Some(View::ALL_INBOXES)
        );
        assert_eq!(
            notification_view(View::Primary, "a", "b", &inbox),
            Some(View::ALL_INBOXES)
        );
        // Out of the inbox already: no inbox lists it.
        assert_eq!(
            notification_view(View::ALL_INBOXES, "a", "b", &labels(&["UNREAD"])),
            Some(View::ALL_INBOXES)
        );
    }

    #[test]
    fn a_thread_asked_for_is_looked_for_in_a_few_listings() {
        let mut wanted = Wanted {
            account: "a".into(),
            id: "t".into(),
            listings: Wanted::LISTINGS,
        };
        let kept = std::iter::from_fn(|| Some(wanted.missed()))
            .take(5)
            .collect::<Vec<_>>();
        assert_eq!(kept, [true, true, false, false, false]);
        // A search result's: the first listing only.
        let mut once = Wanted {
            listings: 1,
            ..wanted.clone()
        };
        assert!(!once.missed());
    }
}

/// A change `start_step` was asked for while a selection was acted on (`gather`).
pub(super) struct Gathered {
    client: Arc<mail::Client>,
    pub(super) account: String,
    pub(super) id: String,
    pub(super) change: mail::Change,
    removed: bool,
}

/// Changes sent together at most: enough that a selection of hundreds takes a few
/// requests, few enough that each batch answers quickly and the list moves as they land.
pub(super) const BATCH: usize = 100;

/// The gathered changes in batches for `Step::run_all`, in order: each a run of one
/// account's same change, a thread at most once, `BATCH` at most.
fn batches(gathered: Vec<Gathered>) -> Vec<Vec<Gathered>> {
    let mut batches: Vec<Vec<Gathered>> = Vec::new();
    for g in gathered {
        let joins = batches.last().is_some_and(|batch| {
            batch.len() < BATCH
                && batch[0].account == g.account
                && batch[0].change == g.change
                && !batch.iter().any(|b| b.id == g.id)
        });
        match batches.last_mut() {
            Some(batch) if joins => batch.push(g),
            _ => batches.push(vec![g]),
        }
    }
    batches
}

/// Work that other work waits for (`gather_after`): over when its sender is used or dropped.
pub(super) type Over = futures::future::Shared<futures::channel::oneshot::Receiver<()>>;

/// A new piece of such work: the sender that ends it, and what waits for it. Dropping the
/// sender at once makes work that is already over.
pub(super) fn over() -> (futures::channel::oneshot::Sender<()>, Over) {
    let (end, over) = futures::channel::oneshot::channel();
    (end, futures::FutureExt::shared(over))
}

#[cfg(test)]
mod batch_tests {
    use super::*;
    use nimbra_core::testing::Fake;

    #[test]
    fn a_selection_goes_in_batches_of_one_account_and_change_each_thread_once_in_order() {
        let client: Arc<mail::Client> = Fake::new("me@example.com");
        let g = |account: &str, id: &str, change| Gathered {
            client: client.clone(),
            account: account.to_string(),
            id: id.to_string(),
            change,
            removed: true,
        };
        use mail::Change::{Archive, Unarchive};
        let mut gathered: Vec<Gathered> = (0..BATCH + 3)
            .map(|n| g("a", &format!("t{n}"), Archive))
            .collect();
        gathered.push(g("b", "t0", Archive));
        gathered.push(g("b", "t0", Unarchive));
        gathered.push(g("b", "t1", Unarchive));
        gathered.push(g("b", "t1", Unarchive));
        let order: Vec<(String, String)> = gathered
            .iter()
            .map(|g| (g.account.clone(), g.id.clone()))
            .collect();
        let batches = batches(gathered);
        let shape: Vec<(&str, usize, mail::Change)> = batches
            .iter()
            .map(|b| (b[0].account.as_str(), b.len(), b[0].change))
            .collect();
        assert_eq!(
            shape,
            [
                ("a", BATCH, Archive),
                ("a", 3, Archive),
                ("b", 1, Archive),
                ("b", 2, Unarchive),
                ("b", 1, Unarchive)
            ]
        );
        let after: Vec<(String, String)> = batches
            .iter()
            .flatten()
            .map(|g| (g.account.clone(), g.id.clone()))
            .collect();
        assert_eq!(after, order, "nothing reordered");
    }
}

#[cfg(test)]
mod other_account_tests {
    use super::*;
    use nimbra_core::mailstore::MailStore;
    use nimbra_core::testing::Fake;
    use std::sync::atomic::Ordering;

    #[test]
    fn an_account_not_shown_gets_its_labels_counted_once_a_session_and_on_changes() {
        let fake = Fake::new("me@example.com");
        fake.add(Fake::thread("a", &["INBOX", "UNREAD"], 2));
        fake.add(Fake::thread("b", &["Label_1", "UNREAD"], 1));
        let client: Arc<mail::Client> = fake.clone();
        let ids = listing::count_ids(["Label_1"]);
        // Nothing changed and nothing kept: counted all the same, the labels too.
        let counts = catch_up_other(&*client, None, &ids, false).expect("counted");
        assert_eq!(counts["Label_1"], (1, 1));
        assert_eq!(counts["INBOX"], (1, 1));
        // Counted: a quiet look asks nothing more.
        let asked = fake.counts_asked.load(Ordering::SeqCst);
        assert!(catch_up_other(&*client, None, &ids, false).is_none());
        assert_eq!(fake.counts_asked.load(Ordering::SeqCst), asked);
        // A change counts again, through its kept mail or without.
        assert!(catch_up_other(&*client, None, &ids, true).is_some());
        let db = MailStore::temp();
        assert!(catch_up_other(&*client, Some(&db), &ids, true).is_some());
        // No labels known: nothing to count.
        assert!(catch_up_other(&*client, None, &[], true).is_none());
    }

    #[test]
    fn watch_wait_retries_quickly_when_connecting_and_honours_cooldown() {
        let interval = Duration::from_secs(60);
        let now = Duration::ZERO;
        assert_eq!(
            watch_wait(true, false, now, false, interval, None),
            Duration::from_secs(3)
        );
        // After an account switch (`first == false`) while the new account connects:
        assert_eq!(
            watch_wait(false, false, now, false, interval, None),
            Duration::from_secs(3)
        );
        // Still not connected a minute on (signed out): the usual interval, not every 3 s.
        assert_eq!(
            watch_wait(false, false, CONNECTING, false, interval, None),
            interval
        );
        assert_eq!(
            watch_wait(true, true, now, true, interval, None),
            Duration::from_secs(15)
        );
        assert_eq!(
            watch_wait(true, true, now, false, interval, None),
            Duration::ZERO
        );
        assert_eq!(
            watch_wait(false, true, now, false, interval, None),
            interval
        );
        assert_eq!(
            watch_wait(
                false,
                true,
                now,
                false,
                interval,
                Some(Duration::from_secs(120))
            ),
            Duration::from_secs(120)
        );
    }

    #[test]
    fn wall_elapsed_catches_sleep_and_clock_rewind() {
        let wait = Duration::from_secs(60);
        // Normal ticking: monotonic and wall agree.
        assert_eq!(
            wall_elapsed(Duration::from_secs(10), Some(Duration::from_secs(10)), wait),
            Duration::from_secs(10)
        );
        // Slept for 5 minutes: monotonic paused at 5s, wall jumped to 305s.
        assert_eq!(
            wall_elapsed(Duration::from_secs(5), Some(Duration::from_secs(305)), wait),
            Duration::from_secs(305)
        );
        // Clock moved backwards (`None`): ends the wait immediately.
        assert_eq!(wall_elapsed(Duration::from_secs(5), None, wait), wait);
    }
}

#[cfg(test)]
mod every_record_tests {
    use super::*;

    #[test]
    fn every_records_are_every_accounts_mailboxes_and_only_theirs() {
        let records: HashSet<String> = every_records(4).collect();
        for messages in [false, true] {
            for view in [
                View::ALL_INBOXES,
                View::every(View::Sent),
                View::every(View::Search),
                View::every(View::Label(3)),
            ] {
                assert!(
                    records.contains(&record_of(view, None, messages)),
                    "{view:?}"
                );
            }
            for (view, label) in [
                (View::Inbox, None),
                (View::Sent, None),
                (View::Label(3), Some("Label_3")),
            ] {
                assert!(
                    !records.contains(&record_of(view, label, messages)),
                    "{view:?}"
                );
            }
        }
    }
}

#[cfg(test)]
mod every_labels_tests {
    use super::*;

    fn names(merged: &[listing::NamedLabel]) -> Vec<(String, Vec<String>)> {
        merged
            .iter()
            .map(|n| {
                let ids = n.ids.iter().map(|(a, id)| format!("{a}:{id}")).collect();
                (n.name.clone(), ids)
            })
            .collect()
    }

    #[test]
    fn gmails_labels_and_imap_tags_merge_by_name_beside_the_imap_folders() {
        let gmail = [mail::Label::new("Label_1", "Work")];
        let imap = [
            mail::Label::new("f576f726b", "Work"),
            mail::Label::new("f41726368697665", "Archive"),
            mail::Label::tag("k776f726b", "work"),
            mail::Label::tag("k75726765", "urgent"),
        ];
        let merged = listing::labels_by_name([("g", &gmail[..]), ("i", &imap[..])]);
        assert_eq!(
            names(&merged),
            [
                ("Archive".into(), vec!["i:f41726368697665".into()]),
                ("urgent".into(), vec!["i:k75726765".into()]),
                (
                    "Work".into(),
                    vec!["g:Label_1".into(), "i:k776f726b".into()]
                ),
            ]
        );
        // With no tag of its name, an IMAP folder merges with Gmail's label, as before.
        let merged = listing::labels_by_name([("g", &gmail[..]), ("i", &imap[..2])]);
        assert_eq!(
            names(&merged),
            [
                ("Archive".into(), vec!["i:f41726368697665".into()]),
                (
                    "Work".into(),
                    vec!["g:Label_1".into(), "i:f576f726b".into()]
                ),
            ]
        );
    }
}

#[cfg(test)]
mod records_answered_tests {
    use super::*;

    fn mail(id: &str) -> Mail {
        let mut mail = crate::data::inbox().remove(0);
        mail.id = Some(id.to_string());
        mail
    }

    fn source(account: &str, kept: bool) -> (Option<String>, &'static str, String, bool) {
        (
            Some(account.to_string()),
            "store",
            format!("view-6 of {account}"),
            kept,
        )
    }

    #[test]
    fn an_accounts_answer_in_every_accounts_mailbox_replaces_its_own_record() {
        let parts = vec![
            // Nothing snoozed any more: its record from when it was shown alone goes.
            ("a".to_string(), Ok((Vec::new(), None, 0))),
            ("b".to_string(), Ok((vec![mail("b1")], None, 0))),
            // Not checked: what it saved stays.
            ("c".to_string(), Err(anyhow::anyhow!("offline"))),
        ];
        let sources = [source("a", false), source("b", false), source("c", false)];
        let records = records_answered(sources, &parts);
        let ids: Vec<_> = records
            .iter()
            .map(|(_, record, rows)| {
                let rows: Vec<_> = rows.iter().map(|row| row.id.clone()).collect();
                (record.as_str(), rows)
            })
            .collect();
        assert_eq!(
            ids,
            [
                ("view-6 of a", vec![]),
                ("view-6 of b", vec![Some("b1".to_string())])
            ]
        );
    }

    #[test]
    fn a_mailbox_the_kept_mail_holds_keeps_no_record_from_every_accounts_answer() {
        let parts = vec![("a".to_string(), Ok((vec![mail("a1")], None, 0)))];
        assert!(records_answered([source("a", true)], &parts).is_empty());
    }
}

/// How long `persist` leaves the Inbox's rows unsaved while none of them changes.
const ROWS_SAVED_FOR: std::time::Duration = std::time::Duration::from_secs(300);

/// The Inbox's rows as last saved to the shown account's store (`persist`).
pub(super) struct RowsSaved {
    /// The store they were saved to. Weak, so it is not kept open, but no other store can
    /// be where it was while this is kept.
    store: std::sync::Weak<crate::store::Store>,
    print: RowsPrint,
    when: std::time::Instant,
}

/// A print of a mailbox's record and its rows as they are saved (`rows_print`).
pub(super) struct RowsPrint {
    pub(super) hash: u64,
    /// The messages the rows hold, told apart by where they are: kept with the print, so
    /// none can be let go and other messages come where they were, nor be changed in place
    /// (`listing::Shared` copies what is shared before it changes it, and never changes its
    /// HTML in place).
    _messages: Vec<listing::Shared<Vec<listing::Earlier>>>,
    _bodies: Vec<listing::Shared<Vec<nimbra_core::rich::Block>>>,
    _html: Vec<listing::Shared<str>>,
}

/// A print of a mailbox's record and its rows as `persist` saves them (`listing::kept`):
/// every field a row is saved with, and which messages it holds (where they are, shared by
/// its copies and kept by `listing::merge` while they are the same). Two prints alike:
/// nothing to save again.
pub(super) fn rows_print(record: &str, rows: &[listing::Row]) -> RowsPrint {
    use std::hash::{Hash, Hasher};
    let mut hasher = std::collections::hash_map::DefaultHasher::new();
    let mut print_messages = Vec::new();
    let mut print_bodies = Vec::new();
    let mut print_html = Vec::new();
    record.hash(&mut hasher);
    for row in rows {
        // Every field by name, none left to `..`: a field `Row` gains does not build here until
        // it is hashed below, or said to need no hashing.
        let listing::Row {
            id,
            message,
            latest_message_id,
            sender,
            sender_address,
            brand_domain,
            authenticity,
            has_attachments,
            has_invite,
            subject,
            snippet,
            thread,
            unread,
            starred,
            participants,
            cast,
            earlier,
            body,
            loaded,
            reply,
            reply_all,
            html,
            timestamp_ms,
            header,
            labels,
            account,
            listed_in,
            aside,
            // Never saved (`#[serde(skip)]`).
            showing_aside: _,
            message_labels,
            message_count,
            latest_sender,
            latest_snippet,
            decrypted_preview,
        } = row;
        (id, message, latest_message_id, subject).hash(&mut hasher);
        (snippet, sender, sender_address, brand_domain).hash(&mut hasher);
        (authenticity, timestamp_ms, unread, starred).hash(&mut hasher);
        (labels, message_labels, thread, message_count).hash(&mut hasher);
        (has_attachments, has_invite, participants).hash(&mut hasher);
        (account, listed_in, loaded, reply_all).hash(&mut hasher);
        (latest_sender, latest_snippet, decrypted_preview).hash(&mut hasher);
        // Those with no `Hash`, as they are saved.
        hash_saved(&mut hasher, cast);
        hash_saved(&mut hasher, header);
        hash_saved(&mut hasher, reply);
        // The messages by where they are; an empty list (a row without its messages
        // holds empty ones, made anew each time) is the same as any other.
        for messages in [earlier, aside] {
            (!messages.is_empty())
                .then_some(messages.as_ptr())
                .hash(&mut hasher);
            if !messages.is_empty() {
                print_messages.push(messages.clone());
            }
        }
        (!body.is_empty())
            .then_some(body.as_ptr())
            .hash(&mut hasher);
        if !body.is_empty() {
            print_bodies.push(body.clone());
        }
        // The HTML by where it is too: shared text, never changed in place.
        html.as_ref().map(listing::Shared::as_ptr).hash(&mut hasher);
        print_html.extend(html.clone());
    }
    RowsPrint {
        hash: hasher.finish(),
        _messages: print_messages,
        _bodies: print_bodies,
        _html: print_html,
    }
}

/// Hashes `value` as it is saved: its JSON, written into `hasher`.
fn hash_saved<H: std::hash::Hasher>(hasher: &mut H, value: &impl serde::Serialize) {
    struct Hashing<'a, H>(&'a mut H);
    impl<H: std::hash::Hasher> std::io::Write for Hashing<'_, H> {
        fn write(&mut self, bytes: &[u8]) -> std::io::Result<usize> {
            self.0.write(bytes);
            Ok(bytes.len())
        }
        fn flush(&mut self) -> std::io::Result<()> {
            Ok(())
        }
    }
    // A value that cannot be written as JSON is not saved either.
    let _ = serde_json::to_writer(Hashing(&mut *hasher), value);
    // Where it ends, so the next value's bytes are not taken for this one's.
    hasher.write_u8(0xff);
}
