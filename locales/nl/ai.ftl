# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Op deze { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Andere dienst
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Op deze { -device }

## Settings › AI

settings-tab-ai = AI
settings-ai-on = Schrijfhulp
settings-ai-on-detail = Samenvattingen, vertalingen en bewerkingen door een model dat je zelf kiest. Nimbra heeft geen eigen server: verzoeken gaan alleen naar wat je hieronder kiest.
settings-ai-missing-model = Kies hieronder een model. Tot die tijd blijft Schrijfhulp verborgen in je mail.
settings-ai-missing-key = Voeg hieronder je API-sleutel toe. Tot die tijd blijft Schrijfhulp verborgen in je mail.
settings-ai-missing-program = Het programma is niet geïnstalleerd waar Nimbra zoekt. Installeer het en meld je aan, of kies een andere aanbieder. Tot die tijd blijft Schrijfhulp verborgen in je mail.
settings-ai-missing-address = Dit adres is niet bruikbaar: het moet https zijn, of gewone http naar localhost. Tot dat is opgelost, blijft Schrijfhulp verborgen in je mail.
settings-ai-provider = Waar verzoeken heen gaan
settings-ai-provider-label = Provider
settings-ai-stays-local = Blijft op deze { -device }: je e-mail wordt nergens heen gestuurd.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Stuurt de e-mail waarover je iets vraagt naar { $provider }, onder diens voorwaarden.
settings-ai-voice = Schrijven zoals ik
settings-ai-voice-detail-local = Laat het model tot 10 e-mails zien die je hebt verstuurd, zodat wat het schrijft als jou klinkt. Ze blijven op deze { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Laat het model tot 10 e-mails zien die je hebt verstuurd, zodat wat het schrijft als jou klinkt. Ze worden met je verzoek naar { $provider } gestuurd.
settings-ai-address = Adres
settings-ai-address-local-detail = Waar Ollama, LM Studio, llama.cpp of Jan op deze { -device } luistert.
settings-ai-address-detail = Het OpenAI-compatibele adres van de dienst, beginnend met https://.
settings-ai-address-invalid = Gebruik een https://-adres, of een http://-adres op deze { -device }.
settings-ai-detecting = Zoeken naar Ollama en LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Draait nu: { $runtimes }
settings-ai-detected-none = Er draait niets op de gebruikelijke adressen.
settings-ai-install-hint = Installeer Ollama of LM Studio en download dan een model zoals qwen3.5:9b of gemma4:12b.
settings-ai-key = API-sleutel
settings-ai-key-placeholder = Plak je API-sleutel
settings-ai-key-detail = Bewaard in { -secrets }, nooit meer getoond.
settings-ai-key-optional = Alleen als de dienst erom vraagt. Bewaard in { -secrets }.
settings-ai-key-saved = Bewaard in { -secrets }.
settings-ai-key-save = Bewaar
settings-ai-key-forget = Vergeet
settings-ai-model = Model
settings-ai-model-default = Standaard
settings-ai-model-detail = De modellen die deze provider je aanbiedt.
settings-ai-models-loading = Modellen laden…
settings-ai-models-unavailable = Geen modellen
settings-ai-models-none = Deze provider biedt geen modellen aan.
settings-ai-models-none-local = Nog geen modellen. Download er een en klik dan op Vernieuw.
settings-ai-models-no-runtime = Er draait niets. Start Ollama of LM Studio en klik dan op Vernieuw.
settings-ai-models-no-key = Bewaar eerst je API-sleutel.
settings-ai-models-refused = De sleutel is geweigerd.
settings-ai-refresh = Vernieuw
settings-ai-limit = Maximale antwoordlengte
settings-ai-limit-detail = Het meeste dat een model in één antwoord mag schrijven, in tokens, het nadenken inbegrepen. Verhoog het als antwoorden stoppen voordat ze af zijn.
settings-ai-cli-program = Programma
settings-ai-cli-missing = Niet gevonden. Installeer het en log in, en open dit dan opnieuw.
settings-ai-cli-model-detail = Standaard is het model dat Claude Code kiest. De andere zijn altijd de nieuwste van hun soort.
settings-ai-codex-model-detail = Het model dat Codex voor je kiest.
settings-ai-claude-code-note = Draait via je eigen Claude Code, op je Claude-abonnement en onder de voorwaarden van Anthropic. Nimbra leest je inloggegevens nooit en geeft het geen tools.
settings-ai-codex-note = Draait via je eigen Codex, op je ChatGPT-abonnement of sleutel en onder de voorwaarden van OpenAI. Nimbra leest je inloggegevens nooit en stopt het als het een tool probeert te gebruiken.
settings-ai-gemini-note = Haal een sleutel op in Google AI Studio, uit een Cloud-project met facturering aan. Op het gratis niveau van Google kan wat je verstuurt worden gebruikt om de producten van Google te verbeteren en door beoordelaars worden gelezen.
settings-ai-antigravity-model-detail = De modellen die je Antigravity aanbiedt. Standaard is het model dat het zelf kiest.
settings-ai-antigravity-note = Draait via je eigen Antigravity, op je Google-account of sleutel en onder de voorwaarden van Google. Nimbra leest je inloggegevens nooit en stopt het als het een tool probeert te gebruiken. Vereist versie 1.5.1 of nieuwer.
settings-ai-try = Probeer het
settings-ai-try-detail = Verbetert een korte zin, om te zien of het antwoordt.
settings-ai-try-button = Probeer
settings-ai-try-running = Bezig met vragen…
# { $answer }: the model's answer.
settings-ai-try-worked = Het werkt: “{ $answer }”
settings-ai-facts = Zo werkt het
settings-ai-fact-server = Nimbra heeft geen AI-dienst en geen server ertussen: het praat rechtstreeks met de provider die je kiest, met je eigen sleutel of inloggegevens.
settings-ai-fact-review = Een model verstuurt, verplaatst of wijzigt niets. Je ziet elk antwoord eerst en kiest zelf wat je houdt.
settings-ai-fact-tools = Modellen krijgen de tekst waarover je iets vraagt en verder niets: geen tools, geen bestanden, geen andere e-mail.

## The reader's card

ai-card-summary = Samenvatting
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Vertaling · { $language }
ai-card-thinking = Denkt na…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] zoals { $count } van je e-mails
   *[other] zoals { $count } van je e-mails
}
ai-card-copy = Kopieer
ai-card-again = Probeer opnieuw
ai-card-close = Sluit
ai-card-open-settings = Open Instellingen
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Hiermee wordt het gesprek naar { $provider } gestuurd, onder diens voorwaarden. Dit wordt je maar één keer gevraagd.
ai-card-continue = Ga door
ai-card-cancel = Annuleer
ai-menu-summarize = Vat samen
ai-menu-translate = Vertaal bericht
ai-menu-translate-to = Vertaal naar…
ai-language-search = Zoek talen
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Vertaal naar “{ $language }”
ai-review-go = Start

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Schrijfhulp
ai-menu-write = Schrijf…
ai-menu-reply = Beantwoord…
ai-menu-tone = Verander toon…
ai-menu-ask = Vraag…
ai-menu-back = Terug
ai-action-write = Schrijf
ai-action-reply = Beantwoord
ai-action-improve = Verbeter
ai-action-fix-grammar = Verbeter grammatica
ai-action-shorten = Maak korter
ai-action-expand = Breid uit
ai-action-ask = Vraag
ai-tone-friendlier = Vriendelijker
ai-tone-more-formal = Formeler
ai-tone-more-direct = Directer
ai-tone-more-confident = Zelfverzekerder
ai-card-title = Schrijfhulp
ai-ask-write = Wat moet erin staan?
ai-ask-reply = Wat moet het antwoord zeggen? (optioneel)
ai-ask-ask = Wat moet er veranderen?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Accepteer
ai-chip-decline = Sla beleefd af
ai-chip-more-time = Vraag om meer tijd
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Hiermee wordt wat je schreef, en het gesprek waarop je antwoordt, naar { $provider } gestuurd, onder diens voorwaarden. Dit wordt je maar één keer gevraagd.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Hiermee worden wat je schreef, het gesprek waarop je antwoordt en tot 10 e-mails die je eerder verstuurde, als voorbeelden van hoe je schrijft, naar { $provider } gestuurd, onder diens voorwaarden. Dit wordt je maar één keer gevraagd.
ai-review-nothing = Schrijf eerst iets, of selecteer de tekst die moet veranderen.
ai-review-replace = Vervang
ai-review-insert = Voeg in
ai-review-apply-tip = Zet het in het bericht
ai-review-stop = Stop
ai-review-discard = Gooi weg

## What went wrong (`AiError`)

ai-error-not-set-up = Schrijfhulp is nog niet ingesteld: kies een provider en een model in Instellingen › AI.
ai-error-bad-endpoint = Dat adres kan niet worden gebruikt. Gebruik https://, of http:// alleen op deze { -device }.
ai-error-unreachable = Er kwam geen antwoord. Draait het model, en ben je online?
ai-error-unauthorized = De sleutel of inloggegevens zijn geweigerd.
ai-error-rate-limited = De provider is druk of de limiet van je abonnement is bereikt. Probeer het later opnieuw.
ai-error-no-such-model = Dat model is niet beschikbaar. Kies een ander in Instellingen › AI.
ai-error-too-long = Dat is te lang voor dit model.
ai-error-provider = De provider kon deze keer niet antwoorden.
ai-error-bad-answer = Het antwoord kon niet worden gelezen.
ai-error-cli-missing = Het programma is niet geïnstalleerd waar Nimbra zoekt.
ai-error-cli-signed-out = Het is niet ingelogd. Open het in een terminal en log eerst in.
ai-error-tool-refused = Het probeerde een tool te gebruiken, dus Nimbra heeft het gestopt.
ai-error-cli-outdated = Deze versie is te oud voor Nimbra. Werk hem bij en probeer het opnieuw.
ai-error-cli-extras = Er zijn hooks of MCP-servers ingesteld, die kunnen starten voordat Nimbra ze kan stoppen. Verwijder ze, of kies een andere provider.
ai-error-timed-out = Niet op tijd een antwoord.
ai-error-cancelled = Gestopt.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Het antwoord bereikte de limiet van { $limit } tokens en stopte voordat het af was.
ai-limit-change = Limiet wijzigen
