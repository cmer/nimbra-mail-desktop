# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.
# Hungarian: -secrets is stored with the "from" ending, so "in the Keychain" chooses by
# { $os }, as settings.ftl does. { $provider } can't take an ending: it follows "ide:".

## Where requests go

ai-provider-local = Ezen a { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Más szolgáltatás
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Ezen a { -device }

## Settings › AI

settings-tab-ai = MI
settings-ai-on = Írássegéd
settings-ai-on-detail = Összefoglalók, fordítások és szerkesztések egy Ön által választott modelltől. A Nimbrának nincs saját szervere: a kérések csak oda mennek, ahová lent megadja.
settings-ai-missing-model = Válasszon alább egy modellt. Addig az Írássegéd rejtve marad a leveleiben.
settings-ai-missing-key = Adja meg alább az API-kulcsát. Addig az Írássegéd rejtve marad a leveleiben.
settings-ai-missing-program = A program nincs ott telepítve, ahol a Nimbra keresi. Telepítse és jelentkezzen be, vagy válasszon másik szolgáltatót. Addig az Írássegéd rejtve marad a leveleiben.
settings-ai-missing-address = Ez a cím nem használható: https kell hozzá, vagy sima http a localhostra. Amíg ez nincs javítva, az Írássegéd rejtve marad a leveleiben.
settings-ai-provider = Hová mennek a kérések
settings-ai-provider-label = Szolgáltató
settings-ai-stays-local = Ezen a { -device } marad: a levelei sehová nem kerülnek el.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = A levelet, amelyről kérdez, elküldi ide: { $provider }, annak feltételei szerint.
settings-ai-voice = Írjon úgy, mint én
settings-ai-voice-detail-local = Legfeljebb 10 elküldött levelét mutatja meg a modellnek, hogy a szövegei úgy szóljanak, mintha Ön írta volna őket. Ezen a { -device } maradnak.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Legfeljebb 10 elküldött levelét mutatja meg a modellnek, hogy a szövegei úgy szóljanak, mintha Ön írta volna őket. A kérésével együtt ide kerülnek: { $provider }.
settings-ai-address = Cím
settings-ai-address-local-detail = A cím, amelyen az Ollama, az LM Studio, a llama.cpp vagy a Jan figyel ezen a { -device }.
settings-ai-address-detail = A szolgáltatás OpenAI-kompatibilis címe, https:// kezdettel.
settings-ai-address-invalid = Adjon meg egy https:// címet, vagy egy http:// címet ezen a { -device }.
settings-ai-detecting = Az Ollama és az LM Studio keresése…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Most fut: { $runtimes }
settings-ai-detected-none = A szokásos címeken semmi sem fut.
settings-ai-install-hint = Telepítse az Ollamát vagy az LM Studiót, majd töltsön le egy modellt, például a qwen3.5:9b vagy a gemma4:12b modellt.
settings-ai-key = API-kulcs
settings-ai-key-placeholder = Illessze be az API-kulcsát
settings-ai-key-detail = { $os ->
        [macos] A kulcskarikában
        [windows] A Windows Hitelesítőadat-kezelőben
       *[linux] A bejelentkezési kulcstartóban
    } tárolva, többé nem jelenik meg.
settings-ai-key-optional = Csak ha a szolgáltatás kéri. { $os ->
        [macos] A kulcskarikában
        [windows] A Windows Hitelesítőadat-kezelőben
       *[linux] A bejelentkezési kulcstartóban
    } tárolva.
settings-ai-key-saved = Mentve { $os ->
        [macos] a kulcskarikában
        [windows] a Windows Hitelesítőadat-kezelőben
       *[linux] a bejelentkezési kulcstartóban
    }.
settings-ai-key-save = Mentés
settings-ai-key-forget = Elfelejtés
settings-ai-model = Modell
settings-ai-model-default = Alapértelmezett
settings-ai-model-detail = A modellek, amelyeket ez a szolgáltató kínál Önnek.
settings-ai-models-loading = Modellek betöltése…
settings-ai-models-unavailable = Nincs modell
settings-ai-models-none = Nem kínál modelleket.
settings-ai-models-none-local = Még nincs modell. Töltsön le egyet, majd kattintson a Frissítés gombra.
settings-ai-models-no-runtime = Semmi sem fut. Indítsa el az Ollamát vagy az LM Studiót, majd kattintson a Frissítés gombra.
settings-ai-models-no-key = Előbb mentse el az API-kulcsát.
settings-ai-models-refused = A kulcsot elutasították.
settings-ai-refresh = Frissítés
settings-ai-limit = Válasz hosszkorlátja
settings-ai-limit-detail = Legfeljebb ennyit írhat egy modell egy válaszba, tokenben mérve, a gondolkodását is beleértve. Emelje meg, ha a válaszok abbamaradnak, mielőtt elkészülnének.
settings-ai-cli-program = Program
settings-ai-cli-missing = Nem található. Telepítse és jelentkezzen be, majd nyissa meg ezt újra.
settings-ai-cli-model-detail = Az alapértelmezett az a modell, amelyet a Claude Code választ. A többi mindig az adott fajta legújabb modellje.
settings-ai-codex-model-detail = A modell, amelyet a Codex választ Önnek.
settings-ai-claude-code-note = A saját Claude Code-ján keresztül fut, az Ön Claude-előfizetésével és az Anthropic feltételei szerint. A Nimbra soha nem olvassa be a bejelentkezését, és nem ad neki eszközöket.
settings-ai-codex-note = A saját Codexén keresztül fut, az Ön ChatGPT-előfizetésével vagy kulcsával és az OpenAI feltételei szerint. A Nimbra soha nem olvassa be a bejelentkezését, és leállítja, ha eszközt próbál használni.
settings-ai-gemini-note = Kulcsot a Google AI Studióban kaphat, egy olyan Cloud-projektből, amelyben be van kapcsolva a számlázás. A Google ingyenes szintjén az elküldött tartalmat a Google felhasználhatja termékei fejlesztésére, és az ellenőrei elolvashatják.
settings-ai-antigravity-model-detail = A modellek, amelyeket az Antigravity kínál. Az alapértelmezett az, amelyet ő maga választ.
settings-ai-antigravity-note = A saját Antigravityjén keresztül fut, az Ön Google-fiókjával vagy kulcsával és a Google feltételei szerint. A Nimbra soha nem olvassa be a bejelentkezését, és leállítja, ha eszközt próbál használni. Az 1.5.1-es vagy újabb verzió kell hozzá.
settings-ai-try = Kipróbálás
settings-ai-try-detail = Kijavít egy rövid mondatot, hogy kiderüljön, válaszol-e.
settings-ai-try-button = Kipróbálás
settings-ai-try-running = Kérdezés…
# { $answer }: the model's answer.
settings-ai-try-worked = Működik: „{ $answer }”
settings-ai-facts = Hogyan működik
settings-ai-fact-server = A Nimbrának nincs MI-szolgáltatása, és nincs közbeiktatott szervere: közvetlenül az Ön által választott szolgáltatóval beszél, a saját kulcsával vagy bejelentkezésével.
settings-ai-fact-review = A modell semmit nem küld el, nem helyez át és nem módosít. Minden választ először Ön lát, és Ön dönti el, mit tart meg.
settings-ai-fact-tools = A modellek csak a szöveget kapják meg, amelyről kérdez: eszközöket, fájlokat és más leveleket nem.

## The reader's card

ai-card-summary = Összefoglaló
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Fordítás · { $language }
ai-card-thinking = Gondolkodik…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] { $count } levele alapján
   *[other] { $count } levele alapján
}
ai-card-copy = Másolás
ai-card-again = Újra
ai-card-close = Bezárás
ai-card-open-settings = Beállítások megnyitása
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Ez elküldi a beszélgetést ide: { $provider }, annak feltételei szerint. Csak egyszer kérdezünk rá.
ai-card-continue = Folytatás
ai-card-cancel = Mégsem
ai-menu-summarize = Összefoglalás
ai-menu-translate = Üzenet lefordítása
ai-menu-translate-to = Fordítás erre a nyelvre…
ai-language-search = Nyelvek keresése
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Fordítás erre a nyelvre: „{ $language }”
ai-review-go = Mehet

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Írássegéd
ai-menu-write = Írás…
ai-menu-reply = Válasz…
ai-menu-tone = Hangnem módosítása…
ai-menu-ask = Kérés…
ai-menu-back = Vissza
ai-action-write = Írás
ai-action-reply = Válasz
ai-action-improve = Javítás
ai-action-fix-grammar = Nyelvtani javítás
ai-action-shorten = Rövidítés
ai-action-expand = Bővítés
ai-action-ask = Kérés
ai-tone-friendlier = Barátságosabb
ai-tone-more-formal = Hivatalosabb
ai-tone-more-direct = Közvetlenebb
ai-tone-more-confident = Magabiztosabb
ai-card-title = Írássegéd
ai-ask-write = Mit írjon?
ai-ask-reply = Mi legyen a válaszban? (nem kötelező)
ai-ask-ask = Min változtasson?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Elfogadás
ai-chip-decline = Udvarias elutasítás
ai-chip-more-time = Több idő kérése
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Ez elküldi, amit írt, és a beszélgetést, amelyre válaszol, ide: { $provider }, annak feltételei szerint. Csak egyszer kérdezünk rá.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Ez elküldi, amit írt, a beszélgetést, amelyre válaszol, és legfeljebb 10 korábban elküldött levelét, példaként arra, hogyan ír, ide: { $provider }, annak feltételei szerint. Csak egyszer kérdezünk rá.
ai-review-nothing = Előbb írjon valamit, vagy jelölje ki a módosítandó szöveget.
ai-review-replace = Csere
ai-review-insert = Beszúrás
ai-review-apply-tip = Beillesztés az üzenetbe
ai-review-stop = Leállítás
ai-review-discard = Elvetés

## What went wrong (`AiError`)

ai-error-not-set-up = Az írássegéd még nincs beállítva: válasszon szolgáltatót és modellt itt: Beállítások › MI.
ai-error-bad-endpoint = Ez a cím nem használható. Használjon https:// címet, vagy http:// címet csak ezen a { -device }.
ai-error-unreachable = Semmi sem válaszolt. Fut a modell, és van internetkapcsolat?
ai-error-unauthorized = A kulcsot vagy a bejelentkezést elutasították.
ai-error-rate-limited = A szolgáltató túlterhelt, vagy elérte az előfizetése korlátját. Próbálja újra később.
ai-error-no-such-model = Ez a modell nem érhető el. Válasszon másikat itt: Beállítások › MI.
ai-error-too-long = Ez túl hosszú ehhez a modellhez.
ai-error-provider = A szolgáltató most nem tudott válaszolni.
ai-error-bad-answer = A választ nem sikerült beolvasni.
ai-error-cli-missing = A program nincs telepítve ott, ahol a Nimbra keresi.
ai-error-cli-signed-out = Nincs bejelentkezve. Nyissa meg egy terminálban, és előbb jelentkezzen be.
ai-error-tool-refused = Eszközt próbált használni, ezért a Nimbra leállította.
ai-error-cli-outdated = Ez a verzió túl régi a Nimbrához. Frissítse, majd próbálja újra.
ai-error-cli-extras = Hookok vagy MCP-szerverek vannak beállítva benne, amelyek elindulhatnak, mielőtt a Nimbra leállíthatná őket. Távolítsa el őket, vagy válasszon másik szolgáltatót.
ai-error-timed-out = Nem érkezett válasz időben.
ai-error-cancelled = Leállítva.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = A válasz elérte a korlátot ({ $limit } token), és abbamaradt, mielőtt elkészült volna.
ai-limit-change = Korlát módosítása
