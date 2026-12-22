# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = På din { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Annan tjänst
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = På din { -device }

## Settings › AI

settings-tab-ai = AI
settings-ai-on = Skrivhjälp
settings-ai-on-detail = Sammanfattningar, översättningar och redigeringar från en modell du väljer. Nimbra har ingen egen server: förfrågningar går bara dit du väljer nedan.
settings-ai-missing-model = Välj en modell nedan. Tills dess är Skrivhjälp dold i din e-post.
settings-ai-missing-key = Lägg till din API-nyckel nedan. Tills dess är Skrivhjälp dold i din e-post.
settings-ai-missing-program = Programmet är inte installerat där Nimbra letar. Installera det och logga in, eller välj en annan leverantör. Tills dess är Skrivhjälp dold i din e-post.
settings-ai-missing-address = Den här adressen kan inte användas: den behöver https, eller vanlig http till localhost. Tills det är åtgärdat är Skrivhjälp dold i din e-post.
settings-ai-provider = Vart förfrågningar går
settings-ai-provider-label = Leverantör
settings-ai-stays-local = Stannar på din { -device }: din e-post skickas ingenstans.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Skickar e-posten du frågar om till { $provider }, enligt deras villkor.
settings-ai-voice = Skriv som jag
settings-ai-voice-detail-local = Visar modellen upp till 10 mejl som du har skickat, så att det den skriver låter som du. De stannar på din { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Visar modellen upp till 10 mejl som du har skickat, så att det den skriver låter som du. De skickas till { $provider } med din begäran.
settings-ai-address = Adress
settings-ai-address-local-detail = Där Ollama, LM Studio, llama.cpp eller Jan lyssnar på din { -device }.
settings-ai-address-detail = Tjänstens OpenAI-kompatibla adress, som börjar med https://.
settings-ai-address-invalid = Använd en https://-adress, eller en http://-adress på din { -device }.
settings-ai-detecting = Letar efter Ollama och LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Körs nu: { $runtimes }
settings-ai-detected-none = Inget körs på de vanliga adresserna.
settings-ai-install-hint = Installera Ollama eller LM Studio och hämta sedan en modell som qwen3.5:9b eller gemma4:12b.
settings-ai-key = API-nyckel
settings-ai-key-placeholder = Klistra in din API-nyckel
settings-ai-key-detail = Sparas i { -secrets } och visas aldrig igen.
settings-ai-key-optional = Bara om tjänsten kräver en. Sparas i { -secrets }.
settings-ai-key-saved = Sparad i { -secrets }.
settings-ai-key-save = Spara
settings-ai-key-forget = Glöm
settings-ai-model = Modell
settings-ai-model-default = Standard
settings-ai-model-detail = Modellerna som den här leverantören erbjuder dig.
settings-ai-models-loading = Läser in modeller…
settings-ai-models-unavailable = Inga modeller
settings-ai-models-none = Leverantören erbjuder inga modeller.
settings-ai-models-none-local = Inga modeller än. Hämta en och klicka sedan på Uppdatera.
settings-ai-models-no-runtime = Inget körs. Starta Ollama eller LM Studio och klicka sedan på Uppdatera.
settings-ai-models-no-key = Spara din API-nyckel först.
settings-ai-models-refused = Nyckeln nekades.
settings-ai-refresh = Uppdatera
settings-ai-limit = Gräns för svarslängd
settings-ai-limit-detail = Det mesta en modell får skriva i ett svar, i tokens, inklusive dess tänkande. Höj den om svaren slutar innan de är klara.
settings-ai-cli-program = Program
settings-ai-cli-missing = Hittades inte. Installera det och logga in, och öppna sedan det här igen.
settings-ai-cli-model-detail = Standard är modellen som Claude Code väljer. De andra är alltid den senaste av sitt slag.
settings-ai-codex-model-detail = Modellen som Codex väljer åt dig.
settings-ai-claude-code-note = Körs genom ditt eget Claude Code, på din Claude-plan och enligt Anthropics villkor. Nimbra läser aldrig din inloggning och ger det inga verktyg.
settings-ai-codex-note = Körs genom ditt eget Codex, på din ChatGPT-plan eller nyckel och enligt OpenAIs villkor. Nimbra läser aldrig din inloggning och stoppar det om det försöker använda ett verktyg.
settings-ai-gemini-note = Skaffa en nyckel i Google AI Studio, från ett Cloud-projekt med fakturering påslagen. På Googles kostnadsfria nivå kan det du skickar användas för att förbättra Googles produkter och läsas av granskare.
settings-ai-antigravity-model-detail = Modellerna som ditt Antigravity erbjuder. Standard är den som det själv väljer.
settings-ai-antigravity-note = Körs genom ditt eget Antigravity, på ditt Google-konto eller din nyckel och enligt Googles villkor. Nimbra läser aldrig din inloggning och stoppar det om det försöker använda ett verktyg. Kräver version 1.5.1 eller senare.
settings-ai-try = Testa
settings-ai-try-detail = Rättar en kort mening för att se att den svarar.
settings-ai-try-button = Testa
settings-ai-try-running = Frågar…
# { $answer }: the model's answer.
settings-ai-try-worked = Det fungerar: ”{ $answer }”
settings-ai-facts = Så fungerar det
settings-ai-fact-server = Nimbra har ingen AI-tjänst och ingen server emellan: den pratar direkt med leverantören du väljer, med din egen nyckel eller inloggning.
settings-ai-fact-review = Inget skickas, flyttas eller ändras av en modell. Du ser varje svar först och väljer vad du vill behålla.
settings-ai-fact-tools = Modeller får texten du frågar om och inget annat: inga verktyg, inga filer, ingen annan e-post.

## The reader's card

ai-card-summary = Sammanfattning
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Översättning · { $language }
ai-card-thinking = Tänker…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] som { $count } av dina mejl
   *[other] som { $count } av dina mejl
}
ai-card-copy = Kopiera
ai-card-again = Försök igen
ai-card-close = Stäng
ai-card-open-settings = Öppna Inställningar
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Det här skickar konversationen till { $provider }, enligt deras villkor. Du tillfrågas bara en gång.
ai-card-continue = Fortsätt
ai-card-cancel = Avbryt
ai-menu-summarize = Sammanfatta
ai-menu-translate = Översätt meddelandet
ai-menu-translate-to = Översätt till…
ai-language-search = Sök språk
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Översätt till ”{ $language }”
ai-review-go = Kör

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Skrivhjälp
ai-menu-write = Skriv…
ai-menu-reply = Svara…
ai-menu-tone = Ändra ton…
ai-menu-ask = Fråga…
ai-menu-back = Bakåt
ai-action-write = Skriv
ai-action-reply = Svara
ai-action-improve = Förbättra
ai-action-fix-grammar = Rätta grammatiken
ai-action-shorten = Korta ner
ai-action-expand = Bygg ut
ai-action-ask = Fråga
ai-tone-friendlier = Vänligare
ai-tone-more-formal = Mer formell
ai-tone-more-direct = Mer rak
ai-tone-more-confident = Mer självsäker
ai-card-title = Skrivhjälp
ai-ask-write = Vad ska det stå?
ai-ask-reply = Vad ska svaret säga? (valfritt)
ai-ask-ask = Vad ska ändras?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Tacka ja
ai-chip-decline = Tacka nej artigt
ai-chip-more-time = Be om mer tid
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Det här skickar det du skrivit, och konversationen du svarar på, till { $provider }, enligt deras villkor. Du tillfrågas bara en gång.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Det här skickar det du skrivit, konversationen du svarar på och upp till 10 mejl som du har skickat tidigare, som exempel på hur du skriver, till { $provider }, enligt deras villkor. Du tillfrågas bara en gång.
ai-review-nothing = Skriv något först, eller markera texten som ska ändras.
ai-review-replace = Ersätt
ai-review-insert = Infoga
ai-review-apply-tip = Lägg in det i meddelandet
ai-review-stop = Stoppa
ai-review-discard = Släng

## What went wrong (`AiError`)

ai-error-not-set-up = Skrivhjälpen är inte inställd än: välj en leverantör och en modell i Inställningar › AI.
ai-error-bad-endpoint = Den adressen kan inte användas. Använd https://, eller http:// bara på din { -device }.
ai-error-unreachable = Inget svarade. Körs modellen, och är du online?
ai-error-unauthorized = Nyckeln eller inloggningen nekades.
ai-error-rate-limited = Leverantören är upptagen eller så har din plans gräns nåtts. Försök igen senare.
ai-error-no-such-model = Den modellen är inte tillgänglig. Välj en annan i Inställningar › AI.
ai-error-too-long = Det är för långt för den här modellen.
ai-error-provider = Leverantören kunde inte svara den här gången.
ai-error-bad-answer = Svaret kunde inte läsas.
ai-error-cli-missing = Programmet är inte installerat där Nimbra letar.
ai-error-cli-signed-out = Det är inte inloggat. Öppna det i en terminal och logga in först.
ai-error-tool-refused = Det försökte använda ett verktyg, så Nimbra stoppade det.
ai-error-cli-outdated = Den här versionen är för gammal för Nimbra. Uppdatera den och försök igen.
ai-error-cli-extras = Det har hooks eller MCP-servrar inställda, som kan köras innan Nimbra hinner stoppa dem. Ta bort dem eller välj en annan leverantör.
ai-error-timed-out = Inget svar i tid.
ai-error-cancelled = Stoppat.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Svaret nådde gränsen på { $limit } tokens och slutade innan det var klart.
ai-limit-change = Ändra gräns
