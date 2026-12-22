//! Settings › AI: whether writing help is on, where its requests go (a model on this
//! computer, the user's own API key, or their installed Claude Code or Codex), and a quick
//! check that it answers. Keys are read and saved off the main thread (`ai::settings`), and
//! never shown again once saved.

use super::*;
use crate::ai::{
    self, StopOnDrop, Update,
    actions::Action,
    http,
    model::AiError,
    prompt::{self, Job},
    providers::{Key, antigravity, claude_cli, codex_cli},
    settings::{self as ai_settings, Provider},
};

use gpui::Role;

/// A tiny text with mistakes, for Try it.
const TRY_TEXT: &str = "i can definately come tomorow";

/// What the tab shows beyond the saved settings, read off the main thread.
pub(super) struct AiPane {
    /// The local runtime's or the other service's address.
    pub(super) base: Entity<TextInput>,
    /// A key being typed; emptied once saved.
    pub(super) key: Entity<TextInput>,
    /// The provider whose values the fields hold.
    filled_for: Option<Provider>,
    /// The local runtimes that answered, once asked.
    detected: Option<Vec<&'static str>>,
    detecting: bool,
    /// The models the provider listed, or why it couldn't.
    models: Option<(Provider, Result<Vec<String>, AiError>)>,
    models_loading: bool,
    /// Whether the provider has a saved key, once read.
    key_saved: Option<(Provider, bool)>,
    key_busy: bool,
    trying: Option<Trying>,
}

enum Trying {
    Running(#[allow(dead_code)] StopOnDrop),
    Worked(String),
    /// It answered, but stopped at the limit before the answer was finished.
    Cut,
    Failed(AiError),
}

impl AiPane {
    pub(super) fn new(base: Entity<TextInput>, key: Entity<TextInput>) -> Self {
        Self {
            base,
            key,
            filled_for: None,
            detected: None,
            detecting: false,
            models: None,
            models_loading: false,
            key_saved: None,
            key_busy: false,
            trying: None,
        }
    }
}

/// The provider's name.
pub(crate) fn provider_name(provider: Provider) -> SharedString {
    match provider {
        Provider::Local => t!("ai-provider-local"),
        Provider::Anthropic => t!("ai-provider-anthropic"),
        Provider::OpenAi => t!("ai-provider-openai"),
        Provider::Gemini => t!("ai-provider-gemini"),
        Provider::Custom => t!("ai-provider-custom"),
        Provider::ClaudeCode => t!("ai-provider-claude-code"),
        Provider::Codex => t!("ai-provider-codex"),
        Provider::Antigravity => t!("ai-provider-antigravity"),
    }
}

/// An error, as shown.
pub(crate) fn error_text(error: AiError) -> SharedString {
    crate::i18n::lookup(error.message_key(), None)
}

/// An answer stopped at the limit before it was finished: said in amber (nothing failed,
/// there's a setting to change), with `after` under it (Change limit, where Settings isn't
/// open on it already).
pub(crate) fn limit_callout(t: &Theme, after: Option<AnyElement>) -> AnyElement {
    let limit = crate::i18n::number(u64::from(ai_settings::load().answer_limit()));
    crate::ui::warning_callout(t, &t!("ai-limit-reached", limit = limit), after)
}

impl SettingsWindow {
    pub(super) fn ai(&mut self, t: &Theme, cx: &mut Context<Self>) -> Vec<AnyElement> {
        let settings = ai_settings::load();
        let mut out = vec![group(
            t,
            None,
            vec![row(
                t,
                &setting!(
                    Ai,
                    "ai-on",
                    "settings-ai-on",
                    "settings-ai-on-detail",
                    keywords = ["assistant", "summarize", "translation"]
                )
                .label(),
                &t!("settings-ai-on-detail"),
                switch(t, "ai-on", settings.on)
                    .aria_label(t!("settings-ai-on"))
                    .aria_description(t!("settings-ai-on-detail"))
                    .stop(self.stops.get("ai-on", cx).round(10.5), t)
                    .on_click(cx.listener(|this, _, _, cx| {
                        ai_settings::change(|s| s.on = !s.on);
                        this.ai.trying = None;
                        cx.notify();
                    })),
            )],
        )];
        if !settings.on {
            out.push(self.ai_facts(t));
            return out;
        }
        let provider = settings.provider;
        // On, but it can't answer yet: say what's missing. Until it's fixed, none of it shows
        // in the mail.
        if let Some(missing) = settings.missing() {
            let missing = crate::i18n::lookup(missing.message_key(), None);
            out.push(
                div()
                    // What is missing, read out as the page shows it.
                    .id("ai-missing")
                    .role(Role::Status)
                    .aria_live(gpui::Live::Polite)
                    .aria_label(missing.clone())
                    .child(crate::ui::warning_callout(t, &missing, None))
                    .into_any_element(),
            );
        }
        self.fill_ai_fields(&settings, cx);

        // Where requests go.
        let names: Vec<SharedString> = Provider::ALL.iter().map(|p| provider_name(*p)).collect();
        let options: Vec<&str> = names.iter().map(|n| n.as_ref()).collect();
        let selected = Provider::ALL
            .iter()
            .position(|p| *p == provider)
            .unwrap_or(0);
        let choice = self.choice_with(
            t,
            "ai-provider",
            "",
            &options,
            selected,
            cx,
            |this, i, cx| {
                ai_settings::change(|s| s.switch_to(Provider::ALL[i]));
                this.ai.trying = None;
                cx.notify();
            },
        );
        let (where_text, where_color) = if settings.stays_local() {
            (t!("settings-ai-stays-local"), t.mint)
        } else {
            (
                t!("settings-ai-sends-to", provider = where_to(&settings)),
                t.amber,
            )
        };
        let title = t!("settings-ai-provider");
        // Named for a screen reader by its row: the choice has the row's width.
        let choice = div()
            .id("ai-provider-group")
            .role(Role::Group)
            .aria_label(t!("settings-ai-provider-label"))
            .child(choice)
            .into_any_element();
        out.push(group(
            t,
            Some(&title),
            vec![
                stacked_row(
                    t,
                    &setting!(
                        Ai,
                        "ai-provider-label",
                        "settings-ai-provider-label",
                        keywords = [
                            "provider",
                            "local",
                            "ollama",
                            "anthropic",
                            "openai",
                            "claude",
                            "codex",
                            "gemini",
                            "antigravity"
                        ],
                        target_id = |_| "ai-on".into()
                    )
                    .label(),
                    "",
                    choice,
                ),
                div()
                    .px(dp(16.))
                    .py(dp(12.))
                    .child(
                        meta(where_text.clone(), where_color)
                            .id("ai-where")
                            .role(Role::Label)
                            .aria_label(where_text),
                    )
                    .into_any_element(),
            ],
        ));

        let mut rows = match provider {
            Provider::Local => self.ai_local_rows(t, &settings, cx),
            Provider::Anthropic | Provider::OpenAi => self.ai_key_rows(t, &settings, cx),
            Provider::Gemini => {
                let mut rows = self.ai_key_rows(t, &settings, cx);
                // Where a key comes from, and why it should be a billed project's.
                rows.push(
                    div()
                        .px(dp(16.))
                        .py(dp(12.))
                        .child(
                            meta(t!("settings-ai-gemini-note"), t.text3)
                                .id("ai-gemini-note")
                                .role(Role::Label)
                                .aria_label(t!("settings-ai-gemini-note")),
                        )
                        .into_any_element(),
                );
                rows
            }
            Provider::Custom => {
                let mut rows = vec![self.ai_base_row(t, &settings.custom_base, false, cx)];
                rows.extend(self.ai_key_rows(t, &settings, cx));
                rows
            }
            Provider::ClaudeCode | Provider::Codex | Provider::Antigravity => {
                self.ai_cli_rows(t, &settings, cx)
            }
        };
        // The CLIs take no limit: they answer as their own settings say.
        if !provider.is_cli() {
            rows.push(self.ai_limit_row(t, &settings, cx));
        }
        let title = provider_name(provider);
        out.push(group(t, Some(&title), rows));

        let detail = if settings.stays_local() {
            t!("settings-ai-voice-detail-local")
        } else {
            t!("settings-ai-voice-detail", provider = where_to(&settings))
        };
        out.push(group(
            t,
            None,
            vec![row(
                t,
                &setting!(
                    Ai,
                    "ai-voice",
                    "settings-ai-voice",
                    "settings-ai-voice-detail-local",
                    keywords = ["voice", "style", "tone", "imitate"],
                    target_id = |_| "ai-on".into()
                )
                .label(),
                &detail,
                switch(t, "ai-voice", settings.voice)
                    .aria_label(t!("settings-ai-voice"))
                    .aria_description(detail.clone())
                    .stop(self.stops.get("ai-voice", cx).round(10.5), t)
                    .on_click(cx.listener(|_, _, _, cx| {
                        ai_settings::change(|s| s.voice = !s.voice);
                        cx.notify();
                    })),
            )],
        ));

        out.push(self.ai_try_group(t, cx));
        out.push(self.ai_facts(t));
        out
    }

    /// Fills the fields from the settings when the provider shown changes.
    fn fill_ai_fields(&mut self, settings: &ai_settings::Settings, cx: &mut Context<Self>) {
        let provider = settings.provider;
        if self.ai.filled_for == Some(provider) {
            return;
        }
        self.ai.filled_for = Some(provider);
        // What a screen reader calls the fields: their rows' titles.
        self.ai
            .base
            .update(cx, |i, _| i.set_label(t!("settings-ai-address")));
        self.ai
            .key
            .update(cx, |i, _| i.set_label(t!("settings-ai-key")));
        let base = match provider {
            Provider::Local => settings.local_base.clone(),
            Provider::Custom => settings.custom_base.clone(),
            _ => String::new(),
        };
        self.ai.base.update(cx, |i, cx| i.set(base, usize::MAX, cx));
        self.ai.key.update(cx, |i, cx| i.set(String::new(), 0, cx));
        self.ai.models = None;
        self.ai.key_saved = None;
    }

    /// A field was typed in: what it holds is saved for the provider shown.
    pub(super) fn ai_field_changed(&mut self, cx: &mut Context<Self>) {
        let Some(provider) = self.ai.filled_for else {
            return;
        };
        let base = self.ai.base.read(cx).text();
        ai_settings::change(|s| match provider {
            Provider::Local => s.local_base = base,
            Provider::Custom => s.custom_base = base,
            _ => {}
        });
        // Another address offers other models.
        self.ai.models = None;
        self.ai.trying = None;
        cx.notify();
    }

    fn ai_local_rows(
        &mut self,
        t: &Theme,
        settings: &ai_settings::Settings,
        cx: &mut Context<Self>,
    ) -> Vec<AnyElement> {
        if self.ai.detected.is_none() && !self.ai.detecting {
            self.ai.detecting = true;
            cx.spawn(async move |this, cx| {
                let found = cx
                    .background_executor()
                    .spawn(async move { ai_settings::detect_local() })
                    .await;
                this.update(cx, |this, cx| {
                    this.ai.detecting = false;
                    this.ai.detected = Some(found);
                    cx.notify();
                })
                .ok();
            })
            .detach();
        }
        let mut rows = vec![self.ai_base_row(t, &settings.local_base, true, cx)];
        let detected = match &self.ai.detected {
            None => t!("settings-ai-detecting"),
            Some(found) if found.is_empty() => t!("settings-ai-detected-none"),
            Some(found) => {
                let names: Vec<&str> = found
                    .iter()
                    .map(|base| {
                        if *base == ai_settings::OLLAMA {
                            "Ollama"
                        } else {
                            "LM Studio"
                        }
                    })
                    .collect();
                t!("settings-ai-detected", runtimes = names.join(", "))
            }
        };
        let none = self.ai.detected.as_ref().is_some_and(|f| f.is_empty());
        rows.push(
            div()
                .flex()
                .flex_col()
                .gap(dp(4.))
                .px(dp(16.))
                .py(dp(12.))
                .child(
                    meta(detected.clone(), t.text3)
                        .id("ai-detected")
                        .role(Role::Status)
                        .aria_live(gpui::Live::Polite)
                        .aria_label(detected),
                )
                .when(none, |d| {
                    d.child(
                        meta(t!("settings-ai-install-hint"), t.text3)
                            .id("ai-install-hint")
                            .role(Role::Label)
                            .aria_label(t!("settings-ai-install-hint")),
                    )
                })
                .into_any_element(),
        );
        rows.push(self.ai_model_row(t, settings, cx));
        rows
    }

    /// The address field: the local runtime's (`local`: only this computer) or a service's.
    fn ai_base_row(
        &mut self,
        t: &Theme,
        base: &str,
        local: bool,
        cx: &mut Context<Self>,
    ) -> AnyElement {
        let valid = match http::endpoint(base) {
            Ok(url) => !local || http::is_local(&url),
            Err(_) => base.trim().is_empty() && !local,
        };
        let focus = self.ai.base.read(cx).focus_handle(cx);
        let detail = if local {
            t!("settings-ai-address-local-detail")
        } else {
            t!("settings-ai-address-detail")
        };
        stacked_row(
            t,
            &setting!(
                Ai,
                "ai-address",
                "settings-ai-address",
                "settings-ai-address-detail",
                keywords = ["url", "endpoint", "server", "ollama"],
                target_id = |_| "ai-on".into()
            )
            .label(),
            &detail,
            div()
                .flex()
                .flex_col()
                .gap(dp(6.))
                .w_full()
                .child(
                    field_box(t, !valid)
                        .child(self.ai.base.clone())
                        .child(self.stops.reveal_for(&focus, 9., t)),
                )
                .when(!valid, |d| {
                    d.child(
                        meta(t!("settings-ai-address-invalid"), t.error)
                            .id("ai-address-invalid")
                            .role(Role::Alert)
                            .aria_live(gpui::Live::Assertive)
                            .aria_label(t!("settings-ai-address-invalid")),
                    )
                }),
        )
    }

    fn ai_key_rows(
        &mut self,
        t: &Theme,
        settings: &ai_settings::Settings,
        cx: &mut Context<Self>,
    ) -> Vec<AnyElement> {
        let provider = settings.provider;
        if self.ai.key_saved.is_none_or(|(p, _)| p != provider) && !self.ai.key_busy {
            self.ai.key_busy = true;
            cx.spawn(async move |this, cx| {
                let saved = cx
                    .background_executor()
                    .spawn(async move { ai_settings::key(provider).ok().flatten().is_some() })
                    .await;
                this.update(cx, |this, cx| {
                    this.ai.key_busy = false;
                    this.ai.key_saved = Some((provider, saved));
                    // Menus tell whether a key is saved from the settings, never the keychain.
                    if ai_settings::load().keys.contains(&provider) != saved {
                        ai_settings::change(|s| s.set_has_key(provider, saved));
                    }
                    cx.notify();
                })
                .ok();
            })
            .detach();
        }
        let saved = self.ai.key_saved.is_some_and(|(p, s)| p == provider && s);
        let detail = match (provider, saved) {
            (_, true) => t!("settings-ai-key-saved"),
            (Provider::Custom, false) => t!("settings-ai-key-optional"),
            _ => t!("settings-ai-key-detail"),
        };
        let focus = self.ai.key.read(cx).focus_handle(cx);
        let key_row = stacked_row(
            t,
            &setting!(
                Ai,
                "ai-key",
                "settings-ai-key",
                "settings-ai-key-detail",
                keywords = ["token", "secret"],
                target_id = |_| "ai-on".into()
            )
            .label(),
            &detail,
            div()
                .flex()
                .items_center()
                .gap(dp(8.))
                .w_full()
                .child(
                    field_box(t, false)
                        .flex_1()
                        .min_w(dp(0.))
                        .child(self.ai.key.clone())
                        .child(self.stops.reveal_for(&focus, 9., t)),
                )
                .child(
                    button(t, ButtonKind::Secondary, &t!("settings-ai-key-save"), None)
                        .id("ai-key-save")
                        .a11y_button(t!("settings-ai-key-save"))
                        .stop(self.stops.get("ai-key-save", cx), t)
                        .h(dp(34.))
                        .press_soft()
                        .on_click(cx.listener(|this, _, _, cx| this.ai_save_key(cx))),
                )
                .when(saved, |d| {
                    d.child(
                        button(t, ButtonKind::Ghost, &t!("settings-ai-key-forget"), None)
                            .id("ai-key-forget")
                            .a11y_button(t!("settings-ai-key-forget"))
                            .stop(self.stops.get("ai-key-forget", cx), t)
                            .h(dp(34.))
                            .on_click(cx.listener(|this, _, _, cx| this.ai_forget_key(cx))),
                    )
                }),
        );
        vec![key_row, self.ai_model_row(t, settings, cx)]
    }

    /// Saves the key typed, off the main thread, then empties the field.
    pub(super) fn ai_save_key(&mut self, cx: &mut Context<Self>) {
        let Some(provider) = self.ai.filled_for.filter(|p| p.takes_key()) else {
            return;
        };
        let key = Key::new(self.ai.key.read(cx).text());
        if key.is_empty() {
            return;
        }
        self.ai.key.update(cx, |i, cx| i.set(String::new(), 0, cx));
        self.store_key(provider, key, cx);
    }

    fn ai_forget_key(&mut self, cx: &mut Context<Self>) {
        if let Some(provider) = self.ai.filled_for.filter(|p| p.takes_key()) {
            self.store_key(provider, Key::default(), cx);
        }
    }

    fn store_key(&mut self, provider: Provider, key: Key, cx: &mut Context<Self>) {
        self.ai.key_busy = true;
        let saving = !key.is_empty();
        cx.spawn(async move |this, cx| {
            let done = cx
                .background_executor()
                .spawn(async move { ai_settings::set_key(provider, &key) })
                .await;
            this.update(cx, |this, cx| {
                this.ai.key_busy = false;
                this.ai.key_saved = Some((provider, done.is_ok() && saving));
                this.ai.models = None;
                this.ai.trying = done.err().map(Trying::Failed);
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    /// The model, picked from those the provider lists. A saved model it doesn't list stays
    /// first, so nothing changes by itself; while listing, or when it can't, the Select is
    /// greyed and says why.
    fn ai_model_row(
        &mut self,
        t: &Theme,
        settings: &ai_settings::Settings,
        cx: &mut Context<Self>,
    ) -> AnyElement {
        let provider = settings.provider;
        let listed = self
            .ai
            .models
            .as_ref()
            .filter(|(p, _)| *p == provider)
            .map(|(_, r)| r.clone());
        if listed.is_none() && !self.ai.models_loading {
            self.ai_list_models(cx);
        }
        let current = settings.model_name().to_string();
        let control = match listed {
            Some(Ok(mut models)) if !models.is_empty() => {
                if !current.is_empty() && !models.contains(&current) {
                    models.insert(0, current.clone());
                }
                let selected = models.iter().position(|m| *m == current).unwrap_or(0);
                let refs: Vec<&str> = models.iter().map(String::as_str).collect();
                let picked = models.clone();
                self.choice_list(t, "ai-model", &refs, selected, cx, move |this, i, cx| {
                    if let Some(model) = picked.get(i) {
                        let model = model.clone();
                        ai_settings::change(|s| s.choose_model(provider, model));
                        this.ai.trying = None;
                        cx.notify();
                    }
                })
            }
            None => greyed_select(t, t!("settings-ai-models-loading")),
            Some(_) => greyed_select(t, t!("settings-ai-models-unavailable")),
        };
        // Why there's nothing to pick, under the Select, where it can wrap: the Select keeps a
        // short label so the row never runs past the card.
        let reason: Option<SharedString> = match self
            .ai
            .models
            .as_ref()
            .filter(|(p, _)| *p == provider)
            .map(|(_, r)| r)
        {
            Some(Ok(models)) if models.is_empty() && provider == Provider::Local => {
                Some(t!("settings-ai-models-none-local"))
            }
            Some(Ok(models)) if models.is_empty() => Some(t!("settings-ai-models-none")),
            Some(Err(e)) => Some(models_failed(*e, provider)),
            _ => None,
        };
        let refresh = button(t, ButtonKind::Secondary, &t!("settings-ai-refresh"), None)
            .id("ai-refresh")
            .a11y_button(t!("settings-ai-refresh"))
            .stop(self.stops.get("ai-refresh", cx), t)
            .h(dp(30.))
            .on_click(cx.listener(|this, _, _, cx| this.ai_list_models(cx)));
        stacked_row(
            t,
            &setting!(
                Ai,
                "ai-model",
                "settings-ai-model",
                "settings-ai-model-detail",
                keywords = ["llm"],
                target_id = |_| "ai-on".into()
            )
            .label(),
            &t!("settings-ai-model-detail"),
            div()
                .flex()
                .flex_col()
                .gap(dp(8.))
                .w_full()
                .min_w(dp(0.))
                .child(
                    div()
                        .flex()
                        .items_center()
                        .gap(dp(8.))
                        .w_full()
                        .min_w(dp(0.))
                        .child(div().flex_shrink(1.).min_w(dp(0.)).child(control))
                        .child(div().flex_none().child(refresh)),
                )
                .when_some(reason, |d, reason| {
                    d.child(
                        meta(reason.clone(), t.text3)
                            .id("ai-models-reason")
                            .role(Role::Status)
                            .aria_live(gpui::Live::Polite)
                            .aria_label(reason),
                    )
                }),
        )
    }

    /// The longest answer a model may give, in tokens, its thinking included.
    fn ai_limit_row(
        &self,
        t: &Theme,
        settings: &ai_settings::Settings,
        cx: &mut Context<Self>,
    ) -> AnyElement {
        let label = setting!(
            Ai,
            "ai-limit",
            "settings-ai-limit",
            "settings-ai-limit-detail",
            keywords = ["tokens"],
            target_id = |_| "ai-on".into()
        )
        .label();
        let names: Vec<String> = ai_settings::LIMITS
            .iter()
            .map(|n| crate::i18n::number(u64::from(*n)))
            .collect();
        let options: Vec<&str> = names.iter().map(String::as_str).collect();
        let selected = ai_settings::LIMITS
            .iter()
            .position(|n| *n == settings.answer_limit())
            .unwrap_or(0);
        let choice = self.choice_with(
            t,
            "ai-limit",
            &label,
            &options,
            selected,
            cx,
            |this, i, cx| {
                ai_settings::change(|s| s.limit = ai_settings::LIMITS[i]);
                this.ai.trying = None;
                cx.notify();
            },
        );
        row(t, &label, &t!("settings-ai-limit-detail"), choice)
    }

    fn ai_list_models(&mut self, cx: &mut Context<Self>) {
        let settings = ai_settings::load();
        let provider = settings.provider;
        // Claude Code's aliases are its own; Codex can't list. Antigravity asks itself.
        if provider.is_cli() && provider != Provider::Antigravity {
            self.ai.models = Some((provider, Ok(Vec::new())));
            return;
        }
        self.ai.models_loading = true;
        cx.spawn(async move |this, cx| {
            let listed = cx
                .background_executor()
                .spawn(async move { settings.models() })
                .await;
            this.update(cx, |this, cx| {
                this.ai.models_loading = false;
                if ai_settings::load().provider == provider {
                    // Until the user chooses, the cheapest listed (`ai::cheapest`), so a
                    // fresh setup works at once and costs the least.
                    // A CLI keeps its own default until the user picks.
                    if let Ok(models) = &listed
                        && !provider.is_cli()
                        && ai_settings::load().pick_cheapest(provider, models)
                    {
                        ai_settings::change(|s| {
                            s.pick_cheapest(provider, models);
                        });
                    }
                    let ids = listed.map(|models| models.into_iter().map(|m| m.id).collect());
                    this.ai.models = Some((provider, ids));
                }
                cx.notify();
            })
            .ok();
        })
        .detach();
    }

    fn ai_cli_rows(
        &mut self,
        t: &Theme,
        settings: &ai_settings::Settings,
        cx: &mut Context<Self>,
    ) -> Vec<AnyElement> {
        let provider = settings.provider;
        let found = match provider {
            Provider::ClaudeCode => claude_cli::find(settings.claude_path.as_deref()),
            Provider::Antigravity => antigravity::find(settings.antigravity_path.as_deref()),
            _ => codex_cli::find(settings.codex_path.as_deref()),
        };
        let program = match &found {
            // One unbroken line: cut with an ellipsis rather than run past the card.
            Some(path) => mono(path.display().to_string(), t.text2)
                .flex_shrink(1.)
                .w_full()
                .min_w(dp(0.))
                .truncate()
                .into_any_element(),
            None => meta(t!("settings-ai-cli-missing"), t.amber)
                .id("ai-cli-missing")
                .role(Role::Status)
                .aria_live(gpui::Live::Polite)
                .aria_label(t!("settings-ai-cli-missing"))
                .into_any_element(),
        };
        // The CLI's own names, which stay right as its models change; Codex has no list
        // Nimbra can read without signing in to its app server, so it uses its default.
        let mut options: Vec<(SharedString, String)> =
            vec![(t!("settings-ai-model-default"), String::new())];
        if provider == Provider::ClaudeCode {
            for alias in CLAUDE_ALIASES {
                options.push((SharedString::from(alias_name(alias)), alias.to_string()));
            }
        }
        // Antigravity says which models the user's account offers.
        let mut reason = None;
        if provider == Provider::Antigravity && found.is_some() {
            match self.ai.models.as_ref().filter(|(p, _)| *p == provider) {
                None if !self.ai.models_loading => self.ai_list_models(cx),
                Some((_, Ok(models))) => {
                    for model in models {
                        options.push((SharedString::from(model.clone()), model.clone()));
                    }
                }
                Some((_, Err(e))) => reason = Some(models_failed(*e, provider)),
                None => {}
            }
        }
        let current = settings.model_name().to_string();
        if !options.iter().any(|(_, v)| *v == current) {
            options.insert(0, (SharedString::from(current.clone()), current.clone()));
        }
        let selected = options.iter().position(|(_, v)| *v == current).unwrap_or(0);
        let labels: Vec<&str> = options.iter().map(|(l, _)| l.as_ref()).collect();
        let values: Vec<String> = options.iter().map(|(_, v)| v.clone()).collect();
        let select = self.choice_list(
            t,
            "ai-cli-model",
            &labels,
            selected,
            cx,
            move |this, i, cx| {
                if let Some(model) = values.get(i) {
                    let model = model.clone();
                    ai_settings::change(|s| s.choose_model(provider, model));
                    this.ai.trying = None;
                    cx.notify();
                }
            },
        );
        let detail = match provider {
            Provider::ClaudeCode => t!("settings-ai-cli-model-detail"),
            Provider::Antigravity => t!("settings-ai-antigravity-model-detail"),
            _ => t!("settings-ai-codex-model-detail"),
        };
        let note = match provider {
            Provider::ClaudeCode => t!("settings-ai-claude-code-note"),
            Provider::Antigravity => t!("settings-ai-antigravity-note"),
            _ => t!("settings-ai-codex-note"),
        };
        // A column for the list and, under it, why Antigravity's models couldn't be read; its
        // items keep their own width, as the list has everywhere else.
        let select = div()
            .flex()
            .flex_col()
            .items_start()
            .gap(dp(8.))
            .w_full()
            .min_w(dp(0.))
            .child(
                // Named by its row: it has no setting of its own.
                div()
                    .id("ai-cli-model-group")
                    .role(Role::Group)
                    .aria_label(t!("settings-ai-model"))
                    .aria_description(detail.clone())
                    .child(select),
            )
            .when_some(reason, |d, reason| {
                d.child(
                    meta(reason.clone(), t.text3)
                        .id("ai-models-reason")
                        .role(Role::Status)
                        .aria_live(gpui::Live::Polite)
                        .aria_label(reason),
                )
            });
        vec![
            stacked_row(
                t,
                &setting!(
                    Ai,
                    "ai-cli-program",
                    "settings-ai-cli-program",
                    keywords = ["cli", "executable", "path"],
                    target_id = |_| "ai-on".into()
                )
                .label(),
                "",
                program,
            ),
            stacked_row(t, &t!("settings-ai-model"), &detail, select),
            div()
                .px(dp(16.))
                .py(dp(12.))
                .child(
                    meta(note.clone(), t.text3)
                        .id("ai-cli-note")
                        .role(Role::Label)
                        .aria_label(note),
                )
                .into_any_element(),
        ]
    }

    fn ai_try_group(&mut self, t: &Theme, cx: &mut Context<Self>) -> AnyElement {
        let running = matches!(self.ai.trying, Some(Trying::Running(_)));
        // What came of it, and its words for a screen reader: said as it changes, an
        // error as an alert.
        let said = match &self.ai.trying {
            None => None,
            Some(Trying::Running(_)) => Some((
                Role::Status,
                t!("settings-ai-try-running"),
                crate::ui::ai_working(t, meta(t!("settings-ai-try-running"), t.text3))
                    .into_any_element(),
            )),
            Some(Trying::Worked(text)) => {
                let worked = t!("settings-ai-try-worked", answer = text.clone());
                Some((
                    Role::Status,
                    worked.clone(),
                    meta(worked, t.mint).into_any_element(),
                ))
            }
            // The limit is in this tab, just above: no button to it.
            Some(Trying::Cut) => Some((
                Role::Status,
                t!(
                    "ai-limit-reached",
                    limit = crate::i18n::number(u64::from(ai_settings::load().answer_limit()))
                ),
                limit_callout(t, None),
            )),
            Some(Trying::Failed(e)) => Some((
                Role::Alert,
                error_text(*e),
                crate::ui::error_callout(t, &error_text(*e), None),
            )),
        };
        group(
            t,
            None,
            vec![row(
                t,
                &setting!(
                    Ai,
                    "ai-try",
                    "settings-ai-try",
                    "settings-ai-try-detail",
                    keywords = ["test", "connection"],
                    target_id = |_| "ai-on".into()
                )
                .label(),
                &t!("settings-ai-try-detail"),
                button(
                    t,
                    ButtonKind::Secondary,
                    &t!("settings-ai-try-button"),
                    None,
                )
                .id("ai-try")
                .a11y_button(t!("settings-ai-try-button"))
                .aria_description(t!("settings-ai-try-detail"))
                .stop(self.stops.get("ai-try", cx), t)
                .press_soft()
                .aria_disabled(running)
                .when(running, |b| b.opacity(0.5))
                .on_click(cx.listener(|this, _, _, cx| this.ai_try(cx))),
            )]
            .into_iter()
            .chain(said.map(|(role, words, s)| {
                div()
                    .id("ai-try-said")
                    .role(role)
                    .when_some(crate::a11y::live_of(role), |d, live| d.aria_live(live))
                    .aria_label(words)
                    .px(dp(16.))
                    .py(dp(12.))
                    .child(s)
                    .into_any_element()
            }))
            .collect(),
        )
    }

    /// Fixes a tiny text through the provider, to show it answers.
    fn ai_try(&mut self, cx: &mut Context<Self>) {
        if matches!(self.ai.trying, Some(Trying::Running(_))) {
            return;
        }
        let settings = ai_settings::load();
        let job = Job {
            text: TRY_TEXT.into(),
            budget: settings.budget(),
            ..Default::default()
        };
        let mut running = ai::start(Action::FixGrammar, job, settings);
        let stop = StopOnDrop(running.cancel.clone());
        self.ai.trying = Some(Trying::Running(stop));
        cx.notify();
        cx.spawn(async move |this, cx| {
            use futures::StreamExt as _;
            let mut text = String::new();
            let mut outcome = Trying::Failed(AiError::BadAnswer);
            while let Some(update) = running.updates.next().await {
                match update {
                    Update::Voice(_) => {}
                    Update::Text(t) => text.push_str(&t),
                    Update::Done => {
                        outcome = Trying::Worked(prompt::tidy(&text));
                        break;
                    }
                    Update::Cut => {
                        outcome = Trying::Cut;
                        break;
                    }
                    Update::Failed(e) => {
                        outcome = Trying::Failed(e);
                        break;
                    }
                }
            }
            this.update(cx, |this, cx| {
                if matches!(this.ai.trying, Some(Trying::Running(_))) {
                    this.ai.trying = Some(outcome);
                    cx.notify();
                }
            })
            .ok();
        })
        .detach();
    }

    /// What writing help is and where mail goes, under the tab.
    fn ai_facts(&self, t: &Theme) -> AnyElement {
        let title = t!("settings-ai-facts");
        group(
            t,
            Some(&title),
            [
                t!("settings-ai-fact-server"),
                t!("settings-ai-fact-review"),
                t!("settings-ai-fact-tools"),
            ]
            .into_iter()
            .enumerate()
            .map(|(i, fact)| {
                div()
                    .id(("ai-fact", i))
                    .role(Role::Label)
                    .aria_label(fact.clone())
                    .px(dp(16.))
                    .py(dp(12.))
                    .child(meta(fact, t.text2))
                    .into_any_element()
            })
            .collect(),
        )
    }
}

/// Where a provider's requests go, by name: the company, or the service's host.
pub(crate) fn where_to(settings: &ai_settings::Settings) -> String {
    match settings.provider {
        Provider::Anthropic | Provider::ClaudeCode => "Anthropic".into(),
        Provider::OpenAi | Provider::Codex => "OpenAI".into(),
        Provider::Gemini | Provider::Antigravity => "Google".into(),
        Provider::Custom => http::endpoint(&settings.custom_base)
            .ok()
            .and_then(|u| u.host_str().map(str::to_string))
            .unwrap_or_else(|| t!("ai-provider-custom").to_string()),
        Provider::Local => t!("ai-provider-local").to_string(),
    }
}

/// Claude Code's model aliases (`claude --help`): each the latest of its kind.
const CLAUDE_ALIASES: [&str; 4] = ["fable", "opus", "sonnet", "haiku"];

/// An alias as shown: "Sonnet". Model names aren't translated.
fn alias_name(alias: &str) -> String {
    let mut chars = alias.chars();
    chars
        .next()
        .map(|c| c.to_uppercase().chain(chars).collect())
        .unwrap_or_default()
}

/// Why the models couldn't be listed, in the provider's terms.
fn models_failed(error: AiError, provider: Provider) -> SharedString {
    match (error, provider) {
        (AiError::Unreachable, Provider::Local) => t!("settings-ai-models-no-runtime"),
        (AiError::NotSetUp, _) if provider.takes_key() => t!("settings-ai-models-no-key"),
        (AiError::Unauthorized, _) => t!("settings-ai-models-refused"),
        (e, _) => error_text(e),
    }
}

/// A Select that can't be opened, saying why (loading, or what's missing).
fn greyed_select(t: &Theme, text: SharedString) -> AnyElement {
    div()
        // The model's list, for a screen reader, with why there is nothing in it as its value.
        .id("ai-model-greyed")
        .role(Role::ComboBox)
        .aria_label(t!("settings-ai-model"))
        .aria_value(text.clone())
        .flex()
        .flex_shrink(1.)
        .min_w(dp(0.))
        .items_center()
        .gap(dp(8.))
        .min_h(dp(30.))
        .py(dp(5.))
        .pl(dp(12.))
        .pr(dp(10.))
        .rounded(dp(8.))
        .bg(t.hover)
        .border_1()
        .border_color(t.border)
        .opacity(0.7)
        .text_size(dp(12.5))
        .font_weight(FontWeight::MEDIUM)
        .text_color(t.text3)
        .child(div().min_w(dp(0.)).truncate().child(text))
        .child(div().flex_none().child(icon("down", 14., t.text3)))
        .into_any_element()
}

/// A text field's frame, as Settings' other fields have it.
fn field_box(t: &Theme, invalid: bool) -> Div {
    div()
        .relative()
        .flex()
        .items_center()
        .h(dp(34.))
        .px(dp(12.))
        .rounded(dp(9.))
        .bg(t.hover)
        .border_1()
        .border_color(if invalid {
            t.rose.opacity(0.4)
        } else {
            t.border
        })
}

#[cfg(test)]
mod tests {
    use super::*;

    const ERRORS: [AiError; 14] = [
        AiError::NotSetUp,
        AiError::BadEndpoint,
        AiError::Unreachable,
        AiError::Unauthorized,
        AiError::RateLimited,
        AiError::NoSuchModel,
        AiError::TooLong,
        AiError::Provider,
        AiError::BadAnswer,
        AiError::CliMissing,
        AiError::CliSignedOut,
        AiError::ToolRefused,
        AiError::TimedOut,
        AiError::Cancelled,
    ];

    fn with(provider: Provider, custom_base: &str) -> ai_settings::Settings {
        ai_settings::Settings {
            provider,
            custom_base: custom_base.into(),
            ..Default::default()
        }
    }

    #[test]
    fn the_text_says_which_company_or_host_gets_the_request() {
        for (provider, to) in [
            (Provider::Anthropic, "Anthropic"),
            (Provider::ClaudeCode, "Anthropic"),
            (Provider::OpenAi, "OpenAI"),
            (Provider::Codex, "OpenAI"),
            (Provider::Gemini, "Google"),
        ] {
            assert_eq!(where_to(&with(provider, "")), to, "{provider:?}");
        }
        let custom = with(Provider::Custom, "https://openrouter.ai/api/v1");
        assert_eq!(where_to(&custom), "openrouter.ai");
        let unreadable = with(Provider::Custom, "not an address");
        assert_eq!(where_to(&unreadable), t!("ai-provider-custom").to_string());
        let local = with(Provider::Local, "");
        assert_eq!(where_to(&local), t!("ai-provider-local").to_string());
    }

    #[test]
    fn each_provider_has_a_name_of_its_own() {
        let names: std::collections::BTreeSet<_> =
            Provider::ALL.into_iter().map(provider_name).collect();
        assert_eq!(names.len(), Provider::ALL.len(), "{names:?}");
    }

    #[test]
    fn every_ai_error_has_its_words_in_english() {
        for error in ERRORS {
            let key = error.message_key();
            assert!(
                crate::i18n::lookup_in(crate::i18n::Language::English, key).is_some(),
                "no English for {key}"
            );
            assert_ne!(error_text(error).as_ref(), key, "{error:?} shows its key");
        }
    }

    #[test]
    fn a_failed_model_list_says_why_in_the_providers_terms() {
        let local = models_failed(AiError::Unreachable, Provider::Local);
        assert_eq!(local, t!("settings-ai-models-no-runtime"));
        let away = models_failed(AiError::Unreachable, Provider::OpenAi);
        assert_eq!(away, error_text(AiError::Unreachable));
        let no_key = models_failed(AiError::NotSetUp, Provider::Anthropic);
        assert_eq!(no_key, t!("settings-ai-models-no-key"));
        let no_model = models_failed(AiError::NotSetUp, Provider::Local);
        assert_eq!(no_model, error_text(AiError::NotSetUp));
        for provider in Provider::ALL {
            let refused = models_failed(AiError::Unauthorized, provider);
            assert_eq!(refused, t!("settings-ai-models-refused"), "{provider:?}");
        }
    }

    #[test]
    fn an_alias_is_shown_with_a_capital() {
        assert_eq!(alias_name("sonnet"), "Sonnet");
        assert_eq!(alias_name(""), "");
    }
}

/// Settings › AI with a service on this machine (`ai::loopback`) as the custom provider.
#[cfg(test)]
mod window_tests {
    use super::*;
    use crate::ai::loopback::{Answer, Loopback};
    use crate::app::app_tests::signed_in;
    use gpui::{VisualTestContext, WindowHandle};
    use nimbra_core::testing::Fake;

    /// Writing help on, through `server` as a custom service. The settings are the
    /// process's: turned on once the app is open (`OneApp`), and off again when the test
    /// ends, passed or not, before another test opens it.
    struct CustomAi;

    impl CustomAi {
        fn on(server: &Loopback) -> Self {
            ai_settings::change(|s| {
                *s = ai_settings::Settings {
                    on: true,
                    provider: Provider::Custom,
                    custom_base: server.base.clone(),
                    ..Default::default()
                }
            });
            Self
        }
    }

    impl Drop for CustomAi {
        fn drop(&mut self) {
            ai_settings::change(|s| *s = Default::default());
        }
    }

    fn settings_on_ai(
        nimbra: &Entity<Nimbra>,
        cx: &mut VisualTestContext,
    ) -> WindowHandle<SettingsWindow> {
        nimbra.update(cx, |nimbra, cx| {
            nimbra.open_settings_on(Some(Tab::Ai), None, cx)
        });
        cx.run_until_parked();
        nimbra
            .read_with(cx, |nimbra, _| nimbra.settings_window)
            .expect("the Settings window opens")
    }

    fn in_settings<R>(
        settings: WindowHandle<SettingsWindow>,
        cx: &mut VisualTestContext,
        f: impl FnOnce(&mut SettingsWindow, &mut Context<SettingsWindow>) -> R,
    ) -> R {
        let r = settings
            .update(cx, |settings, _, cx| f(settings, cx))
            .expect("the Settings window is open");
        cx.run_until_parked();
        r
    }

    fn saved_key() -> Option<String> {
        ai_settings::key(Provider::Custom)
            .expect("the keys' store")
            .map(|key| key.expose().to_string())
    }

    #[test]
    fn a_key_typed_is_kept_and_forget_removes_it() {
        let server = Loopback::start(|_| Answer::Json(r#"{"data":[]}"#.into()));
        let mut app = gpui::TestAppContext::single();
        let (_one, nimbra, cx) = signed_in(&mut app, Fake::new("me@example.com"));
        let _ai = CustomAi::on(&server);
        let settings = settings_on_ai(&nimbra, cx);
        in_settings(settings, cx, |settings, cx| {
            assert_eq!(settings.ai.filled_for, Some(Provider::Custom));
            settings
                .ai
                .key
                .update(cx, |input, cx| input.set("sk-test".into(), 0, cx));
            settings.ai_save_key(cx);
        });
        assert_eq!(saved_key().as_deref(), Some("sk-test"));
        assert!(ai_settings::load().keys.contains(&Provider::Custom));
        let field = in_settings(settings, cx, |settings, cx| settings.ai.key.read(cx).text());
        assert_eq!(field, "", "a saved key is never shown again");
        in_settings(settings, cx, |settings, cx| settings.ai_forget_key(cx));
        assert_eq!(saved_key(), None);
        assert!(!ai_settings::load().keys.contains(&Provider::Custom));
    }

    #[test]
    fn the_models_listed_are_offered_and_the_cheapest_is_used_until_one_is_chosen() {
        let list = r#"{"data":[
            {"id":"dear","pricing":{"prompt":"0.01","completion":"0.01"}},
            {"id":"cheap","pricing":{"prompt":"0.001","completion":"0.001"}}
        ]}"#;
        let server = Loopback::start(move |_| Answer::Json(list.into()));
        let mut app = gpui::TestAppContext::single();
        let (_one, nimbra, cx) = signed_in(&mut app, Fake::new("me@example.com"));
        let _ai = CustomAi::on(&server);
        let settings = settings_on_ai(&nimbra, cx);
        in_settings(settings, cx, |settings, cx| settings.ai_list_models(cx));
        let offered = in_settings(settings, cx, |settings, _| settings.ai.models.clone());
        let ids = vec!["cheap".to_string(), "dear".to_string()];
        assert_eq!(offered, Some((Provider::Custom, Ok(ids))));
        assert_eq!(ai_settings::load().custom_model, "cheap");
        assert!(
            server
                .asked()
                .iter()
                .all(|asked| asked.path == "/v1/models")
        );
    }
}

#[cfg(test)]
pub(crate) mod a11y_tests {
    //! What a screen reader is told about Settings › AI (and, through `open_on`, the other
    //! panes this agent's files draw).
    use super::*;
    use crate::app::a11y_tests::{A11yTree, redraw, screen_reader_on};
    use crate::app::app_tests::{OneApp, launched_with, server_with};
    use gpui::VisualTestContext;

    /// The app on one account, its Settings window open on `tab` with a screen reader
    /// connected: the app (hold it) and the window's own context.
    pub(crate) fn open_on(
        app: &mut gpui::TestAppContext,
        tab: Tab,
    ) -> (
        OneApp,
        gpui::WindowHandle<SettingsWindow>,
        VisualTestContext,
    ) {
        let (one, _ids, nimbra, cx) = launched_with(app, &[server_with("me@example.com", "t1")]);
        cx.simulate_keystrokes("secondary-,");
        cx.run_until_parked();
        let settings = nimbra
            .read_with(cx, |n, _| n.settings_window)
            .expect("the Settings window opens");
        let mut scx = VisualTestContext::from_window(settings.into(), &cx.cx);
        screen_reader_on(&mut scx);
        settings
            .update(&mut scx, |s, _, cx| {
                s.show(tab, None, cx);
                cx.notify();
            })
            .expect("the Settings window is open");
        redraw(&mut scx);
        (one, settings, scx)
    }

    #[test]
    fn ai_off_is_a_named_switch_with_the_facts_read_as_text() {
        let mut app = gpui::TestAppContext::single();
        let (_one, _settings, mut scx) = open_on(&mut app, Tab::Ai);
        let tree = A11yTree::of(&mut scx);
        let on = tree.expect("Switch", &t!("settings-ai-on"));
        assert_eq!(on.toggled(), Some("False"));
        assert_eq!(on.description(), Some(t!("settings-ai-on-detail").as_ref()));
        assert!(on.actions().contains(&"Click"));
        for fact in [
            "settings-ai-fact-server",
            "settings-ai-fact-review",
            "settings-ai-fact-tools",
        ] {
            tree.expect("Label", &crate::i18n::lookup(fact, None));
        }
    }
}
