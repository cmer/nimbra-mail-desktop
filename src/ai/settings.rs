//! What the user chose: whether AI is on, which provider, which model. A small JSON file in
//! the data folder (`ai.json`), never with a key in it. API keys live in the encrypted store
//! (`Store::open_shared("ai")`, its key in the system keychain), read and written only off
//! the main thread.

use std::path::PathBuf;
use std::sync::{Arc, Mutex, PoisonError, RwLock};
use std::time::Duration;

use nimbra_core::store::Store;
use serde::{Deserialize, Serialize};

use super::actions::Action;
use super::cheapest::{self, Listed};
use super::http;
use super::model::{AiError, Model};
use super::providers::Key;
use super::providers::anthropic::{self, Anthropic};
use super::providers::antigravity::{self, Antigravity};
use super::providers::claude_cli::{self, ClaudeCli};
use super::providers::codex_cli::{self, CodexCli};
use super::providers::openai_compat::{self, OpenAiCompat};

const FILE: &str = "ai.json";

/// What keeps writing help from working, while it's on: until it's fixed, none of it shows
/// in the mail (Settings › AI says what).
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Missing {
    /// No model chosen (nothing running yet, for a local runtime).
    Model,
    /// No API key saved.
    Key,
    /// The CLI isn't installed where Nimbra looks.
    Program,
    /// The address isn't one Nimbra will talk to.
    Address,
}

impl Missing {
    /// The key of the warning shown for it on Settings › AI.
    pub fn message_key(self) -> &'static str {
        match self {
            Missing::Model => "settings-ai-missing-model",
            Missing::Key => "settings-ai-missing-key",
            Missing::Program => "settings-ai-missing-program",
            Missing::Address => "settings-ai-missing-address",
        }
    }
}
pub const OLLAMA: &str = "http://localhost:11434/v1";
pub const LM_STUDIO: &str = "http://localhost:1234/v1";
pub const OPENAI: &str = "https://api.openai.com/v1";
/// Google's OpenAI-compatible address for the Gemini API.
pub const GEMINI: &str = "https://generativelanguage.googleapis.com/v1beta/openai";

/// The answer length limits offered in Settings › AI, in tokens.
pub const LIMITS: [u32; 4] = [5_000, 10_000, 20_000, 50_000];
/// The limit until the user picks another: room for a thinking model to think (its
/// thinking counts against it) and still write a long email.
pub const DEFAULT_LIMIT: u32 = 10_000;

/// Where requests go.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "kebab-case")]
pub enum Provider {
    /// A model on this machine: Ollama, LM Studio, llama.cpp, Jan (OpenAI-compatible).
    #[default]
    Local,
    /// Anthropic's API, with the user's key.
    Anthropic,
    /// OpenAI's API, with the user's key.
    OpenAi,
    /// Google's Gemini API, with the user's key (through its OpenAI-compatible address).
    Gemini,
    /// Any other OpenAI-compatible service, with a key (OpenRouter, a work gateway).
    Custom,
    /// The user's installed Claude Code, on their own Claude plan.
    ClaudeCode,
    /// The user's installed Codex CLI, on their own ChatGPT plan or key.
    Codex,
    /// The user's installed Antigravity CLI (Google's), on their own Google account or key.
    Antigravity,
}

impl Provider {
    pub const ALL: [Provider; 8] = [
        Provider::Local,
        Provider::Anthropic,
        Provider::OpenAi,
        Provider::Gemini,
        Provider::Custom,
        Provider::ClaudeCode,
        Provider::Codex,
        Provider::Antigravity,
    ];

    /// The id for its message keys (`ai-provider-local`).
    pub fn id(self) -> &'static str {
        match self {
            Provider::Local => "local",
            Provider::Anthropic => "anthropic",
            Provider::OpenAi => "openai",
            Provider::Gemini => "gemini",
            Provider::Custom => "custom",
            Provider::ClaudeCode => "claude-code",
            Provider::Codex => "codex",
            Provider::Antigravity => "antigravity",
        }
    }

    pub fn takes_key(self) -> bool {
        matches!(
            self,
            Provider::Anthropic | Provider::OpenAi | Provider::Gemini | Provider::Custom
        )
    }

    pub fn is_cli(self) -> bool {
        matches!(
            self,
            Provider::ClaudeCode | Provider::Codex | Provider::Antigravity
        )
    }
}

#[derive(Clone, Debug, PartialEq, Serialize, Deserialize)]
#[serde(default)]
pub struct Settings {
    /// Off until the user turns it on.
    pub on: bool,
    pub provider: Provider,
    /// The local runtime's address (`OLLAMA`, `LM_STUDIO`, or another on this machine).
    pub local_base: String,
    pub local_model: String,
    pub anthropic_model: String,
    pub openai_model: String,
    pub gemini_model: String,
    pub custom_base: String,
    pub custom_model: String,
    /// Empty: the CLI's default model.
    pub claude_model: String,
    pub codex_model: String,
    /// Empty: the model the user's Antigravity has chosen.
    pub antigravity_model: String,
    /// Where the CLIs are, when the user set it; otherwise they are looked for.
    pub claude_path: Option<PathBuf>,
    pub codex_path: Option<PathBuf>,
    pub antigravity_path: Option<PathBuf>,
    /// The providers with an API key saved: only whether there is one, never the key, so
    /// menus can tell without the keychain.
    pub keys: Vec<Provider>,
    /// The providers whose model the user chose themselves. The others get the cheapest
    /// (`cheapest.rs`), picked again when their list changes.
    pub picked: Vec<Provider>,
    /// The providers whose "your mail goes to …" notice the user has accepted.
    pub acknowledged: Vec<Provider>,
    /// The providers whose notice the user has accepted with Write like me on, which says
    /// that emails they sent go too (`voice`). This computer's own, as `acknowledged` is.
    pub voice_acknowledged: Vec<Provider>,
    /// The language last translated into, offered first next time.
    pub last_language: String,
    /// The longest answer a model may give, in tokens, its thinking included
    /// (`answer_limit`).
    pub limit: u32,
    /// Whether what is written should sound like the user: a few emails they sent go with
    /// the request (`voice.rs`).
    pub voice: bool,
}

impl Default for Settings {
    fn default() -> Self {
        Self {
            on: false,
            provider: Provider::Local,
            local_base: OLLAMA.into(),
            local_model: String::new(),
            anthropic_model: String::new(),
            openai_model: String::new(),
            gemini_model: String::new(),
            custom_base: String::new(),
            custom_model: String::new(),
            claude_model: String::new(),
            codex_model: String::new(),
            antigravity_model: String::new(),
            claude_path: None,
            codex_path: None,
            antigravity_path: None,
            keys: Vec::new(),
            picked: Vec::new(),
            acknowledged: Vec::new(),
            voice_acknowledged: Vec::new(),
            last_language: String::new(),
            limit: DEFAULT_LIMIT,
            voice: false,
        }
    }
}

impl Settings {
    /// What a settings backup carries: the choices, without this computer's own parts
    /// (where its CLIs are, which keys it has saved, the notices accepted on it).
    pub fn for_backup(&self) -> Settings {
        Settings {
            claude_path: None,
            codex_path: None,
            antigravity_path: None,
            keys: Vec::new(),
            acknowledged: Vec::new(),
            voice_acknowledged: Vec::new(),
            ..self.clone()
        }
    }

    /// These choices, from a backup, over the settings `here`: this computer keeps its own
    /// parts, so mail goes to a provider off this machine only once its notice is accepted
    /// here (and Local is held to this machine as ever, by `model`).
    pub fn restored_over(self, here: &Settings) -> Settings {
        Settings {
            claude_path: here.claude_path.clone(),
            codex_path: here.codex_path.clone(),
            antigravity_path: here.antigravity_path.clone(),
            keys: here.keys.clone(),
            acknowledged: here.acknowledged.clone(),
            voice_acknowledged: here.voice_acknowledged.clone(),
            ..self
        }
    }

    /// Whether requests stay on this machine.
    pub fn stays_local(&self) -> bool {
        match self.provider {
            Provider::Local => true,
            Provider::Custom => http::endpoint(&self.custom_base)
                .map(|u| http::is_local(&u))
                .unwrap_or(false),
            _ => false,
        }
    }

    /// Whether the chosen provider's data notice still has to be shown before a request.
    pub fn needs_notice(&self) -> bool {
        !self.stays_local() && !self.acknowledged.contains(&self.provider)
    }

    /// Whether `action` sends the user's own emails too (Write like me), to a provider off
    /// this machine whose notice hasn't said so yet.
    pub fn needs_voice_notice(&self, action: &Action) -> bool {
        self.voice
            && action.writes_as_the_user()
            && !self.stays_local()
            && !self.voice_acknowledged.contains(&self.provider)
    }

    /// Whether a notice has to be shown before `action` runs.
    pub fn needs_notice_for(&self, action: &Action) -> bool {
        self.needs_notice() || self.needs_voice_notice(action)
    }

    /// Whether the notice before `action` says the user's own emails go too.
    pub fn notice_says_voice(&self, action: &Action) -> bool {
        self.voice && action.writes_as_the_user()
    }

    /// The notice before `action` was accepted: the provider is agreed to, and with the
    /// user's own emails when it said so.
    pub fn accept_notice(&mut self, action: &Action) {
        let provider = self.provider;
        if !self.acknowledged.contains(&provider) {
            self.acknowledged.push(provider);
        }
        if self.notice_says_voice(action) && !self.voice_acknowledged.contains(&provider) {
            self.voice_acknowledged.push(provider);
        }
    }

    /// What keeps the chosen provider from working, if anything. Cheap: no network, no
    /// keychain; a CLI's lookup is remembered for a little while.
    pub fn missing(&self) -> Option<Missing> {
        let model = self.model_name().trim().is_empty();
        match self.provider {
            Provider::Local => match http::endpoint(&self.local_base) {
                Ok(url) if http::is_local(&url) => model.then_some(Missing::Model),
                _ => Some(Missing::Address),
            },
            Provider::Custom => match http::endpoint(&self.custom_base) {
                Ok(_) => model.then_some(Missing::Model),
                Err(_) => Some(Missing::Address),
            },
            Provider::Anthropic | Provider::OpenAi | Provider::Gemini => {
                if !self.keys.contains(&self.provider) {
                    Some(Missing::Key)
                } else {
                    model.then_some(Missing::Model)
                }
            }
            Provider::ClaudeCode | Provider::Codex | Provider::Antigravity => {
                (!cli_found(self.provider, self.cli_path())).then_some(Missing::Program)
            }
        }
    }

    /// Whether writing help is on and can answer: only then does any of it show.
    pub fn ready(&self) -> bool {
        self.on && self.missing().is_none()
    }

    fn cli_path(&self) -> Option<PathBuf> {
        match self.provider {
            Provider::ClaudeCode => self.claude_path.clone(),
            Provider::Codex => self.codex_path.clone(),
            Provider::Antigravity => self.antigravity_path.clone(),
            _ => None,
        }
    }

    /// Records whether `provider` has a key saved.
    pub fn set_has_key(&mut self, provider: Provider, has: bool) {
        self.keys.retain(|p| *p != provider);
        if has {
            self.keys.push(provider);
        }
    }

    /// Sets `provider`'s model, without saying the user chose it.
    pub fn set_model(&mut self, provider: Provider, model: String) {
        match provider {
            Provider::Local => self.local_model = model,
            Provider::Anthropic => self.anthropic_model = model,
            Provider::OpenAi => self.openai_model = model,
            Provider::Gemini => self.gemini_model = model,
            Provider::Custom => self.custom_model = model,
            Provider::ClaudeCode => self.claude_model = model,
            Provider::Codex => self.codex_model = model,
            Provider::Antigravity => self.antigravity_model = model,
        }
    }

    /// The user chose `provider`'s model: it's kept from now on.
    pub fn choose_model(&mut self, provider: Provider, model: String) {
        self.set_model(provider, model);
        if !self.picked.contains(&provider) {
            self.picked.push(provider);
        }
    }

    /// Switches to `provider`; a CLI the user hasn't chosen a model for starts on its
    /// cheapest.
    pub fn switch_to(&mut self, provider: Provider) {
        self.provider = provider;
        if !self.picked.contains(&provider)
            && let Some(model) = cheapest::cli_default(provider)
        {
            self.set_model(provider, model.to_string());
        }
    }

    /// With `provider`'s list in hand: the cheapest, unless the user chose one, or the
    /// one it has is still listed. Whether it changed.
    pub fn pick_cheapest(&mut self, provider: Provider, listed: &[Listed]) -> bool {
        if self.picked.contains(&provider) {
            return false;
        }
        let current = {
            let mut probe = self.clone();
            probe.provider = provider;
            probe.model_name().to_string()
        };
        if !current.is_empty() && listed.iter().any(|m| m.id == current) {
            return false;
        }
        match cheapest::pick(provider, listed) {
            Some(model) if model != current => {
                self.set_model(provider, model);
                true
            }
            _ => false,
        }
    }

    /// The model name in use, for showing beside an answer.
    pub fn model_name(&self) -> &str {
        match self.provider {
            Provider::Local => &self.local_model,
            Provider::Anthropic => &self.anthropic_model,
            Provider::OpenAi => &self.openai_model,
            Provider::Gemini => &self.gemini_model,
            Provider::Custom => &self.custom_model,
            Provider::ClaudeCode => &self.claude_model,
            Provider::Codex => &self.codex_model,
            Provider::Antigravity => &self.antigravity_model,
        }
    }

    /// The longest answer to ask for, in tokens: the limit chosen, or the default for one
    /// that isn't offered (a file from another version, or edited by hand).
    pub fn answer_limit(&self) -> u32 {
        if LIMITS.contains(&self.limit) {
            self.limit
        } else {
            DEFAULT_LIMIT
        }
    }

    /// How much of a thread to send, in characters. Small local models have short
    /// contexts and slow prompt reading.
    pub fn budget(&self) -> usize {
        if self.stays_local() { 24_000 } else { 100_000 }
    }

    /// The model to send a request to. Blocking: reads the key from the store.
    pub fn model(&self) -> Result<Box<dyn Model>, AiError> {
        if !self.on {
            return Err(AiError::NotSetUp);
        }
        let need = |text: &str| {
            if text.trim().is_empty() {
                Err(AiError::NotSetUp)
            } else {
                Ok(text.trim().to_string())
            }
        };
        Ok(match self.provider {
            Provider::Local => {
                let base = http::endpoint(&self.local_base)?;
                if !http::is_local(&base) {
                    return Err(AiError::BadEndpoint);
                }
                Box::new(OpenAiCompat {
                    base,
                    model: need(&self.local_model)?,
                    key: None,
                })
            }
            Provider::Anthropic => Box::new(Anthropic {
                base: http::endpoint(anthropic::BASE)?,
                model: need(&self.anthropic_model)?,
                key: key(Provider::Anthropic)?.ok_or(AiError::NotSetUp)?,
            }),
            Provider::OpenAi => Box::new(OpenAiCompat {
                base: http::endpoint(OPENAI)?,
                model: need(&self.openai_model)?,
                key: Some(key(Provider::OpenAi)?.ok_or(AiError::NotSetUp)?),
            }),
            Provider::Gemini => Box::new(OpenAiCompat {
                base: http::endpoint(GEMINI)?,
                model: need(&self.gemini_model)?,
                key: Some(key(Provider::Gemini)?.ok_or(AiError::NotSetUp)?),
            }),
            Provider::Custom => Box::new(OpenAiCompat {
                base: http::endpoint(&self.custom_base)?,
                model: need(&self.custom_model)?,
                key: key(Provider::Custom)?,
            }),
            Provider::ClaudeCode => Box::new(ClaudeCli {
                program: claude_cli::find(self.claude_path.as_deref())
                    .ok_or(AiError::CliMissing)?,
                model: self.claude_model.clone(),
            }),
            Provider::Codex => Box::new(CodexCli {
                program: codex_cli::find(self.codex_path.as_deref()).ok_or(AiError::CliMissing)?,
                model: self.codex_model.clone(),
            }),
            Provider::Antigravity => Box::new(Antigravity {
                program: antigravity::find(self.antigravity_path.as_deref())
                    .ok_or(AiError::CliMissing)?,
                model: self.antigravity_model.clone(),
                folder: antigravity::folder(),
            }),
        })
    }

    /// The models the chosen provider offers, for the picker. Blocking (network, store).
    pub fn models(&self) -> Result<Vec<Listed>, AiError> {
        match self.provider {
            Provider::Local => openai_compat::models(&http::endpoint(&self.local_base)?, None),
            Provider::Anthropic => anthropic::models(
                &http::endpoint(anthropic::BASE)?,
                &key(Provider::Anthropic)?.ok_or(AiError::NotSetUp)?,
            ),
            Provider::OpenAi => openai_compat::models(
                &http::endpoint(OPENAI)?,
                Some(&key(Provider::OpenAi)?.ok_or(AiError::NotSetUp)?),
            ),
            Provider::Gemini => openai_compat::models(
                &http::endpoint(GEMINI)?,
                Some(&key(Provider::Gemini)?.ok_or(AiError::NotSetUp)?),
            ),
            Provider::Custom => openai_compat::models(
                &http::endpoint(&self.custom_base)?,
                key(Provider::Custom)?.as_ref(),
            ),
            Provider::ClaudeCode | Provider::Codex => Ok(Vec::new()),
            Provider::Antigravity => {
                let program = antigravity::find(self.antigravity_path.as_deref())
                    .ok_or(AiError::CliMissing)?;
                Ok(
                    antigravity::models(&program, antigravity::folder().as_deref())?
                        .iter()
                        .map(|id| Listed::named(id))
                        .collect(),
                )
            }
        }
    }
}

/// The settings as last read or saved.
fn current() -> &'static RwLock<Option<Settings>> {
    static CURRENT: RwLock<Option<Settings>> = RwLock::new(None);
    &CURRENT
}

/// The settings. Reads a small file the first time: fine on any thread.
pub fn load() -> Settings {
    if let Some(s) = current()
        .read()
        .unwrap_or_else(PoisonError::into_inner)
        .clone()
    {
        return s;
    }
    let settings: Settings = crate::folders::data_file(FILE)
        .and_then(|path| std::fs::read(path).ok())
        .and_then(|bytes| serde_json::from_slice(&bytes).ok())
        .unwrap_or_default();
    *current().write().unwrap_or_else(PoisonError::into_inner) = Some(settings.clone());
    settings
}

/// Changes the settings and saves them (written atomically).
pub fn change(edit: impl FnOnce(&mut Settings)) -> Settings {
    let mut settings = load();
    edit(&mut settings);
    *current().write().unwrap_or_else(PoisonError::into_inner) = Some(settings.clone());
    if let Err(e) = save(&settings) {
        eprintln!("nimbra: could not save the AI settings ({e})");
    }
    settings
}

fn save(settings: &Settings) -> std::io::Result<()> {
    if cfg!(test) {
        return Ok(());
    }
    let path =
        crate::folders::data_file(FILE).ok_or_else(|| std::io::Error::other("no data folder"))?;
    crate::folders::write_whole(&path, &serde_json::to_vec_pretty(settings)?)
}

/// The store keys are kept in, opened once. Blocking (the keychain may ask): never on the
/// main thread.
fn store() -> Result<Arc<Store>, AiError> {
    let mut opened = opened_store()
        .lock()
        .unwrap_or_else(PoisonError::into_inner);
    if let Some(store) = &*opened {
        return Ok(store.clone());
    }
    let store = Arc::new(Store::open_shared("ai").map_err(|_| AiError::NotSetUp)?);
    *opened = Some(store.clone());
    Ok(store)
}

/// The store once opened. Held while opening, so it is opened once.
fn opened_store() -> &'static Mutex<Option<Arc<Store>>> {
    static OPENED: Mutex<Option<Arc<Store>>> = Mutex::new(None);
    &OPENED
}

/// Lets go of the opened store, for the tests that empty its folder: the next use opens it
/// again, making its folder anew.
#[cfg(test)]
pub fn forget_store() {
    *opened_store()
        .lock()
        .unwrap_or_else(PoisonError::into_inner) = None;
}

fn key_record(provider: Provider) -> String {
    format!("key-{}", provider.id())
}

/// The provider's API key, if one was saved. Blocking.
pub fn key(provider: Provider) -> Result<Option<Key>, AiError> {
    if !provider.takes_key() {
        return Ok(None);
    }
    Ok(store()?
        .load::<Key>(&key_record(provider))
        .filter(|k| !k.is_empty()))
}

/// Saves (or, empty, forgets) the provider's API key. Blocking.
pub fn set_key(provider: Provider, key: &Key) -> Result<(), AiError> {
    if !provider.takes_key() {
        return Ok(());
    }
    store()?
        .save(&key_record(provider), key)
        .map_err(|_| AiError::Provider)?;
    let has = !key.is_empty();
    if load().keys.contains(&provider) != has {
        change(|s| s.set_has_key(provider, has));
    }
    Ok(())
}

/// Whether the CLI for `provider` is installed where Nimbra looks. Remembered for a few
/// seconds: menus and the composer's toolbar ask while they draw.
fn cli_found(provider: Provider, set_by_user: Option<PathBuf>) -> bool {
    use std::collections::HashMap;
    use std::time::Instant;
    type Seen = HashMap<(Provider, Option<PathBuf>), (Instant, bool)>;
    static SEEN: Mutex<Option<Seen>> = Mutex::new(None);
    const FRESH: Duration = Duration::from_secs(10);
    let mut seen = SEEN.lock().unwrap_or_else(PoisonError::into_inner);
    let seen = seen.get_or_insert_with(HashMap::new);
    let at = (provider, set_by_user);
    if let Some((when, found)) = seen.get(&at)
        && when.elapsed() < FRESH
    {
        return *found;
    }
    let found = match provider {
        Provider::ClaudeCode => claude_cli::find(at.1.as_deref()).is_some(),
        Provider::Codex => codex_cli::find(at.1.as_deref()).is_some(),
        Provider::Antigravity => antigravity::find(at.1.as_deref()).is_some(),
        _ => false,
    };
    seen.insert(at, (Instant::now(), found));
    found
}

/// Which local runtimes answer right now, by their address. Blocking, quick: each is
/// given a second.
pub fn detect_local() -> Vec<&'static str> {
    let agent = crate::http::agent(
        crate::http::settings()
            .max_redirects(0)
            .timeout_global(Some(Duration::from_secs(1)))
            .build(),
    );
    [OLLAMA, LM_STUDIO]
        .into_iter()
        .filter(|base| agent.get(&format!("{base}/models")).call().is_ok())
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn a_backup_keeps_the_choices_and_each_computer_its_own_parts() {
        let mine = Settings {
            on: true,
            provider: Provider::Anthropic,
            anthropic_model: "claude-x".into(),
            claude_path: Some("/opt/claude".into()),
            keys: vec![Provider::Anthropic],
            acknowledged: vec![Provider::Anthropic],
            limit: 20_000,
            ..Settings::default()
        };
        let file = mine.for_backup();
        assert_eq!(file.claude_path, None);
        assert!(file.keys.is_empty() && file.acknowledged.is_empty());
        let here = Settings {
            codex_path: Some("/usr/bin/codex".into()),
            keys: vec![Provider::OpenAi],
            ..Settings::default()
        };
        let read = file.restored_over(&here);
        assert!(read.on);
        assert_eq!(read.provider, Provider::Anthropic);
        assert_eq!(read.anthropic_model, "claude-x");
        assert_eq!(read.limit, 20_000);
        assert_eq!(read.codex_path, here.codex_path);
        assert_eq!(read.keys, here.keys);
        // Mail would go off this machine: its notice is asked for again here.
        assert!(read.acknowledged.is_empty());
        assert!(read.needs_notice());
    }

    #[test]
    fn off_by_default_and_local_first() {
        let s = Settings::default();
        assert!(!s.on);
        assert_eq!(s.provider, Provider::Local);
        assert!(s.stays_local());
        assert!(!s.needs_notice());
        assert_eq!(s.model().err(), Some(AiError::NotSetUp));
    }

    #[test]
    fn cloud_needs_the_notice_once() {
        let mut s = Settings {
            on: true,
            provider: Provider::Anthropic,
            ..Default::default()
        };
        assert!(s.needs_notice());
        s.acknowledged.push(Provider::Anthropic);
        assert!(!s.needs_notice());
    }

    #[test]
    fn write_like_me_asks_again_before_the_users_emails_go() {
        let mut s = Settings {
            on: true,
            provider: Provider::Anthropic,
            acknowledged: vec![Provider::Anthropic],
            ..Default::default()
        };
        let write = Action::Write {
            instruction: "yes".into(),
        };
        assert!(!s.needs_notice_for(&write));
        s.voice = true;
        // Accepted before the switch was on: it said nothing of the user's emails.
        assert!(s.needs_notice_for(&write) && s.notice_says_voice(&write));
        // A correction sends none of them.
        assert!(!s.needs_notice_for(&Action::FixGrammar));
        assert!(!s.notice_says_voice(&Action::FixGrammar));
        s.accept_notice(&write);
        assert!(!s.needs_notice_for(&write));
        assert_eq!(s.voice_acknowledged, [Provider::Anthropic]);
        // Another provider off this machine asks for both.
        s.provider = Provider::OpenAi;
        assert!(s.needs_notice() && s.needs_voice_notice(&write));
        s.accept_notice(&Action::FixGrammar);
        assert!(!s.needs_notice() && s.needs_voice_notice(&write));
        // On this machine nothing is asked.
        s.provider = Provider::Local;
        assert!(!s.needs_notice_for(&write));
        // A backup carries neither.
        let file = s.for_backup();
        assert!(file.voice_acknowledged.is_empty());
        let here = Settings {
            voice_acknowledged: vec![Provider::Codex],
            ..Default::default()
        };
        assert_eq!(
            file.restored_over(&here).voice_acknowledged,
            [Provider::Codex]
        );
    }

    #[test]
    fn local_must_be_local() {
        let s = Settings {
            on: true,
            local_base: "https://example.com/v1".into(),
            local_model: "m".into(),
            ..Default::default()
        };
        assert_eq!(s.model().err(), Some(AiError::BadEndpoint));
    }

    #[test]
    fn a_custom_endpoint_on_this_machine_is_local() {
        let s = Settings {
            provider: Provider::Custom,
            custom_base: "http://127.0.0.1:8080/v1".into(),
            ..Default::default()
        };
        assert!(s.stays_local());
        let remote = Settings {
            custom_base: "https://openrouter.ai/api/v1".into(),
            ..s
        };
        assert!(!remote.stays_local());
    }

    #[test]
    fn ready_only_when_it_can_answer() {
        let mut s = Settings {
            on: true,
            ..Default::default()
        };
        assert_eq!(s.missing(), Some(Missing::Model));
        s.local_model = "gemma4:e4b".into();
        assert!(s.ready());
        s.on = false;
        assert!(!s.ready(), "off is never ready");

        let mut cloud = Settings {
            on: true,
            provider: Provider::Anthropic,
            anthropic_model: "claude-haiku-5-5".into(),
            ..Default::default()
        };
        assert_eq!(cloud.missing(), Some(Missing::Key));
        cloud.set_has_key(Provider::Anthropic, true);
        assert!(cloud.ready());
        cloud.set_has_key(Provider::Anthropic, false);
        assert_eq!(cloud.missing(), Some(Missing::Key));

        let remote_local = Settings {
            on: true,
            local_base: "https://example.com/v1".into(),
            local_model: "m".into(),
            ..Default::default()
        };
        assert_eq!(remote_local.missing(), Some(Missing::Address));

        let cli = Settings {
            on: true,
            provider: Provider::Codex,
            codex_path: Some(PathBuf::from("/nowhere/codex")),
            ..Default::default()
        };
        assert_eq!(cli.missing(), Some(Missing::Program));
    }

    #[test]
    fn claude_code_starts_on_haiku_until_the_user_chooses() {
        let mut s = Settings::default();
        s.switch_to(Provider::ClaudeCode);
        assert_eq!(s.claude_model, "haiku");
        // The user picks Default (the CLI's own): it stays, switching back and forth.
        s.choose_model(Provider::ClaudeCode, String::new());
        s.switch_to(Provider::Local);
        s.switch_to(Provider::ClaudeCode);
        assert_eq!(s.claude_model, "");
    }

    #[test]
    fn the_cheapest_is_picked_until_the_user_chooses() {
        let listed: Vec<Listed> = ["claude-opus-5-5", "claude-sonnet-5-5", "claude-haiku-5-5"]
            .iter()
            .map(|id| Listed::named(id))
            .collect();
        let mut s = Settings::default();
        assert!(s.pick_cheapest(Provider::Anthropic, &listed));
        assert_eq!(s.anthropic_model, "claude-haiku-5-5");
        // Still listed: kept, not picked again.
        assert!(!s.pick_cheapest(Provider::Anthropic, &listed));
        // Chosen by the user: never replaced, even when it's gone from the list.
        s.choose_model(Provider::Anthropic, "claude-opus-4-1".into());
        assert!(!s.pick_cheapest(Provider::Anthropic, &listed));
        assert_eq!(s.anthropic_model, "claude-opus-4-1");
    }

    #[test]
    fn a_picked_model_that_left_the_list_is_replaced() {
        let mut s = Settings {
            local_model: "llama3.2:3b".into(),
            ..Default::default()
        };
        let listed = vec![Listed::named("qwen3.5:9b"), Listed::named("gemma4:e4b")];
        assert!(s.pick_cheapest(Provider::Local, &listed));
        assert_eq!(s.local_model, "gemma4:e4b");
    }

    #[test]
    fn the_limit_starts_at_ten_thousand_and_stays_one_offered() {
        // A file from before the limit existed gets the default.
        let old: Settings = serde_json::from_str(r#"{"on":true}"#).unwrap();
        assert_eq!(old.answer_limit(), DEFAULT_LIMIT);
        assert_eq!(DEFAULT_LIMIT, 10_000);
        let chosen = Settings {
            limit: 50_000,
            ..Default::default()
        };
        assert_eq!(chosen.answer_limit(), 50_000);
        let odd = Settings {
            limit: 7,
            ..Default::default()
        };
        assert_eq!(odd.answer_limit(), DEFAULT_LIMIT);
    }

    #[test]
    fn settings_never_hold_a_key() {
        let json = serde_json::to_string(&Settings::default()).unwrap();
        assert!(!json.contains("key\""));
    }
}
