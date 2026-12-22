# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.
# Czech: -device and -secrets are stored in the nominative, so the sentences that need
# "on this Mac" or "in the Keychain" choose by { $os }, as settings.ftl does.

## Where requests go

ai-provider-local = { $os ->
        [macos] Na tomto Macu
        [windows] Na tomto PC
       *[linux] Na tomto počítači
    }
ai-provider-anthropic = API Anthropic
ai-provider-openai = API OpenAI
ai-provider-gemini = API Gemini
ai-provider-custom = Jiná služba
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = { $os ->
        [macos] Na tomto Macu
        [windows] Na tomto PC
       *[linux] Na tomto počítači
    }

## Settings › AI

settings-tab-ai = AI
settings-ai-on = Pomoc s psaním
settings-ai-on-detail = Shrnutí, překlady a úpravy od modelu, který si vybereš. Nimbra nemá žádný vlastní server: požadavky jdou jen tam, kam určíš níže.
settings-ai-missing-model = Níže vyberte model. Do té doby zůstane Pomoc s psaním v poště skrytá.
settings-ai-missing-key = Níže přidejte svůj klíč API. Do té doby zůstane Pomoc s psaním v poště skrytá.
settings-ai-missing-program = Program není nainstalován tam, kde ho Nimbra hledá. Nainstalujte ho a přihlaste se, nebo vyberte jiného poskytovatele. Do té doby zůstane Pomoc s psaním v poště skrytá.
settings-ai-missing-address = Tuto adresu nelze použít: potřebuje https, nebo prosté http na localhost. Dokud to nebude opraveno, zůstane Pomoc s psaním v poště skrytá.
settings-ai-provider = Kam jdou požadavky
settings-ai-provider-label = Poskytovatel
settings-ai-stays-local = Zůstává { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }: tvoje pošta se nikam neposílá.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Poštu, na kterou se ptáš, posílá do: { $provider }, podle jeho podmínek.
settings-ai-voice = Psát jako já
settings-ai-voice-detail-local = Ukáže modelu až 10 tvých odeslaných e-mailů, aby jeho texty zněly jako od tebe. Zůstávají v tomto počítači.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Ukáže modelu až 10 tvých odeslaných e-mailů, aby jeho texty zněly jako od tebe. S tvou žádostí se odešlou do: { $provider }.
settings-ai-address = Adresa
settings-ai-address-local-detail = Adresa, na které Ollama, LM Studio, llama.cpp nebo Jan naslouchá { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }.
settings-ai-address-detail = Adresa služby kompatibilní s OpenAI, začínající https://.
settings-ai-address-invalid = Použij adresu https://, nebo http:// { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }.
settings-ai-detecting = Hledám Ollamu a LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Právě běží: { $runtimes }
settings-ai-detected-none = Na obvyklých adresách nic neběží.
settings-ai-install-hint = Nainstaluj Ollamu nebo LM Studio a stáhni model, třeba qwen3.5:9b nebo gemma4:12b.
settings-ai-key = Klíč API
settings-ai-key-placeholder = Vlož svůj klíč API
settings-ai-key-detail = Uložený { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }, už se nikdy nezobrazí.
settings-ai-key-optional = Jen pokud ho služba vyžaduje. Uložený { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }.
settings-ai-key-saved = Uloženo { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }.
settings-ai-key-save = Uložit
settings-ai-key-forget = Zapomenout
settings-ai-model = Model
settings-ai-model-default = Výchozí
settings-ai-model-detail = Modely, které ti tento poskytovatel nabízí.
settings-ai-models-loading = Načítám modely…
settings-ai-models-unavailable = Žádné modely
settings-ai-models-none = Nenabízí žádné modely.
settings-ai-models-none-local = Zatím žádné modely. Stáhni nějaký a pak klikni na Obnovit.
settings-ai-models-no-runtime = Nic neběží. Spusť Ollamu nebo LM Studio a pak klikni na Obnovit.
settings-ai-models-no-key = Nejdřív ulož svůj klíč API.
settings-ai-models-refused = Klíč byl odmítnut.
settings-ai-refresh = Obnovit
settings-ai-limit = Limit délky odpovědi
settings-ai-limit-detail = Nejvíc, co model smí napsat v jedné odpovědi, v tokenech, včetně přemýšlení. Zvyš ho, pokud odpovědi končí dřív, než jsou hotové.
settings-ai-cli-program = Program
settings-ai-cli-missing = Nenalezeno. Nainstaluj ho, přihlas se a pak tohle otevři znovu.
settings-ai-cli-model-detail = Výchozí je model, který zvolí Claude Code. Ostatní jsou vždy jeho nejnovější model daného druhu.
settings-ai-codex-model-detail = Model, který za tebe zvolí Codex.
settings-ai-claude-code-note = Běží přes tvůj vlastní Claude Code, v rámci tvého plánu Claude a podle podmínek Anthropic. Nimbra nikdy nečte tvoje přihlášení a nedává mu žádné nástroje.
settings-ai-codex-note = Běží přes tvůj vlastní Codex, v rámci tvého plánu ChatGPT nebo klíče a podle podmínek OpenAI. Nimbra nikdy nečte tvoje přihlášení a zastaví ho, když se pokusí použít nástroj.
settings-ai-gemini-note = Klíč získáš v Google AI Studiu, z projektu Cloud se zapnutou fakturací. Na bezplatné úrovni Googlu může být to, co odešleš, použito ke zlepšování jeho produktů a mohou to číst jeho posuzovatelé.
settings-ai-antigravity-model-detail = Modely, které tvůj Antigravity nabízí. Výchozí je ten, který zvolí sám.
settings-ai-antigravity-note = Běží přes tvůj vlastní Antigravity, v rámci tvého účtu Google nebo klíče a podle podmínek Googlu. Nimbra nikdy nečte tvoje přihlášení a zastaví ho, když se pokusí použít nástroj. Potřebuje verzi 1.5.1 nebo novější.
settings-ai-try = Vyzkoušet
settings-ai-try-detail = Opraví krátkou větu, aby se ověřilo, že odpovídá.
settings-ai-try-button = Vyzkoušet
settings-ai-try-running = Ptám se…
# { $answer }: the model's answer.
settings-ai-try-worked = Funguje to: „{ $answer }“
settings-ai-facts = Jak to funguje
settings-ai-fact-server = Nimbra nemá žádnou službu AI ani server mezi tebou a poskytovatelem: mluví přímo s tím, kterého si vybereš, s tvým vlastním klíčem nebo přihlášením.
settings-ai-fact-review = Model nic neodešle, nepřesune ani nezmění. Každou odpověď vidíš nejdřív ty a vybíráš, co si necháš.
settings-ai-fact-tools = Modely dostanou text, na který se ptáš, a nic jiného: žádné nástroje, soubory ani další poštu.

## The reader's card

ai-card-summary = Shrnutí
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Překlad · { $language }
ai-card-thinking = Přemýšlím…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] podle { $count } tvého e-mailu
    [few] podle { $count } tvých e-mailů
   *[other] podle { $count } tvých e-mailů
}
ai-card-copy = Kopírovat
ai-card-again = Zkusit znovu
ai-card-close = Zavřít
ai-card-open-settings = Otevřít Nastavení
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Konverzace se odešle do: { $provider }, podle jeho podmínek. Zeptáme se jen jednou.
ai-card-continue = Pokračovat
ai-card-cancel = Zrušit
ai-menu-summarize = Shrnout
ai-menu-translate = Přeložit zprávu
ai-menu-translate-to = Přeložit do…
ai-language-search = Hledat jazyky
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Přeložit do jazyka „{ $language }“
ai-review-go = Spustit

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Pomoc s psaním
ai-menu-write = Napsat…
ai-menu-reply = Odpovědět…
ai-menu-tone = Změnit tón…
ai-menu-ask = Požádat…
ai-menu-back = Zpět
ai-action-write = Napsat
ai-action-reply = Odpovědět
ai-action-improve = Vylepšit
ai-action-fix-grammar = Opravit gramatiku
ai-action-shorten = Zkrátit
ai-action-expand = Rozvést
ai-action-ask = Požádat
ai-tone-friendlier = Přátelštěji
ai-tone-more-formal = Formálněji
ai-tone-more-direct = Přímočařeji
ai-tone-more-confident = Sebejistěji
ai-card-title = Pomoc s psaním
ai-ask-write = Co se má napsat?
ai-ask-reply = Co má odpověď říct? (volitelné)
ai-ask-ask = Co se má změnit?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Přijmout
ai-chip-decline = Zdvořile odmítnout
ai-chip-more-time = Požádat o víc času
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Tvůj text a konverzace, na kterou odpovídáš, se odešlou do: { $provider }, podle jeho podmínek. Zeptáme se jen jednou.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Tvůj text, konverzace, na kterou odpovídáš, a až 10 dříve odeslaných e-mailů jako ukázka toho, jak píšeš, se odešlou do: { $provider }, podle jeho podmínek. Zeptáme se jen jednou.
ai-review-nothing = Nejdřív něco napiš, nebo vyber text, který se má změnit.
ai-review-replace = Nahradit
ai-review-insert = Vložit
ai-review-apply-tip = Vložit do zprávy
ai-review-stop = Zastavit
ai-review-discard = Zahodit

## What went wrong (`AiError`)

ai-error-not-set-up = Pomoc s psaním ještě není nastavená: vyber poskytovatele a model v Nastavení › AI.
ai-error-bad-endpoint = Tuhle adresu nejde použít. Použij https://, nebo http:// jen { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }.
ai-error-unreachable = Nic neodpovědělo. Běží model a jsi online?
ai-error-unauthorized = Klíč nebo přihlášení byly odmítnuty.
ai-error-rate-limited = Poskytovatel je zaneprázdněný nebo je vyčerpaný limit tvého plánu. Zkus to později.
ai-error-no-such-model = Ten model není k dispozici. Vyber jiný v Nastavení › AI.
ai-error-too-long = Na tento model je to příliš dlouhé.
ai-error-provider = Poskytovatel tentokrát nedokázal odpovědět.
ai-error-bad-answer = Odpověď se nepodařilo přečíst.
ai-error-cli-missing = Program není nainstalovaný tam, kde ho Nimbra hledá.
ai-error-cli-signed-out = Není přihlášený. Otevři ho v terminálu a nejdřív se přihlas.
ai-error-tool-refused = Pokusil se použít nástroj, a tak ho Nimbra zastavila.
ai-error-cli-outdated = Tato verze je pro Nimbru příliš stará. Aktualizuj ji a zkus to znovu.
ai-error-cli-extras = Má nastavené hooky nebo servery MCP, které by se mohly spustit dřív, než je Nimbra zastaví. Odeber je, nebo zvol jiného poskytovatele.
ai-error-timed-out = Odpověď nepřišla včas.
ai-error-cancelled = Zastaveno.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Odpověď dosáhla limitu { $limit } tokenů a skončila dřív, než byla hotová.
ai-limit-change = Změnit limit
