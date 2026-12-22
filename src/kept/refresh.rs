//! Blocking work for the open mailbox. The caller applies the result only if
//! the account and the check are still current.

use crate::mail::{Client, Label, View};
use crate::tally::Counts;
use anyhow::Result;
use nimbra_core::listing;
use nimbra_core::mailstore::{self, MailStore, Page};
use std::collections::HashSet;

/// What a check of the open mailbox, kept in the account's store, asks for: taken on the
/// main thread, loaded off it (`load`).
pub(super) struct Refresh {
    /// The mailbox shown, and its label's id for a label.
    pub view: View,
    pub label: Option<String>,
    /// It lists messages one by one (`Nimbra::messages_in`), not conversations.
    pub messages: bool,
    /// Asked by a reload: the mailbox's first page is listed afresh from the server
    /// (`mailstore::relist_kept`), putting right what the change feed missed.
    pub relist: bool,
    /// How many rows to list: as many as are shown, a page at least, no further than the
    /// store reads at once (`kept::check_depth`).
    pub depth: usize,
    /// The rows shown below `depth`, which a check keeps as they are (`with_rows_below`),
    /// and how far down the list goes with them. When the change feed changes or takes
    /// out one of them, the check lists down to it this time, or the row would stay as it
    /// was (taken out, or moved out of the mailbox, elsewhere).
    pub below: HashSet<String>,
    pub listed: usize,
    /// The mailbox's first listing this session: the account's address comes with it.
    pub first: bool,
    /// A JMAP account: an empty store starts from one batched request
    /// (`mailstore::initial_page`), and the feed is always asked for counts.
    pub jmap: bool,
    /// The account's address as settings know it, so a first listing need not ask.
    pub known_email: Option<String>,
    /// No labels are known (`Nimbra::needs_listing_labels`): asked for with the list.
    pub need_labels: bool,
    /// The ids counted for the sidebar, from the labels known.
    pub known_ids: Vec<String>,
    /// The sidebar's counts are due.
    pub count: bool,
}

/// What `Refresh::load` brought, for the main thread to apply.
pub(super) struct Refreshed {
    /// The account's address, on a first listing.
    pub email: Option<String>,
    /// The account's labels, when they were asked for and came.
    pub labels: Option<Vec<Label>>,
    /// The sidebar's counts: empty when none were due or nothing changed.
    pub counts: Counts,
    /// The labels to count once the page is shown (`Nimbra::count_shown`): this connection
    /// has not counted them yet, or not for `listing::COUNT_EVERY`. Counting every folder
    /// can take a while on IMAP, and the page does not wait for it.
    pub count_after: Option<Vec<String>>,
    /// The mailbox's first rows.
    pub page: Page,
    /// How many threads the change feed changed or took away (a count for the log).
    pub changed: usize,
}

impl Refresh {
    /// Brings the store up to date and lists the mailbox's first rows from it. An empty
    /// JMAP store's first listing, which someone is waiting on, is one request ahead of the
    /// account's others: the address, labels, counts and feed point with the first page.
    /// Otherwise the change feed is read, then the page; a label list that fails to come
    /// is left for next time. Blocking (network).
    pub fn load(self, client: &Client, db: &MailStore) -> Result<Refreshed> {
        let label = self.label.as_deref();
        // A first JMAP page lists conversations: not when messages are listed.
        if self.jmap
            && !self.messages
            && self.first
            && self.need_labels
            && let Some((snapshot, page)) = nimbra_core::quota::interactive(|| {
                mailstore::initial_page(client, db, self.view, label, self.depth)
            })?
        {
            return Ok(Refreshed {
                email: Some(snapshot.email),
                labels: Some(snapshot.labels),
                counts: snapshot.counts,
                count_after: None,
                page,
                changed: 0,
            });
        }

        let email = match (self.first, self.known_email) {
            (false, _) => None,
            (true, Some(email)) => Some(email),
            (true, None) => Some(client.profile()?.0),
        };
        let labels = self
            .need_labels
            .then(|| client.labels())
            .and_then(Result::ok);
        let ids = match &labels {
            Some(labels) => listing::count_ids(labels.iter().map(|l| l.id.as_str())),
            None => self.known_ids,
        };
        // Counted when the feed brings a change. Due ones (never counted on this connection,
        // or not for a while) are counted once the page is shown; a JMAP snapshot predates
        // the page, and its counts are one request, so JMAP counts with the change feed.
        let after = !self.jmap && listing::counts_due(client, &ids);
        let wanted: &[String] = if after { &[] } else { &ids };
        // Looked at by this sync and each check after it, while it is open.
        client.watch_open(Some((self.view, label)));
        if self.relist {
            mailstore::relist_kept(client, db, self.view, label, self.messages)?;
        }
        // A mailbox never listed has nothing to show until its first page comes (Sent and
        // Drafts are never taken from what the fill kept). Its page goes first, and the
        // change feed waits for the next check: on a big IMAP account reading the feed can
        // take the whole check, which then starts over each time and never gets to the
        // page. Nothing is missed meanwhile: a first page takes the feed's point first.
        let first =
            !self.relist && never_listed(&db.page_of(self.view, label, None, 1, self.messages)?);
        let mut depth = self.depth;
        let (synced_counts, changed) = if first {
            (None, 0)
        } else {
            let synced = mailstore::sync(client, db, wanted)?;
            let mut touched = synced.changed.iter().chain(&synced.gone);
            if touched.any(|id| self.below.contains(id)) {
                depth = depth.max(self.listed);
            }
            (synced.counts, synced.changed.len() + synced.gone.len())
        };
        let page = super::rows_down_to(client, db, self.view, label, depth, self.messages)?;
        let counts = match synced_counts {
            Some(counts) => counts,
            None if !after && self.count && (self.need_labels || page.fetched) => {
                client.counts(&ids)
            }
            None => Counts::new(),
        };
        Ok(Refreshed {
            email,
            labels,
            counts,
            count_after: after.then_some(ids),
            page,
            changed,
        })
    }
}

/// The store has never listed the mailbox: no rows, and neither a place to go on from nor
/// the end, as one listed (even empty) always has.
fn never_listed(stored: &mailstore::StoredPage) -> bool {
    stored.rows.is_empty() && stored.cursor.is_none() && !stored.end
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::mail;
    use nimbra_core::testing::Fake;
    use std::sync::Arc;

    fn refresh(first: bool, need_labels: bool, count: bool) -> Refresh {
        Refresh {
            view: View::Inbox,
            relist: false,
            label: None,
            messages: false,
            depth: listing::PAGE,
            below: HashSet::new(),
            listed: 0,
            first,
            jmap: true,
            known_email: Some("known@example.com".into()),
            need_labels,
            known_ids: listing::count_ids([]),
            count,
        }
    }

    fn fake() -> Arc<Fake> {
        let fake = Fake::new("me@example.com");
        *fake.labels.lock().unwrap() = vec![mail::Label::new("Label_1", "Work")];
        fake.add(Fake::thread("a", &["INBOX", "UNREAD"], 2));
        fake.add(Fake::thread("b", &["INBOX"], 1));
        fake
    }

    #[test]
    fn an_empty_store_without_a_batched_start_lists_as_before() {
        // The fake has no batched start (`listing_snapshot`): the usual requests, in turn.
        let fake = fake();
        let client: Arc<mail::Client> = fake.clone();
        let db = MailStore::temp();
        let done = refresh(true, true, true).load(&*client, &db).unwrap();
        // The address settings know, without asking the server for it.
        assert_eq!(done.email.as_deref(), Some("known@example.com"));
        let labels = done.labels.expect("labels asked for");
        assert_eq!(labels.len(), 1);
        let ids: Vec<_> = done.page.rows.iter().filter_map(|r| r.id.clone()).collect();
        assert_eq!(ids, ["a", "b"]);
        // Counted for the labels just listed, as well as the system's.
        assert_eq!(done.counts.get("INBOX"), Some(&(1, 2)));
        assert!(done.counts.contains_key("Label_1"));
        assert_eq!(done.changed, 0);
    }

    #[test]
    fn labels_never_counted_on_this_connection_are_counted_after_the_page() {
        let fake = fake();
        let client: Arc<mail::Client> = fake.clone();
        let db = MailStore::temp();
        let mut asked = refresh(false, false, false);
        asked.jmap = false;
        asked.known_ids = listing::count_ids(["Label_1"]);
        let done = asked.load(&*client, &db).unwrap();
        // Not before the page: once it is shown, every label.
        assert!(done.counts.is_empty());
        assert_eq!(
            fake.counts_asked.load(std::sync::atomic::Ordering::SeqCst),
            0
        );
        let after = done.count_after.expect("due: never counted");
        assert!(after.contains(&"Label_1".to_string()));
        // Counted: the next check asks for nothing more.
        mail::Provider::counts(&*client, &after);
        let mut again = refresh(false, false, false);
        again.jmap = false;
        again.known_ids = after;
        assert!(again.load(&*client, &db).unwrap().count_after.is_none());
    }

    #[test]
    fn a_later_check_asks_only_for_what_is_due() {
        let fake = fake();
        let client: Arc<mail::Client> = fake.clone();
        let db = MailStore::temp();
        let done = refresh(false, false, false).load(&*client, &db).unwrap();
        assert_eq!(done.email, None);
        assert!(done.labels.is_none());
        assert!(done.counts.is_empty());
        assert_eq!(done.page.rows.len(), 2);
    }

    /// Drafts on a big IMAP account: the feed could take the whole check, so a mailbox
    /// never listed shows its page first and reads the feed the next time; one listed,
    /// even with nothing in it, reads the feed first as before.
    #[test]
    fn a_mailbox_never_listed_shows_its_page_before_the_feed_is_read() {
        let fake = fake();
        fake.add(Fake::thread("d", &["DRAFT"], 1));
        let client: Arc<mail::Client> = fake.clone();
        let db = MailStore::temp();
        refresh(false, false, false).load(&*client, &db).unwrap();
        let waiting = || fake.changes.lock().unwrap().threads.clone();
        *fake.changes.lock().unwrap() = mail::Changes {
            threads: vec!["a".into()],
            ..Default::default()
        };
        let mut drafts = refresh(false, false, false);
        drafts.view = View::Drafts;
        let done = drafts.load(&*client, &db).unwrap();
        let ids: Vec<_> = done.page.rows.iter().filter_map(|r| r.id.clone()).collect();
        assert_eq!(ids, ["d"]);
        // The feed not read yet: its change is still there for the next check.
        assert_eq!(waiting(), ["a"]);
        let mut drafts = refresh(false, false, false);
        drafts.view = View::Drafts;
        drafts.load(&*client, &db).unwrap();
        assert!(waiting().is_empty());
        // Sent, listed once with nothing in it, reads the feed first from then on.
        let mut sent = refresh(false, false, false);
        sent.view = View::Sent;
        assert!(sent.load(&*client, &db).unwrap().page.rows.is_empty());
        *fake.changes.lock().unwrap() = mail::Changes {
            threads: vec!["b".into()],
            ..Default::default()
        };
        let mut sent = refresh(false, false, false);
        sent.view = View::Sent;
        sent.load(&*client, &db).unwrap();
        assert!(waiting().is_empty());
    }

    #[test]
    fn a_first_listing_with_no_address_known_asks_for_it() {
        let fake = fake();
        let client: Arc<mail::Client> = fake.clone();
        let db = MailStore::temp();
        let mut asked = refresh(true, false, false);
        asked.known_email = None;
        let done = asked.load(&*client, &db).unwrap();
        assert_eq!(done.email.as_deref(), Some("me@example.com"));
    }
}
