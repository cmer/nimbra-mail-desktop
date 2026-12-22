//! Settings › Composing: a signature made by writing help. The sparkles in the signature's
//! toolbar turn its body into a chat: the user says what they want ("name, title, phone and a
//! link to riangle.com, two columns"), the model answers with the whole signature as HTML
//! (`Action::Signature`, with email-safe rules), and once it is in, the signature takes its
//! place in the editor with a short reveal. Asking again changes that signature ("smaller",
//! "add my LinkedIn"): each request carries the signature as it is and the asks before it.
//!
//! An answer is cleaned exactly as a pasted signature is (`signature::clean`), so nothing a
//! model writes can run, load or track. Undo puts the signature from before it back.

use super::*;
use crate::ai::{
    self, StopOnDrop, Update,
    actions::Action,
    model::AiError,
    prompt::{self, Job},
    settings as ai_settings,
};
use gpui::Role;

/// The chat, open in place of the signature's body.
pub(super) struct SigAi {
    /// The signature it is for.
    pub(super) id: String,
    /// What the user asks.
    pub(super) prompt: Entity<TextInput>,
    pub(super) state: SigAiState,
    /// Which request is current: the updates of one stopped or replaced are dropped.
    run: u64,
    _typing: gpui::Subscription,
}

pub(super) enum SigAiState {
    /// Waiting for what to ask.
    Asking,
    /// The provider's notice, before its first request.
    Notice,
    /// Asked; the answer is on its way (stopped when dropped).
    Running(#[allow(dead_code)] StopOnDrop),
    /// The answer stopped at the limit (Settings › AI) before the signature was finished:
    /// nothing was changed.
    Cut,
    Failed(AiError),
}

/// What was asked in a signature's chat so far, oldest first, while Settings is open: sent
/// with the next ask so it changes the signature they made.
#[derive(Default)]
pub(super) struct SigAiMemory {
    pub(super) id: String,
    pub(super) asks: Vec<String>,
    /// The signature before writing help's last one, for Undo.
    pub(super) before: Option<String>,
}

/// The most asks kept and sent with the next one.
const ASKS_KEPT: usize = 8;

impl SettingsWindow {
    /// Whether writing help is on, so the signature offers it.
    pub(super) fn sig_ai_available() -> bool {
        ai_settings::load().ready()
    }

    /// Whether the chat is open for signature `id`.
    pub(super) fn sig_ai_open_for(&self, id: &str) -> bool {
        self.sig_ai.as_ref().is_some_and(|chat| chat.id == id)
    }

    /// The asks so far for signature `id`.
    fn sig_ai_asks(&self, id: &str) -> &[String] {
        self.sig_ai_memory
            .as_ref()
            .filter(|memory| memory.id == id)
            .map_or(&[], |memory| memory.asks.as_slice())
    }

    /// The signature `id`'s Undo, if writing help made it and it was not edited since.
    pub(super) fn sig_ai_can_undo(&self, id: &str) -> bool {
        self.sig_ai_memory
            .as_ref()
            .is_some_and(|memory| memory.id == id && memory.before.is_some())
    }

    /// The sparkles: opens the chat for the signature being edited, or closes it.
    pub(super) fn toggle_sig_ai(&mut self, cx: &mut Context<Self>) {
        let Some(signature) = self.sig_editing(cx) else {
            return;
        };
        if self.sig_ai_open_for(&signature.id) {
            self.close_sig_ai(cx);
            return;
        }
        if Self::sig_ai_available() {
            self.open_sig_ai(signature, cx);
        }
    }

    /// Opens the chat for `signature`, its field focused.
    pub(super) fn open_sig_ai(
        &mut self,
        signature: crate::settings::Signature,
        cx: &mut Context<Self>,
    ) {
        if self
            .sig_ai_memory
            .as_ref()
            .is_none_or(|memory| memory.id != signature.id)
        {
            self.sig_ai_memory = Some(SigAiMemory {
                id: signature.id.clone(),
                ..Default::default()
            });
        }
        let t = Theme::of(self.owner.read(cx).dark);
        let prompt = cx.new(|cx| {
            let mut input = TextInput::new(
                cx,
                &if signature.html.trim().is_empty() {
                    t!("settings-signature-ai-placeholder")
                } else {
                    t!("settings-signature-ai-change")
                },
                t.faint,
                t.violet,
            );
            input.tab_moves_focus();
            input
        });
        let typing = cx.subscribe(&prompt, |this, _, event: &InputEvent, cx| match event {
            InputEvent::Enter => this.sig_ai_go(cx),
            InputEvent::Changed => {
                // A new ask after a failure starts afresh.
                if let Some(chat) = &mut this.sig_ai
                    && matches!(chat.state, SigAiState::Failed(_))
                {
                    chat.state = SigAiState::Asking;
                    cx.notify();
                }
            }
            _ => {}
        });
        self.pending_focus = Some(prompt.read(cx).focus_handle(cx));
        self.sig_ai = Some(SigAi {
            id: signature.id,
            prompt,
            state: SigAiState::Asking,
            run: 0,
            _typing: typing,
        });
        cx.notify();
    }

    /// Closes the chat (stopping what it asked), back to the signature.
    pub(super) fn close_sig_ai(&mut self, cx: &mut Context<Self>) {
        if self.sig_ai.take().is_some() {
            self.sig_loaded = None;
            self.pending_focus = Some(self.sig_editor_focus.clone());
            cx.notify();
        }
    }

    /// Generate (or Return): asks, after the provider's notice the first time.
    pub(super) fn sig_ai_go(&mut self, cx: &mut Context<Self>) {
        let Some(chat) = &mut self.sig_ai else {
            return;
        };
        if matches!(chat.state, SigAiState::Running(_) | SigAiState::Notice) {
            return;
        }
        if chat.prompt.read(cx).text().trim().is_empty() {
            return;
        }
        if ai_settings::load().needs_notice() {
            chat.state = SigAiState::Notice;
            cx.notify();
            return;
        }
        self.sig_ai_run(cx);
    }

    /// The notice's Continue: the provider is remembered as agreed to, then it asks.
    pub(super) fn sig_ai_continue(&mut self, cx: &mut Context<Self>) {
        let provider = ai_settings::load().provider;
        ai_settings::change(|s| {
            if !s.acknowledged.contains(&provider) {
                s.acknowledged.push(provider);
            }
        });
        self.sig_ai_run(cx);
    }

    /// The notice's Cancel, or Stop while it runs: back to asking, the words kept.
    pub(super) fn sig_ai_stop(&mut self, cx: &mut Context<Self>) {
        if let Some(chat) = &mut self.sig_ai {
            // Dropping the request stops it.
            chat.state = SigAiState::Asking;
            chat.run += 1;
            self.pending_focus = Some(chat.prompt.read(cx).focus_handle(cx));
            cx.notify();
        }
    }

    fn sig_ai_run(&mut self, cx: &mut Context<Self>) {
        let settings = ai_settings::load();
        if !settings.ready() {
            return;
        }
        let Some(signature) = self.sig_editing(cx) else {
            return;
        };
        // The account's name, for the signature to start from.
        let account = self.sig_account(cx).map(|(id, _)| id);
        let me = self
            .owner
            .read(cx)
            .settings
            .accounts
            .iter()
            .find(|a| Some(&a.id) == account.as_ref())
            .map(|a| a.name.clone())
            .unwrap_or_default();
        let earlier = self.sig_ai_asks(&signature.id).to_vec();
        let Some(chat) = &mut self.sig_ai else {
            return;
        };
        if chat.id != signature.id {
            return;
        }
        let instruction = chat.prompt.read(cx).text().trim().to_string();
        if instruction.is_empty() {
            chat.state = SigAiState::Asking;
            cx.notify();
            return;
        }
        let job = Job {
            text: signature.html.clone(),
            me,
            budget: settings.budget(),
            ..Default::default()
        };
        let action = Action::Signature {
            instruction: instruction.clone(),
            earlier,
        };
        let mut running = ai::start(action, job, settings);
        chat.run += 1;
        let run = chat.run;
        chat.state = SigAiState::Running(StopOnDrop(running.cancel.clone()));
        let id = signature.id;
        cx.notify();
        cx.spawn(async move |this, cx| {
            use futures::StreamExt as _;
            let mut text = String::new();
            let mut ended = Err(AiError::BadAnswer);
            let mut cut = false;
            while let Some(update) = running.updates.next().await {
                match update {
                    Update::Voice(_) => {}
                    Update::Text(more) => text.push_str(&more),
                    Update::Done => {
                        ended = Ok(());
                        break;
                    }
                    // Half a signature's HTML is no signature: none of it is used.
                    Update::Cut => {
                        cut = true;
                        break;
                    }
                    Update::Failed(error) => {
                        ended = Err(error);
                        break;
                    }
                }
            }
            this.update(cx, |this, cx| {
                let current = this
                    .sig_ai
                    .as_ref()
                    .is_some_and(|chat| chat.id == id && chat.run == run);
                if !current {
                    return;
                }
                if cut {
                    if let Some(chat) = &mut this.sig_ai {
                        chat.state = SigAiState::Cut;
                    }
                    cx.notify();
                    return;
                }
                match ended.and_then(|()| prompt::signature_html(&text).ok_or(AiError::BadAnswer)) {
                    Ok(html) => this.sig_ai_apply(&id, html, instruction, cx),
                    Err(error) => {
                        if error != AiError::Cancelled {
                            // The log says which and how (`ai::log`); never the words.
                            eprintln!("nimbra: writing help made no signature: {error:?}");
                        }
                        if let Some(chat) = &mut this.sig_ai {
                            chat.state = SigAiState::Failed(error);
                        }
                        cx.notify();
                    }
                }
            })
            .ok();
        })
        .detach();
    }

    /// A signature came: it takes the old one's place, shown as it will be sent (the Text
    /// editor when it can hold it, else the Preview), with a short reveal. Undo keeps the
    /// old one.
    pub(super) fn sig_ai_apply(
        &mut self,
        id: &str,
        html: String,
        instruction: String,
        cx: &mut Context<Self>,
    ) {
        let before = self
            .owner
            .read(cx)
            .settings
            .signature(id)
            .map(|s| s.html.clone())
            .unwrap_or_default();
        let memory = self.sig_ai_memory.get_or_insert_with(|| SigAiMemory {
            id: id.to_string(),
            ..Default::default()
        });
        memory.asks.push(instruction);
        if memory.asks.len() > ASKS_KEPT {
            memory.asks.remove(0);
        }
        memory.before = Some(before);
        self.sig_mode = if crate::signature::fits_text_editor(&html) {
            SigMode::Text
        } else {
            SigMode::Preview
        };
        self.change_signature(id, cx, |s| s.html = html);
        self.sig_ai = None;
        self.sig_source = None;
        self.sig_loaded = None;
        self.sig_reveal = true;
        cx.notify();
    }

    /// Undo: the signature from before writing help's last one.
    pub(super) fn sig_ai_undo(&mut self, cx: &mut Context<Self>) {
        let Some(memory) = &mut self.sig_ai_memory else {
            return;
        };
        let Some(before) = memory.before.take() else {
            return;
        };
        let id = memory.id.clone();
        memory.asks.pop();
        self.sig_mode = if crate::signature::fits_text_editor(&before) {
            SigMode::Text
        } else {
            SigMode::Preview
        };
        self.change_signature(&id, cx, |s| s.html = before);
        self.sig_ai = None;
        self.sig_source = None;
        self.sig_loaded = None;
        self.sig_reveal = true;
        cx.notify();
    }

    /// The signature was changed by hand: Undo would lose that, so it goes.
    pub(super) fn sig_ai_edited(&mut self, id: &str) {
        if let Some(memory) = &mut self.sig_ai_memory
            && memory.id == id
        {
            memory.before = None;
        }
    }

    /// The sparkles that opens writing help's chat (the Text toolbar's, or on the switch's
    /// line where there is no toolbar).
    pub(super) fn sig_ai_button(&self, t: &Theme, cx: &mut Context<Self>) -> Stateful<Div> {
        let hover = t.hover;
        div()
            .id("sig-ai-open")
            .role(Role::Button)
            .aria_expanded(self.sig_ai.is_some())
            .stop(self.stops.get("sig-ai-open", cx), t)
            .press(t)
            .flex()
            .flex_none()
            .items_center()
            .justify_center()
            .size(dp(28.))
            .rounded(dp(7.))
            .cursor_pointer()
            .hover(move |s| s.bg(hover))
            .child(icon("sparkles", 15., t.mint))
            .labelled_tip(t.dark, t!("settings-signature-ai-tip"), "")
            .on_click(cx.listener(|this, _, _, cx| this.toggle_sig_ai(cx)))
    }

    /// The chat, in the signature's body: what was asked, where it is, and the field to ask
    /// in, as tall as the editor it stands in for.
    pub(super) fn sig_ai_view(&self, t: &Theme, height: f32, cx: &mut Context<Self>) -> AnyElement {
        let Some(chat) = &self.sig_ai else {
            return div().into_any_element();
        };
        let asks = self.sig_ai_asks(&chat.id);
        let running = matches!(chat.state, SigAiState::Running(_));
        let hover = t.hover;
        let header = div()
            .flex()
            .items_center()
            .gap(dp(8.))
            .h(dp(44.))
            .px(dp(12.))
            .border_b_1()
            .border_color(t.border)
            .child(icon("sparkles", 15., t.mint))
            .child(
                div()
                    .id("sig-ai-title")
                    .role(Role::Heading)
                    .aria_level(3)
                    .aria_label(t!("ai-card-title"))
                    .flex_1()
                    .font_weight(FontWeight::SEMIBOLD)
                    .text_size(dp(13.))
                    .child(t!("ai-card-title")),
            )
            .child(
                icon_button(t, "x")
                    .id("sig-ai-close")
                    .stop(self.stops.get("sig-ai-close", cx), t)
                    .press(t)
                    .role(Role::Button)
                    .labelled_tip(t.dark, t!("ai-card-close"), "esc")
                    .on_click(cx.listener(|this, _, _, cx| this.close_sig_ai(cx))),
            );
        // What was asked, as a chat's own lines, then where the latest is.
        let bubble = |(i, text): (usize, &String)| {
            div()
                // What was asked, read as text.
                .id(("sig-ai-ask", i))
                .role(Role::Label)
                .aria_label(text.clone())
                .flex()
                .justify_end()
                .child(
                    div()
                        .max_w(dp(420.))
                        .px(dp(12.))
                        .py(dp(7.))
                        .rounded(dp(12.))
                        .bg(t.hover)
                        .border_1()
                        .border_color(t.border)
                        .text_size(dp(13.))
                        .child(text.to_string()),
                )
                .into_any_element()
        };
        // Where it is, said as it changes; an error as an alert.
        let said = |role: Role, words: SharedString, element: AnyElement| {
            div()
                .id("sig-ai-status")
                .role(role)
                .when_some(crate::a11y::live_of(role), |d, live| d.aria_live(live))
                .aria_label(words)
                .child(element)
                .into_any_element()
        };
        let status: Option<AnyElement> = match &chat.state {
            SigAiState::Asking if asks.is_empty() => Some(said(
                Role::Label,
                t!("settings-signature-ai-hint"),
                meta(t!("settings-signature-ai-hint"), t.text3).into_any_element(),
            )),
            SigAiState::Asking => None,
            SigAiState::Running(_) => Some(said(
                Role::Status,
                t!("settings-signature-ai-writing"),
                crate::ui::ai_working(t, meta(t!("settings-signature-ai-writing"), t.text2))
                    .into_any_element(),
            )),
            SigAiState::Cut => Some(said(
                Role::Status,
                t!(
                    "ai-limit-reached",
                    limit = crate::i18n::number(u64::from(ai_settings::load().answer_limit()))
                ),
                settings_ai::limit_callout(
                    t,
                    Some(
                        button(t, ButtonKind::Secondary, &t!("ai-limit-change"), None)
                            .id("sig-ai-change-limit")
                            .a11y_button(t!("ai-limit-change"))
                            .stop(self.stops.get("sig-ai-change-limit", cx), t)
                            .press_soft()
                            .on_click(cx.listener(|this, _, _, cx| {
                                this.show(Tab::Ai, None, cx);
                                cx.notify();
                            }))
                            .into_any_element(),
                    ),
                ),
            )),
            SigAiState::Failed(error) => Some(said(
                Role::Alert,
                settings_ai::error_text(*error),
                crate::ui::error_callout(t, &settings_ai::error_text(*error), None),
            )),
            SigAiState::Notice => {
                let settings = ai_settings::load();
                let notice = t!(
                    "settings-signature-ai-notice",
                    provider = settings_ai::where_to(&settings)
                );
                Some(
                    div()
                        .flex()
                        .flex_col()
                        .gap(dp(10.))
                        .child(
                            meta(notice.clone(), t.text2)
                                .id("sig-ai-notice")
                                .role(Role::Label)
                                .aria_label(notice),
                        )
                        .child(
                            div()
                                .flex()
                                .gap(dp(8.))
                                .child(
                                    button(t, ButtonKind::Primary, &t!("ai-card-continue"), None)
                                        .id("sig-ai-continue")
                                        .a11y_button(t!("ai-card-continue"))
                                        .stop(self.stops.get("sig-ai-continue", cx), t)
                                        .press_soft()
                                        .on_click(
                                            cx.listener(|this, _, _, cx| this.sig_ai_continue(cx)),
                                        ),
                                )
                                .child(
                                    button(t, ButtonKind::Secondary, &t!("ai-card-cancel"), None)
                                        .id("sig-ai-cancel")
                                        .a11y_button(t!("ai-card-cancel"))
                                        .stop(self.stops.get("sig-ai-cancel", cx), t)
                                        .press_soft()
                                        .on_click(
                                            cx.listener(|this, _, _, cx| this.sig_ai_stop(cx)),
                                        ),
                                ),
                        )
                        .into_any_element(),
                )
            }
        };
        let thread = div()
            .id("sig-ai-thread")
            .flex_1()
            .min_h(dp(0.))
            .overflow_y_scroll()
            .flex()
            .flex_col()
            .gap(dp(8.))
            .px(dp(12.))
            .py(dp(12.))
            .children(asks.iter().enumerate().map(bubble))
            .children(status);
        let go = if running {
            button(
                t,
                ButtonKind::Secondary,
                &t!("settings-signature-ai-stop"),
                None,
            )
            .id("sig-ai-stop")
            .a11y_button(t!("settings-signature-ai-stop"))
            .stop(self.stops.get("sig-ai-stop", cx), t)
            .py(dp(3.))
            .px(dp(10.))
            .text_size(dp(13.))
            .press_soft()
            .on_click(cx.listener(|this, _, _, cx| this.sig_ai_stop(cx)))
        } else {
            crate::ui::glow(
                button(
                    t,
                    ButtonKind::Primary,
                    &t!("settings-signature-ai-go"),
                    Some("↵"),
                )
                .id("sig-ai-go")
                .a11y_button(t!("settings-signature-ai-go"))
                .aria_keyshortcuts(crate::shortcuts::shown("↵"))
                .stop(self.stops.get("sig-ai-go", cx), t)
                .py(dp(3.))
                .pl(dp(10.))
                .pr(dp(6.))
                .text_size(dp(13.))
                .press_soft()
                .on_click(cx.listener(|this, _, _, cx| this.sig_ai_go(cx))),
                "sig-ai-go",
                true,
            )
        };
        // Off while it writes: no cursor blinking in a field that takes nothing.
        chat.prompt
            .update(cx, |prompt, cx| prompt.set_disabled(running, cx));
        // Make (or Stop) inside the field, at its right end.
        let field = div().px(dp(12.)).pb(dp(12.)).child(
            div()
                .flex()
                .items_center()
                .gap(dp(8.))
                .h(dp(40.))
                .pl(dp(12.))
                .pr(dp(5.))
                .rounded(dp(10.))
                .bg(t.hover)
                .border_1()
                .border_color(t.border)
                .when(!running, |d| d.hover(move |s| s.bg(hover)))
                .text_size(dp(14.))
                .child(
                    div()
                        .flex_1()
                        .min_w(dp(0.))
                        .when(running, |d| d.opacity(0.6))
                        .child(chat.prompt.clone()),
                )
                .child(go),
        );
        div()
            .id("sig-ai")
            // The chat, a region named by its title, in the signature's place.
            .role(Role::Region)
            .aria_label(t!("ai-card-title"))
            .flex()
            .flex_col()
            .h(dp(height))
            // Escape (the app's Dismiss) closes the chat, not the window.
            .on_action(cx.listener(|this, _: &Dismiss, _, cx| this.close_sig_ai(cx)))
            .child(header)
            .child(thread)
            .child(field)
            .into_any_element()
    }
}
