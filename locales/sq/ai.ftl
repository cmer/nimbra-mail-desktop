# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Në këtë { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Shërbim tjetër
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Në këtë { -device }

## Settings › AI

settings-tab-ai = IA
settings-ai-on = Ndihmë në shkrim
settings-ai-on-detail = Përmbledhje, përkthime dhe redaktime nga një model që zgjidhni vetë. Nimbra nuk ka server të vetin: kërkesat shkojnë vetëm aty ku zgjidhni më poshtë.
settings-ai-missing-model = Zgjidhni një model më poshtë. Deri atëherë, Ndihma në shkrim mbetet e fshehur në postën tuaj.
settings-ai-missing-key = Shtoni më poshtë çelësin tuaj API. Deri atëherë, Ndihma në shkrim mbetet e fshehur në postën tuaj.
settings-ai-missing-program = Programi nuk është i instaluar aty ku e kërkon Nimbra. Instalojeni dhe hyni, ose zgjidhni një ofrues tjetër. Deri atëherë, Ndihma në shkrim mbetet e fshehur në postën tuaj.
settings-ai-missing-address = Kjo adresë nuk mund të përdoret: duhet https, ose http i thjeshtë drejt localhost. Derisa të ndreqet, Ndihma në shkrim mbetet e fshehur në postën tuaj.
settings-ai-provider = Ku shkojnë kërkesat
settings-ai-provider-label = Ofruesi
settings-ai-stays-local = Mbetet në këtë { -device }: posta juaj nuk dërgohet askund.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Postën për të cilën pyetni e dërgon te { $provider }, sipas kushteve të tij.
settings-ai-voice = Shkruaj si unë
settings-ai-voice-detail-local = I tregon modelit deri në 10 emaile që keni dërguar, që ato që shkruan të tingëllojnë si ju. Mbeten në këtë { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = I tregon modelit deri në 10 emaile që keni dërguar, që ato që shkruan të tingëllojnë si ju. Dërgohen te { $provider } bashkë me kërkesën tuaj.
settings-ai-address = Adresa
settings-ai-address-local-detail = Ku dëgjon Ollama, LM Studio, llama.cpp ose Jan në këtë { -device }.
settings-ai-address-detail = Adresa e shërbimit, e përputhshme me OpenAI, që nis me https://.
settings-ai-address-invalid = Përdorni një adresë https://, ose një http:// në këtë { -device }.
settings-ai-detecting = Po kërkohen Ollama dhe LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Po funksionon tani: { $runtimes }
settings-ai-detected-none = Asgjë nuk po funksionon në adresat e zakonshme.
settings-ai-install-hint = Instaloni Ollama ose LM Studio, pastaj shkarkoni një model si qwen3.5:9b ose gemma4:12b.
settings-ai-key = Çelësi API
settings-ai-key-placeholder = Ngjitni çelësin tuaj API
settings-ai-key-detail = Ruhet te { -secrets }, nuk shfaqet më kurrë.
settings-ai-key-optional = Vetëm nëse shërbimi e kërkon. Ruhet te { -secrets }.
settings-ai-key-saved = U ruajt te { -secrets }.
settings-ai-key-save = Ruaj
settings-ai-key-forget = Hiqe
settings-ai-model = Modeli
settings-ai-model-default = I parazgjedhur
settings-ai-model-detail = Modelet që ju ofron ky ofrues.
settings-ai-models-loading = Po ngarkohen modelet…
settings-ai-models-unavailable = Asnjë model
settings-ai-models-none = Nuk ofron asnjë model.
settings-ai-models-none-local = Ende asnjë model. Shkarkoni një, pastaj Rifresko.
settings-ai-models-no-runtime = Asgjë nuk po funksionon. Nisni Ollama ose LM Studio, pastaj Rifresko.
settings-ai-models-no-key = Ruani fillimisht çelësin tuaj API.
settings-ai-models-refused = Çelësi u refuzua.
settings-ai-refresh = Rifresko
settings-ai-limit = Kufiri i gjatësisë së përgjigjes
settings-ai-limit-detail = Sasia më e madhe që mund të shkruajë një model në një përgjigje, në tokenë, përfshirë të menduarit e tij. Rriteni nëse përgjigjet ndalen para se të mbarojnë.
settings-ai-cli-program = Programi
settings-ai-cli-missing = Nuk u gjet. Instalojeni dhe hyni, pastaj hapeni sërish këtë.
settings-ai-cli-model-detail = I parazgjedhuri është modeli që zgjedh Claude Code. Të tjerët janë gjithmonë më të rinjtë e llojit të tyre.
settings-ai-codex-model-detail = Modeli që zgjedh Codex për ju.
settings-ai-claude-code-note = Funksionon përmes Claude Code-it tuaj, me planin tuaj Claude dhe sipas kushteve të Anthropic. Nimbra nuk e lexon kurrë hyrjen tuaj dhe nuk i jep asnjë mjet.
settings-ai-codex-note = Funksionon përmes Codex-it tuaj, me planin ose çelësin tuaj ChatGPT dhe sipas kushteve të OpenAI. Nimbra nuk e lexon kurrë hyrjen tuaj dhe e ndal nëse provon të përdorë një mjet.
settings-ai-gemini-note = Merrni një çelës te Google AI Studio, nga një projekt Cloud me faturimin të aktivizuar. Në nivelin falas të Google-it, ajo që dërgoni mund të përdoret për të përmirësuar produktet e Google-it dhe të lexohet nga shqyrtuesit e tij.
settings-ai-antigravity-model-detail = Modelet që ofron Antigravity juaj. I parazgjedhuri është ai që zgjedh vetë.
settings-ai-antigravity-note = Funksionon përmes Antigravity-t tuaj, me llogarinë ose çelësin tuaj Google dhe sipas kushteve të Google-it. Nimbra nuk e lexon kurrë hyrjen tuaj dhe e ndal nëse provon të përdorë një mjet. Kërkon versionin 1.5.1 ose më të ri.
settings-ai-try = Provojeni
settings-ai-try-detail = Ndreq një fjali të shkurtër, për të parë nëse përgjigjet.
settings-ai-try-button = Provo
settings-ai-try-running = Po pyetet…
# { $answer }: the model's answer.
settings-ai-try-worked = Funksionon: “{ $answer }”
settings-ai-facts = Si funksionon
settings-ai-fact-server = Nimbra nuk ka shërbim IA dhe asnjë server në mes: flet drejtpërdrejt me ofruesin që zgjidhni, me çelësin ose hyrjen tuaj.
settings-ai-fact-review = Asgjë nuk dërgohet, zhvendoset ose ndryshohet nga një model. Çdo përgjigje e shihni ju së pari dhe zgjidhni çfarë të mbani.
settings-ai-fact-tools = Modelet marrin tekstin për të cilin pyetni dhe asgjë tjetër: asnjë mjet, asnjë skedar, asnjë postë tjetër.

## The reader's card

ai-card-summary = Përmbledhje
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Përkthim · { $language }
ai-card-thinking = Po mendon…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] si { $count } nga emailet tuaja
   *[other] si { $count } nga emailet tuaja
}
ai-card-copy = Kopjo
ai-card-again = Provo përsëri
ai-card-close = Mbyll
ai-card-open-settings = Hap Preferencat
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Kjo e dërgon bisedën te { $provider }, sipas kushteve të tij. Do t’ju pyesim vetëm një herë.
ai-card-continue = Vazhdo
ai-card-cancel = Anulo
ai-menu-summarize = Përmblidh
ai-menu-translate = Përkthe mesazhin
ai-menu-translate-to = Përkthe në…
ai-language-search = Kërko gjuhët
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Përkthe në “{ $language }”
ai-review-go = Nis

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Ndihmë në shkrim
ai-menu-write = Shkruaj…
ai-menu-reply = Përgjigju…
ai-menu-tone = Ndrysho tonin…
ai-menu-ask = Kërko…
ai-menu-back = Prapa
ai-action-write = Shkruaj
ai-action-reply = Përgjigju
ai-action-improve = Përmirëso
ai-action-fix-grammar = Ndreq gramatikën
ai-action-shorten = Shkurto
ai-action-expand = Zgjero
ai-action-ask = Kërko
ai-tone-friendlier = Më miqësor
ai-tone-more-formal = Më zyrtar
ai-tone-more-direct = Më i drejtpërdrejtë
ai-tone-more-confident = Më i sigurt
ai-card-title = Ndihmë në shkrim
ai-ask-write = Çfarë duhet të thotë?
ai-ask-reply = Çfarë duhet të thotë përgjigjja? (opsionale)
ai-ask-ask = Çfarë duhet të ndryshojë?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Prano
ai-chip-decline = Refuzo me mirësjellje
ai-chip-more-time = Kërko më shumë kohë
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Kjo e dërgon atë që shkruat, dhe bisedën të cilës i përgjigjeni, te { $provider }, sipas kushteve të tij. Do t’ju pyesim vetëm një herë.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Kjo e dërgon atë që shkruat, bisedën të cilës i përgjigjeni dhe deri në 10 emaile që keni dërguar më parë, si shembuj të mënyrës si shkruani, te { $provider }, sipas kushteve të tij. Do t’ju pyesim vetëm një herë.
ai-review-nothing = Shkruani diçka fillimisht, ose përzgjidhni tekstin që do të ndryshohet.
ai-review-replace = Zëvendëso
ai-review-insert = Fut
ai-review-apply-tip = Vendose në mesazh
ai-review-stop = Ndalo
ai-review-discard = Hidh

## What went wrong (`AiError`)

ai-error-not-set-up = Ndihma në shkrim nuk është konfiguruar ende: zgjidhni një ofrues dhe një model te Preferencat › IA.
ai-error-bad-endpoint = Ajo adresë nuk mund të përdoret. Përdorni https://, ose http:// vetëm në këtë { -device }.
ai-error-unreachable = Nuk u përgjigj asgjë. A po funksionon modeli dhe a jeni në linjë?
ai-error-unauthorized = Çelësi ose hyrja u refuzua.
ai-error-rate-limited = Ofruesi është i zënë ose është arritur kufiri i planit tuaj. Provoni përsëri më vonë.
ai-error-no-such-model = Ai model nuk ofrohet. Zgjidhni një tjetër te Preferencat › IA.
ai-error-too-long = Është shumë i gjatë për këtë model.
ai-error-provider = Ofruesi nuk mundi të përgjigjej këtë herë.
ai-error-bad-answer = Përgjigjja nuk mund të lexohej.
ai-error-cli-missing = Programi nuk është i instaluar aty ku kërkon Nimbra.
ai-error-cli-signed-out = Nuk keni hyrë. Hapeni në një terminal dhe hyni fillimisht.
ai-error-tool-refused = Provoi të përdorë një mjet, ndaj Nimbra e ndaloi.
ai-error-cli-outdated = Ky version është shumë i vjetër për Nimbra-n. Përditësojeni, pastaj provoni përsëri.
ai-error-cli-extras = Ka të vendosur hooks ose serverë MCP, që mund të nisen para se Nimbra t’i ndalë. Hiqini, ose zgjidhni një ofrues tjetër.
ai-error-timed-out = Nuk erdhi përgjigje në kohë.
ai-error-cancelled = U ndal.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Përgjigjja arriti kufirin prej { $limit } tokenësh dhe u ndal para se të mbaronte.
ai-limit-change = Ndrysho kufirin
