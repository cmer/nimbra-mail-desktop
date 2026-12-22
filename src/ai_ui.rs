//! Writing help in the reader: a summary of the open conversation, or its newest message in
//! the app's language, on a card under the subject where the Brief sits (`reading.rs`), in
//! the main window or in a message window of its own (`message_window.rs`), whichever asked.
//! The request runs on the AI's own thread (`crate::ai`); its text comes back here as it
//! streams. A card is the thread's while its newest message stays the same: another
//! thread, or a new message, and it no longer shows. Each message can keep a card of its
//! own beside the conversation's, so two messages can be read translated side by side,
//! until each is closed.

use std::sync::atomic::{AtomicU64, Ordering};

use super::*;
use crate::ai::{
    self, StopOnDrop, Update,
    actions::Action,
    context::Thread,
    model::AiError,
    prompt::{self, Job},
    settings::{self as ai_settings, Provider},
};

/// Each request's number, so updates from one that was replaced are dropped.
static RUNS: AtomicU64 = AtomicU64::new(0);
/// Each card's number, for its buttons: several cards can show at once.
static CARDS: AtomicU64 = AtomicU64::new(0);

#[derive(Clone, Debug, PartialEq)]
pub(super) enum CardKind {
    Summary,
    /// Into this language, named as the model reads it.
    Translation(String),
}

pub(super) enum CardState {
    /// The provider sends mail off this computer and the user hasn't said yes to it yet.
    Asking,
    /// Holding the stop, so closing the card stops the provider.
    Running(#[allow(dead_code)] StopOnDrop),
    Done,
    Failed(AiError),
}

pub(super) struct AiCard {
    /// Which card it is (`CARDS`), so its buttons act on it alone.
    id: u64,
    /// The message window it shows in, or none for the main window's reader.
    host: Option<gpui::AnyWindowHandle>,
    thread: ThreadKey,
    /// The newest message's time: a new message makes the card stale.
    newest: i64,
    kind: CardKind,
    /// The one message it is about (its place in the reader), or `None` for the thread.
    message: Option<usize>,
    text: String,
    state: CardState,
    /// Done, but stopped at the limit (Settings › AI) before the answer was finished.
    cut: bool,
    /// What it is asked about: the thread as it was when the card opened, so Again asks the
    /// same whatever the main window shows since.
    job: Job,
    /// Where it runs: "On this computer · qwen3.5:9b".
    source: String,
    run: u64,
}

/// The message window `window` is, or none for the main window (or any other).
fn host_of(window: Option<gpui::AnyWindowHandle>) -> Option<gpui::AnyWindowHandle> {
    window.filter(|w| w.downcast::<message_window::MessageWindow>().is_some())
}

impl Nimbra {
    /// ⌘J: a summary of the open conversation, or closes the one shown, in the window
    /// `from` (the main window's reader or a message window).
    pub(super) fn ai_summarize(
        &mut self,
        from: Option<gpui::AnyWindowHandle>,
        cx: &mut Context<Self>,
    ) {
        self.toggle_ai_card(CardKind::Summary, host_of(from), cx);
    }

    /// The newest message in the language last translated into, or the app's.
    pub(super) fn ai_translate_message(
        &mut self,
        from: Option<gpui::AnyWindowHandle>,
        cx: &mut Context<Self>,
    ) {
        // The newest message (at the top of it): a whole conversation is its ⋯'s.
        self.ai_message = Some(0);
        let last = ai_settings::load().last_language;
        let language = if last.trim().is_empty() {
            crate::i18n::language().label().to_string()
        } else {
            last
        };
        self.toggle_ai_card(CardKind::Translation(language), host_of(from), cx);
    }

    /// The newest message in `language`, picked from the list or typed, in the window the
    /// list was opened in.
    pub(super) fn ai_translate_message_to(&mut self, language: String, cx: &mut Context<Self>) {
        let language = language.trim().to_string();
        if language.is_empty() {
            return;
        }
        let last = language.clone();
        ai_settings::change(|s| s.last_language = last);
        self.open_ai_card(
            CardKind::Translation(language),
            host_of(self.ai_menu_window),
            cx,
        );
    }

    /// The list of languages to translate the newest message into, at the reader's top
    /// right (the palette's Translate message to…).
    pub(super) fn ai_translate_menu(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        self.ai_message = Some(0);
        self.ai_translate_menu_under(None, window, cx)
    }

    /// The same list, dropping from under the button of `under` (a message's ⋯) when it
    /// was drawn in this window, else at the top right.
    pub(super) fn ai_translate_menu_under(
        &mut self,
        under: Option<Menu>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        if !self.mails.get(self.selected).is_some_and(|m| m.loaded) {
            return;
        }
        let width = from_screen(crate::csd::content_size(window).width);
        let anchored = under.and_then(|menu| {
            self.menu_anchors
                .borrow()
                .get(&(window.window_handle().window_id(), menu))
                .copied()
        });
        self.menu_at = match anchored {
            Some((_, bottom, right)) => ((right - menus::MENU_WIDTH).max(8.), bottom + 4.),
            None => ((width - menus::MENU_WIDTH - 24.).max(8.), 56.),
        };
        self.toggle_menu(
            Menu::Ai(ai_compose::AiPage::Translate(
                ai_compose::TranslateFor::Message,
            )),
            window,
            cx,
        );
    }

    /// A card the main window's reader left (another thread, or a newer message), or one
    /// whose message window closed, goes: dropping it stops its request.
    pub(super) fn ai_card_follow(&mut self, cx: &App) {
        if self.ai_cards.is_empty() {
            return;
        }
        let open = self
            .mails
            .get(self.selected)
            .map(|m| (self.thread_key(m), newest(m)));
        let windows = cx.windows();
        self.ai_cards.retain(|card| match card.host {
            Some(host) => windows.contains(&host),
            None => open
                .as_ref()
                .is_some_and(|(thread, at)| card.thread == *thread && card.newest == *at),
        });
    }

    fn toggle_ai_card(
        &mut self,
        kind: CardKind,
        host: Option<gpui::AnyWindowHandle>,
        cx: &mut Context<Self>,
    ) {
        let Some(mail) = self.mails.get(self.selected) else {
            return;
        };
        if !mail.loaded {
            return;
        }
        let message = self.ai_message;
        // The same card again closes it (unless it failed: then it is asked again).
        let same = self.ai_card_at(mail, host, message).filter(|&i| {
            let card = &self.ai_cards[i];
            card.kind == kind && !matches!(card.state, CardState::Failed(_))
        });
        if let Some(i) = same {
            self.ai_cards.remove(i);
            self.ai_message = None;
            cx.notify();
            return;
        }
        self.open_ai_card(kind, host, cx);
    }

    /// A new card of `kind` for the open conversation (a message window's is made the open
    /// one first), shown in `host`, run at once when it can be.
    fn open_ai_card(
        &mut self,
        kind: CardKind,
        host: Option<gpui::AnyWindowHandle>,
        cx: &mut Context<Self>,
    ) {
        let Some(mail) = self.mails.get(self.selected) else {
            return;
        };
        if !mail.loaded {
            return;
        }
        let thread = self.thread_key(mail);
        let newest = newest(mail);
        let settings = ai_settings::load();
        // Off means no writing help anywhere: no card, not even one saying it's off.
        if !settings.ready() {
            return;
        }
        let state = if settings.needs_notice() {
            CardState::Asking
        } else {
            CardState::Done
        };
        let asking = !matches!(state, CardState::Done);
        let account = self.account_of(mail).to_string();
        let me = self
            .settings
            .accounts
            .iter()
            .find(|a| a.id == account)
            .map(|a| a.name.clone())
            .unwrap_or_default();
        // One message's own ⋯ asks about that message alone.
        let message = self.ai_message.take();
        let key = message.and_then(|at| match at {
            0 => Some(mail.header.key.clone()),
            k => mail.earlier.get(k - 1).map(|e| e.header.key.clone()),
        });
        let job = Job {
            thread: Some(match (&key, &kind) {
                (Some(key), _) => Thread::of_message(mail, key),
                // The conversation's translation: all of it, not only the newest message.
                (None, CardKind::Translation(_)) => Thread::whole(mail, settings.budget()),
                (None, CardKind::Summary) => Thread::from_row(mail),
            }),
            me,
            ..Default::default()
        };
        let message = key.is_some().then_some(message).flatten();
        // One card a place: the message's (or the conversation's) earlier one makes way, and
        // stops; the other messages' stay.
        if let Some(i) = self.ai_card_at(mail, host, message) {
            self.ai_cards.remove(i);
        }
        let id = CARDS.fetch_add(1, Ordering::Relaxed) + 1;
        self.ai_cards.push(AiCard {
            id,
            host,
            thread,
            newest,
            kind,
            message,
            text: String::new(),
            state,
            cut: false,
            job,
            source: source(&settings),
            run: 0,
        });
        if !asking {
            self.run_ai_card(id, cx);
        }
        cx.notify();
    }

    /// The card `id`, if it still shows.
    fn ai_card_mut(&mut self, id: u64) -> Option<&mut AiCard> {
        self.ai_cards.iter_mut().find(|c| c.id == id)
    }

    /// Sends the request of card `id`.
    fn run_ai_card(&mut self, id: u64, cx: &mut Context<Self>) {
        let Some(card) = self.ai_cards.iter().find(|c| c.id == id) else {
            return;
        };
        let settings = ai_settings::load();
        if let CardKind::Translation(language) = &card.kind {
            let language = language.clone();
            ai_settings::change(|s| s.last_language = language);
        }
        let job = Job {
            budget: settings.budget(),
            ..card.job.clone()
        };
        let action = match &card.kind {
            CardKind::Summary => Action::Summarize,
            CardKind::Translation(language) => Action::TranslateMessage {
                language: language.clone(),
            },
        };
        let source = source(&settings);
        let mut running = ai::start(action, job, settings);
        let run = RUNS.fetch_add(1, Ordering::Relaxed) + 1;
        if let Some(card) = self.ai_card_mut(id) {
            card.text.clear();
            card.cut = false;
            card.source = source;
            card.run = run;
            card.state = CardState::Running(StopOnDrop(running.cancel.clone()));
        }
        cx.notify();
        cx.spawn(async move |this, cx| {
            use futures::StreamExt as _;
            while let Some(update) = running.updates.next().await {
                let ended = !matches!(update, Update::Text(_) | Update::Voice(_));
                let live = this
                    .update(cx, |this, cx| {
                        let Some(card) = this.ai_cards.iter_mut().find(|c| c.run == run) else {
                            return false;
                        };
                        match update {
                            Update::Voice(_) => {}
                            Update::Text(text) => card.text.push_str(&text),
                            Update::Done | Update::Cut => {
                                card.text = prompt::tidy(&card.text);
                                card.cut = matches!(update, Update::Cut);
                                card.state = CardState::Done;
                            }
                            Update::Failed(AiError::Cancelled) => {}
                            Update::Failed(e) => card.state = CardState::Failed(e),
                        }
                        cx.notify();
                        true
                    })
                    .unwrap_or(false);
                if ended || !live {
                    break;
                }
            }
        })
        .detach();
    }

    /// The notice's Continue: the provider is remembered as agreed to, then the card runs.
    fn ai_card_continue(&mut self, id: u64, cx: &mut Context<Self>) {
        let provider = ai_settings::load().provider;
        ai_settings::change(|s| {
            if !s.acknowledged.contains(&provider) {
                s.acknowledged.push(provider);
            }
        });
        self.run_ai_card(id, cx);
    }

    /// Closes card `id`, stopping its request. Whether there was one.
    fn close_ai_card(&mut self, id: u64, cx: &mut Context<Self>) -> bool {
        let before = self.ai_cards.len();
        self.ai_cards.retain(|c| c.id != id);
        let closed = self.ai_cards.len() != before;
        if closed {
            cx.notify();
        }
        closed
    }

    /// Esc in the main window: closes the newest card its reader shows, not a message
    /// window's.
    pub(super) fn close_reader_ai_card(&mut self, cx: &mut Context<Self>) -> bool {
        let newest = self
            .ai_cards
            .iter()
            .rev()
            .find(|c| c.host.is_none())
            .map(|c| c.id);
        newest.is_some_and(|id| self.close_ai_card(id, cx))
    }

    fn open_ai_settings(&mut self, cx: &mut Context<Self>) {
        self.ai_cards.clear();
        self.open_settings_on(Some(settings_window::Tab::Ai), None, cx);
    }

    /// Where in `ai_cards` the card for `m` in `host` (the main window's reader for none)
    /// about its message at `message` (`None`: the whole conversation) is: the window, the
    /// thread, its newest message and the place are the card's.
    fn ai_card_at(
        &self,
        m: &Mail,
        host: Option<gpui::AnyWindowHandle>,
        message: Option<usize>,
    ) -> Option<usize> {
        let thread = self.thread_key(m);
        let at = newest(m);
        self.ai_cards.iter().position(|c| {
            c.host == host && c.thread == thread && c.newest == at && c.message == message
        })
    }

    /// Whether a card about the whole conversation shows for `m` in `host` (where the
    /// Brief would be).
    pub(super) fn ai_thread_card_shows(
        &self,
        m: &Mail,
        host: Option<gpui::AnyWindowHandle>,
    ) -> bool {
        self.ai_card_at(m, host, None).is_some()
    }

    /// The card for `m` in `host`, when there is one for the whole conversation there (one
    /// for a message shows in that message: `ai_message_card`).
    pub(super) fn ai_card_view(
        &self,
        t: &Theme,
        m: &Mail,
        host: Option<gpui::AnyWindowHandle>,
        selectable: &selection::Selectable,
        cx: &mut Context<Self>,
    ) -> Option<AnyElement> {
        let card = &self.ai_cards[self.ai_card_at(m, host, None)?];
        self.ai_card_element(card, t, selectable, cx)
    }

    /// The card asked for from the ⋯ of `m`'s message at `at` (its place in the reader),
    /// at the top of that message, in the reader of `selectable`.
    pub(super) fn ai_message_card(
        &self,
        t: &Theme,
        m: &Mail,
        at: usize,
        selectable: &selection::Selectable,
        cx: &mut Context<Self>,
    ) -> Option<AnyElement> {
        let card = self.ai_card_in(m, &selectable.place, Some(at))?;
        self.ai_card_element(card, t, selectable, cx)
    }

    /// The card about `m`'s message at `message` (`None`: the whole conversation) in the
    /// reader at `place`.
    fn ai_card_in(
        &self,
        m: &Mail,
        place: &selection::Place,
        message: Option<usize>,
    ) -> Option<&AiCard> {
        let (thread, newest) = (self.thread_key(m), newest(m));
        let in_window = matches!(place, selection::Place::Window(_));
        self.ai_cards.iter().find(|card| {
            card.message == message
                && card.host.is_some() == in_window
                && card.thread == thread
                && card.newest == newest
        })
    }

    /// The paragraphs of the answer on the card about `m`'s message at `message` (`None`:
    /// the whole conversation) at `place`, as it shows them, for copying what is picked.
    pub(super) fn ai_card_paragraphs(
        &self,
        m: &Mail,
        place: &selection::Place,
        message: Option<usize>,
    ) -> Vec<String> {
        self.ai_card_in(m, place, message)
            .filter(|card| matches!(card.state, CardState::Running(_) | CardState::Done))
            .map_or_else(Vec::new, |card| paragraph_texts(&card.text))
    }

    fn ai_card_element(
        &self,
        card: &AiCard,
        t: &Theme,
        selectable: &selection::Selectable,
        cx: &mut Context<Self>,
    ) -> Option<AnyElement> {
        // Its paragraphs are picked as the reader's text is, at their place there.
        let first = selection::card_block(card.message.map(|at| at * selection::BLOCK_IDS));
        let paragraphs =
            |cx: &Context<Self>| self.ai_paragraphs(&card.text, first, selectable, t, cx);
        let id = card.id;
        let title = match &card.kind {
            CardKind::Summary => t!("ai-card-summary"),
            CardKind::Translation(language) => {
                t!("ai-card-translation", language = language.clone())
            }
        };
        let done = matches!(card.state, CardState::Done);
        let tool = |name_id: &'static str, name: &str, label: SharedString| {
            icon_button(t, name)
                .id((name_id, id))
                .role(gpui::Role::Button)
                .size(dp(26.))
                .press(t)
                .labelled_tip(t.dark, label, "")
        };
        let mut head = div()
            .flex()
            .items_center()
            .gap(dp(8.))
            .child(icon(
                if matches!(card.kind, CardKind::Summary) {
                    "sparkles"
                } else {
                    "languages"
                },
                16.,
                t.mint,
            ))
            .child(div().font_weight(FontWeight::SEMIBOLD).child(title.clone()))
            .child(
                meta(SharedString::from(card.source.clone()), t.text3)
                    .flex_1()
                    .min_w(dp(0.))
                    .truncate(),
            );
        if done && !card.text.is_empty() {
            let (text, key) = (card.text.clone(), format!("ai-card/{id}"));
            // A check for a moment once copied.
            let copied = self.copied.as_ref().is_some_and(|(k, _)| *k == key);
            let copy = if copied {
                tool("ai-card-copy", "done", t!("reading-copied"))
            } else {
                tool("ai-card-copy", "copy", t!("ai-card-copy"))
            };
            head =
                head.child(copy.on_click(cx.listener(move |this, _, _, cx| {
                    this.copy_text(key.clone(), text.clone(), cx)
                })));
        }
        if done || matches!(card.state, CardState::Failed(_)) {
            head = head.child(
                tool("ai-card-again", "reload", t!("ai-card-again"))
                    .on_click(cx.listener(move |this, _, _, cx| this.run_ai_card(id, cx))),
            );
        }
        head = head.child(
            tool("ai-card-close", "x", t!("ai-card-close")).on_click(cx.listener(
                move |this, _, _, cx| {
                    this.close_ai_card(id, cx);
                },
            )),
        );

        let body_text = |text: SharedString, color: Hsla| {
            div()
                .text_size(dp(15.))
                .line_height(dp(26.))
                .text_color(color)
                .child(text)
        };
        let body = match &card.state {
            CardState::Asking => {
                let settings = ai_settings::load();
                consent(
                    t,
                    "ai-card",
                    t!(
                        "ai-card-notice",
                        provider = settings_window::settings_ai::where_to(&settings)
                    ),
                    vec![
                        button(t, ButtonKind::Primary, &t!("ai-card-continue"), None)
                            .id(("ai-card-continue", id))
                            .a11y_button(t!("ai-card-continue"))
                            .on_click(
                                cx.listener(move |this, _, _, cx| this.ai_card_continue(id, cx)),
                            ),
                        button(t, ButtonKind::Ghost, &t!("ai-card-cancel"), None)
                            .id(("ai-card-cancel", id))
                            .a11y_button(t!("ai-card-cancel"))
                            .on_click(cx.listener(move |this, _, _, cx| {
                                this.close_ai_card(id, cx);
                            })),
                    ],
                )
            }
            CardState::Running(_) if card.text.trim().is_empty() => crate::ui::ai_working(
                t,
                body_text(t!("ai-card-thinking"), t.text3)
                    .id(("ai-card-thinking", id))
                    .role(gpui::Role::Status)
                    .aria_live(gpui::Live::Polite)
                    .aria_label(t!("ai-card-thinking")),
            ),
            // What came, and under it why it ends there, with the way to raise the limit.
            CardState::Done if card.cut => div()
                .flex()
                .flex_col()
                .gap(dp(12.))
                .child(paragraphs(cx))
                .child(settings_window::settings_ai::limit_callout(
                    t,
                    Some(
                        button(t, ButtonKind::Secondary, &t!("ai-limit-change"), None)
                            .id(("ai-card-change-limit", id))
                            .a11y_button(t!("ai-limit-change"))
                            .press_soft()
                            .on_click(cx.listener(|this, _, _, cx| this.open_ai_settings(cx)))
                            .into_any_element(),
                    ),
                )),
            CardState::Running(_) | CardState::Done => paragraphs(cx),
            CardState::Failed(e) => {
                let set_up = matches!(
                    e,
                    AiError::NotSetUp
                        | AiError::CliMissing
                        | AiError::CliSignedOut
                        | AiError::Unauthorized
                        | AiError::NoSuchModel
                        | AiError::BadEndpoint
                );
                // What went wrong in the error's own box, with the way to fix it under it.
                let settings = set_up.then(|| {
                    button(t, ButtonKind::Secondary, &t!("ai-card-open-settings"), None)
                        .id(("ai-card-open-settings", id))
                        .a11y_button(t!("ai-card-open-settings"))
                        .press_soft()
                        .on_click(cx.listener(|this, _, _, cx| this.open_ai_settings(cx)))
                        .into_any_element()
                });
                let error = settings_window::settings_ai::error_text(*e);
                div().child(
                    div()
                        .id(("ai-card-error", id))
                        .role(gpui::Role::Alert)
                        .aria_live(gpui::Live::Assertive)
                        .aria_label(error.clone())
                        .child(crate::ui::error_callout(t, &error, settings)),
                )
            }
        };
        Some(
            reading::brief_frame(
                t,
                div().flex().flex_col().gap(dp(12.)).child(head).child(body),
            )
            // A region of the reader, named by what it is, with where the answer came from.
            .id(("ai-card", id))
            .role(gpui::Role::Region)
            .aria_label(title)
            .aria_description(card.source.clone())
            .into_any_element(),
        )
    }
}

/// The one-time notice before mail leaves this computer, in the reader's card and the
/// composer's: a lock, where it goes, and `answers` (Continue, Cancel) under the words, on
/// a panel set into the card. The answers sit side by side at their own size, and only
/// where that doesn't fit, one above the other across the whole width. `key` names the
/// card, for the room its answers had when last drawn.
pub(super) fn consent(
    t: &Theme,
    key: &'static str,
    text: SharedString,
    answers: Vec<gpui::Stateful<Div>>,
) -> Div {
    let accent = crate::theme::primary().0;
    let (room, needs) = ANSWERS_ROOM
        .with(|rooms| rooms.borrow().get(key).copied())
        .unwrap_or((f32::INFINITY, 0.));
    let stacked = needs > room + 0.5;
    // Notes a width (the room, or what the answers need side by side) and draws again when
    // it changed.
    let note = |room: bool| {
        gpui::canvas(
            move |bounds, window, _| {
                let width = from_screen(bounds.size.width);
                let changed = ANSWERS_ROOM.with(|rooms| {
                    let mut rooms = rooms.borrow_mut();
                    let entry = rooms.entry(key).or_insert((f32::INFINITY, 0.));
                    let slot = if room { &mut entry.0 } else { &mut entry.1 };
                    let changed = (*slot - width).abs() > 0.5;
                    *slot = width;
                    changed
                });
                if changed {
                    window.refresh();
                }
            },
            |_, _, _, _| {},
        )
        .absolute()
        .inset_0()
    };
    let answers = if stacked {
        div().w_full().flex().flex_col().gap(dp(8.)).children(
            answers
                .into_iter()
                .map(|answer| answer.w_full().justify_center()),
        )
    } else {
        // At their own width, measured for when the room gets smaller.
        div()
            .relative()
            .flex()
            .flex_none()
            .gap(dp(8.))
            .children(answers)
            .child(note(false))
    };
    div()
        .flex()
        .gap(dp(12.))
        .p(dp(14.))
        .rounded(dp(10.))
        .bg(t.surface)
        .border_1()
        .border_color(t.border)
        .child(
            div()
                .flex()
                .flex_none()
                .items_center()
                .justify_center()
                .size(dp(32.))
                .rounded(dp(8.))
                .bg(c(accent, 0.14))
                .child(icon("lock", 16., c(accent, 1.))),
        )
        .child(
            div()
                .flex()
                .flex_col()
                .flex_1()
                .min_w(dp(0.))
                .gap(dp(12.))
                // As tall as the badge on one line, so a short notice sits level with it.
                .child(
                    div()
                        .min_h(dp(32.))
                        .flex()
                        .items_center()
                        .text_size(dp(14.))
                        .line_height(dp(22.))
                        .text_color(t.text2)
                        // Its own box, so the words wrap at the panel's width.
                        .child(
                            div()
                                .id((key, 0usize))
                                .role(gpui::Role::Paragraph)
                                .aria_label(text.clone())
                                .flex_1()
                                .min_w(dp(0.))
                                .child(text),
                        ),
                )
                .child(
                    div()
                        .relative()
                        .flex()
                        .flex_col()
                        // Side by side at their own width, not stretched to the room.
                        .items_start()
                        .child(answers)
                        .child(note(true)),
                ),
        )
}

thread_local! {
    /// Each notice's room for its answers, and the width they take side by side, as last
    /// drawn (`consent`).
    static ANSWERS_ROOM: std::cell::RefCell<HashMap<&'static str, (f32, f32)>> =
        Default::default();
}

/// The answer's paragraphs, each line its own.
fn paragraph_texts(text: &str) -> Vec<String> {
    text.split("\n\n")
        .map(str::trim)
        .filter(|p| !p.is_empty())
        .map(|p| p.lines().map(str::trim_end).collect::<Vec<_>>().join("\n"))
        .collect()
}

impl Nimbra {
    /// The answer as plain text, more room between paragraphs, each paragraph a block of
    /// `selectable` from `first` on. At the reader's text size, as the email under it is.
    fn ai_paragraphs(
        &self,
        text: &str,
        first: usize,
        selectable: &selection::Selectable,
        t: &Theme,
        cx: &Context<Self>,
    ) -> Div {
        let (text_size, line_height) = self.settings.reader_text.metrics();
        let selection = self.selection_in(&selectable.place);
        div()
            .flex()
            .flex_col()
            .gap(dp(8.))
            .text_size(dp(text_size))
            .line_height(dp(line_height))
            .text_color(t.text2)
            .children(paragraph_texts(text).into_iter().enumerate().map(|(n, p)| {
                let id = first + n;
                // Each paragraph's words for a screen reader, in one node.
                let said = crate::a11y::listening().then(|| p.replace('\n', " "));
                let selected = selection.and_then(|s| s.in_block(id, p.len()));
                let styled = StyledText::new(p).with_highlights(selection::with_selection(
                    Vec::new(),
                    selected,
                    t.violet.opacity(0.3),
                ));
                self.select_on_press(id, styled.layout().clone(), selectable, cx)
                    .id(("ai-paragraph", n))
                    .role(gpui::Role::Paragraph)
                    .when_some(said, |d, said| d.aria_label(said))
                    .child(styled)
            }))
    }
}

/// The newest message's time.
fn newest(mail: &Mail) -> i64 {
    mail.messages()
        .last()
        .map(|m| m.header.date_ms)
        .unwrap_or(mail.header.date_ms)
}

/// Where requests go, for the card's meta line.
pub(super) fn source(settings: &ai_settings::Settings) -> String {
    let place = match settings.provider {
        Provider::Local => t!("ai-source-local").to_string(),
        _ => settings_window::settings_ai::provider_name(settings.provider).to_string(),
    };
    let model = settings.model_name().trim();
    if model.is_empty() {
        place
    } else {
        format!("{place} · {model}")
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_card_says_where_the_request_went_and_with_which_model() {
        let mut settings = ai_settings::Settings {
            provider: Provider::Local,
            ..Default::default()
        };
        settings.local_model = " ".into();
        assert_eq!(source(&settings), t!("ai-source-local").to_string());
        settings.local_model = "llama3".into();
        assert_eq!(
            source(&settings),
            format!("{} · llama3", t!("ai-source-local"))
        );
        settings.provider = Provider::Anthropic;
        settings.anthropic_model = "claude-sonnet".into();
        let anthropic = settings_window::settings_ai::provider_name(Provider::Anthropic);
        assert_eq!(source(&settings), format!("{anthropic} · claude-sonnet"));
    }
}

#[cfg(test)]
mod card_tests {
    use super::*;
    use crate::ai::loopback::{Answer, LocalAi, Loopback};
    use crate::app::app_tests::{launched_with, open_the_top};
    use nimbra_core::testing::Fake;

    /// The main window's cards, as the message each is about and its answer, once every
    /// one has its answer (the provider answers on a thread of its own).
    fn cards_done(
        nimbra: &Entity<Nimbra>,
        cx: &mut gpui::VisualTestContext,
    ) -> Vec<(Option<usize>, String)> {
        let deadline = std::time::Instant::now() + std::time::Duration::from_secs(10);
        loop {
            cx.run_until_parked();
            let seen = nimbra.read_with(cx, |nimbra, _| {
                nimbra
                    .ai_cards
                    .iter()
                    .all(|c| matches!(c.state, CardState::Done))
                    .then(|| {
                        nimbra
                            .ai_cards
                            .iter()
                            .map(|c| (c.message, c.text.clone()))
                            .collect::<Vec<_>>()
                    })
            });
            if let Some(cards) = seen {
                return cards;
            }
            assert!(
                std::time::Instant::now() < deadline,
                "the cards never got their answers"
            );
            std::thread::sleep(std::time::Duration::from_millis(10));
        }
    }

    /// Translate from the ⋯ of the open conversation's message at `at` (0: the newest).
    fn translate(nimbra: &Entity<Nimbra>, cx: &mut gpui::VisualTestContext, at: usize) {
        nimbra.update(cx, |nimbra, cx| {
            nimbra.ai_message = Some(at);
            nimbra.ai_translate_message_to("Italiano".into(), cx);
        });
    }

    #[test]
    fn two_messages_of_a_conversation_keep_their_translations_until_each_is_closed() {
        let server = Loopback::start(|_| Answer::Stream(vec!["Ciao".into()]));
        let now = chrono::Utc::now().timestamp_millis();
        let fake = Fake::new("me@example.com");
        fake.add_message("solo", "s", &["INBOX"], now - 30_000);
        fake.add_message("t", "a", &["INBOX"], now - 20_000);
        fake.add_message("t", "b", &["INBOX"], now - 10_000);
        let mut app = gpui::TestAppContext::single();
        let (_one, _ids, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
        let _ai = LocalAi::on(&server);
        open_the_top(cx);

        // The newest message's translation stays as the one before it is translated too.
        translate(&nimbra, cx, 0);
        translate(&nimbra, cx, 1);
        let both = vec![(Some(0), "Ciao".to_string()), (Some(1), "Ciao".to_string())];
        assert_eq!(cards_done(&nimbra, cx), both);
        assert_eq!(server.asked().len(), 2, "each message asked about once");

        // Asked again from the same message, its card makes way for the new one alone.
        translate(&nimbra, cx, 1);
        assert_eq!(cards_done(&nimbra, cx), both);

        // X on one card closes that one; the other message keeps its translation.
        let first = nimbra.read_with(cx, |nimbra, _| nimbra.ai_cards[0].id);
        nimbra.update(cx, |nimbra, cx| nimbra.close_ai_card(first, cx));
        assert_eq!(
            cards_done(&nimbra, cx),
            [(Some(1), "Ciao".to_string())],
            "the other card stays"
        );

        // Esc closes the newest card still there.
        translate(&nimbra, cx, 0);
        cards_done(&nimbra, cx);
        nimbra.update(cx, |nimbra, cx| nimbra.close_reader_ai_card(cx));
        assert_eq!(cards_done(&nimbra, cx), [(Some(1), "Ciao".to_string())]);

        // Another conversation opened: the cards of the one left go.
        nimbra.update(cx, |nimbra, cx| {
            nimbra.selected = 1;
            nimbra.open_selected(cx);
        });
        assert!(cards_done(&nimbra, cx).is_empty());
    }
}
