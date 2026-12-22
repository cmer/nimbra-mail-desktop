# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = På denne { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Annen tjeneste
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = På denne { -device }

## Settings › AI

settings-tab-ai = KI
settings-ai-on = Skrivehjelp
settings-ai-on-detail = Sammendrag, oversettelser og redigeringer fra en modell du velger. Nimbra har ingen egen tjener: forespørsler går bare dit du velger nedenfor.
settings-ai-missing-model = Velg en modell nedenfor. Inntil da er Skrivehjelp skjult i e-posten din.
settings-ai-missing-key = Legg til API-nøkkelen din nedenfor. Inntil da er Skrivehjelp skjult i e-posten din.
settings-ai-missing-program = Programmet er ikke installert der Nimbra leter. Installer det og logg på, eller velg en annen leverandør. Inntil da er Skrivehjelp skjult i e-posten din.
settings-ai-missing-address = Denne adressen kan ikke brukes: den trenger https, eller vanlig http til localhost. Inntil det er fikset, er Skrivehjelp skjult i e-posten din.
settings-ai-provider = Hvor forespørsler går
settings-ai-provider-label = Leverandør
settings-ai-stays-local = Blir på denne { -device }: e-posten din sendes ingen steder.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Sender e-posten du spør om til { $provider }, på deres vilkår.
settings-ai-voice = Skriv som meg
settings-ai-voice-detail-local = Viser modellen opptil 10 e-poster du har sendt, så det den skriver, høres ut som deg. De blir på denne { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Viser modellen opptil 10 e-poster du har sendt, så det den skriver, høres ut som deg. De sendes til { $provider } sammen med forespørselen din.
settings-ai-address = Adresse
settings-ai-address-local-detail = Der Ollama, LM Studio, llama.cpp eller Jan lytter på denne { -device }.
settings-ai-address-detail = Tjenestens OpenAI-kompatible adresse, som begynner med https://.
settings-ai-address-invalid = Bruk en https://-adresse, eller en http://-adresse på denne { -device }.
settings-ai-detecting = Ser etter Ollama og LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Kjører nå: { $runtimes }
settings-ai-detected-none = Ingenting kjører på de vanlige adressene.
settings-ai-install-hint = Installer Ollama eller LM Studio, og last ned en modell som qwen3.5:9b eller gemma4:12b.
settings-ai-key = API-nøkkel
settings-ai-key-placeholder = Lim inn API-nøkkelen din
settings-ai-key-detail = Oppbevares i { -secrets } og vises aldri igjen.
settings-ai-key-optional = Bare hvis tjenesten ber om en. Oppbevares i { -secrets }.
settings-ai-key-saved = Lagret i { -secrets }.
settings-ai-key-save = Lagre
settings-ai-key-forget = Glem
settings-ai-model = Modell
settings-ai-model-default = Standard
settings-ai-model-detail = Modellene denne leverandøren tilbyr deg.
settings-ai-models-loading = Laster inn modeller…
settings-ai-models-unavailable = Ingen modeller
settings-ai-models-none = Leverandøren tilbyr ingen modeller.
settings-ai-models-none-local = Ingen modeller ennå. Last ned en, og klikk så på Oppdater.
settings-ai-models-no-runtime = Ingenting kjører. Start Ollama eller LM Studio, og klikk så på Oppdater.
settings-ai-models-no-key = Lagre API-nøkkelen din først.
settings-ai-models-refused = Nøkkelen ble avvist.
settings-ai-refresh = Oppdater
settings-ai-limit = Grense for svarlengde
settings-ai-limit-detail = Det meste en modell kan skrive i ett svar, i tokens, med tenkingen inkludert. Øk den hvis svarene stopper før de er ferdige.
settings-ai-cli-program = Program
settings-ai-cli-missing = Ikke funnet. Installer det og logg på, og åpne dette igjen.
settings-ai-cli-model-detail = Standard er modellen Claude Code velger. De andre er alltid den nyeste av sitt slag.
settings-ai-codex-model-detail = Modellen Codex velger for deg.
settings-ai-claude-code-note = Kjører gjennom din egen Claude Code, på Claude-abonnementet ditt og på Anthropics vilkår. Nimbra leser aldri påloggingen din og gir det ingen verktøy.
settings-ai-codex-note = Kjører gjennom din egen Codex, på ChatGPT-abonnementet eller nøkkelen din og på OpenAIs vilkår. Nimbra leser aldri påloggingen din og stopper det hvis det prøver å bruke et verktøy.
settings-ai-gemini-note = Hent en nøkkel i Google AI Studio, fra et Cloud-prosjekt med fakturering slått på. På Googles gratisnivå kan det du sender, brukes til å forbedre Googles produkter og leses av vurderere.
settings-ai-antigravity-model-detail = Modellene din Antigravity tilbyr. Standard er den den velger selv.
settings-ai-antigravity-note = Kjører gjennom din egen Antigravity, på Google-kontoen eller nøkkelen din og på Googles vilkår. Nimbra leser aldri påloggingen din og stopper det hvis det prøver å bruke et verktøy. Krever versjon 1.5.1 eller nyere.
settings-ai-try = Prøv det
settings-ai-try-detail = Retter en kort setning for å sjekke at den svarer.
settings-ai-try-button = Prøv
settings-ai-try-running = Spør…
# { $answer }: the model's answer.
settings-ai-try-worked = Det fungerer: «{ $answer }»
settings-ai-facts = Slik fungerer det
settings-ai-fact-server = Nimbra har ingen KI-tjeneste og ingen tjener imellom: den snakker direkte med leverandøren du velger, med din egen nøkkel eller pålogging.
settings-ai-fact-review = Ingenting sendes, flyttes eller endres av en modell. Du ser hvert svar først og velger hva du vil beholde.
settings-ai-fact-tools = Modeller får teksten du spør om og ingenting annet: ingen verktøy, ingen filer, ingen annen e-post.

## The reader's card

ai-card-summary = Sammendrag
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Oversettelse · { $language }
ai-card-thinking = Tenker…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] som { $count } av e-postene dine
   *[other] som { $count } av e-postene dine
}
ai-card-copy = Kopier
ai-card-again = Prøv igjen
ai-card-close = Lukk
ai-card-open-settings = Åpne Innstillinger
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Dette sender samtalen til { $provider }, på deres vilkår. Du blir bare spurt én gang.
ai-card-continue = Fortsett
ai-card-cancel = Avbryt
ai-menu-summarize = Oppsummer
ai-menu-translate = Oversett meldingen
ai-menu-translate-to = Oversett til…
ai-language-search = Søk etter språk
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Oversett til «{ $language }»
ai-review-go = Kjør

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Skrivehjelp
ai-menu-write = Skriv…
ai-menu-reply = Svar…
ai-menu-tone = Endre tone…
ai-menu-ask = Spør…
ai-menu-back = Tilbake
ai-action-write = Skriv
ai-action-reply = Svar
ai-action-improve = Forbedre
ai-action-fix-grammar = Rett grammatikk
ai-action-shorten = Forkort
ai-action-expand = Utdyp
ai-action-ask = Spør
ai-tone-friendlier = Vennligere
ai-tone-more-formal = Mer formell
ai-tone-more-direct = Mer direkte
ai-tone-more-confident = Mer selvsikker
ai-card-title = Skrivehjelp
ai-ask-write = Hva skal det stå?
ai-ask-reply = Hva skal svaret si? (valgfritt)
ai-ask-ask = Hva skal endres?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Godta
ai-chip-decline = Avslå høflig
ai-chip-more-time = Be om mer tid
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Dette sender det du har skrevet, og samtalen du svarer på, til { $provider }, på deres vilkår. Du blir bare spurt én gang.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Dette sender det du har skrevet, samtalen du svarer på, og opptil 10 e-poster du har sendt før, som eksempler på hvordan du skriver, til { $provider }, på deres vilkår. Du blir bare spurt én gang.
ai-review-nothing = Skriv noe først, eller merk teksten som skal endres.
ai-review-replace = Erstatt
ai-review-insert = Sett inn
ai-review-apply-tip = Sett det inn i meldingen
ai-review-stop = Stopp
ai-review-discard = Forkast

## What went wrong (`AiError`)

ai-error-not-set-up = Skrivehjelp er ikke satt opp ennå: velg en leverandør og en modell i Innstillinger › KI.
ai-error-bad-endpoint = Den adressen kan ikke brukes. Bruk https://, eller http:// bare på denne { -device }.
ai-error-unreachable = Ingenting svarte. Kjører modellen, og er du tilkoblet?
ai-error-unauthorized = Nøkkelen eller påloggingen ble avvist.
ai-error-rate-limited = Leverandøren er opptatt, eller abonnementets grense er nådd. Prøv igjen senere.
ai-error-no-such-model = Den modellen er ikke tilgjengelig. Velg en annen i Innstillinger › KI.
ai-error-too-long = Det er for langt for denne modellen.
ai-error-provider = Leverandøren kunne ikke svare denne gangen.
ai-error-bad-answer = Svaret kunne ikke leses.
ai-error-cli-missing = Programmet er ikke installert der Nimbra leter.
ai-error-cli-signed-out = Det er ikke pålogget. Åpne det i en terminal og logg på først.
ai-error-tool-refused = Det prøvde å bruke et verktøy, så Nimbra stoppet det.
ai-error-cli-outdated = Denne versjonen er for gammel for Nimbra. Oppdater den, og prøv igjen.
ai-error-cli-extras = Den har hooks eller MCP-servere satt opp, som kan kjøre før Nimbra rekker å stoppe dem. Fjern dem, eller velg en annen leverandør.
ai-error-timed-out = Ikke noe svar i tide.
ai-error-cancelled = Stoppet.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Svaret nådde grensen på { $limit } tokens og stoppet før det var ferdig.
ai-limit-change = Endre grense
