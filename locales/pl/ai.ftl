# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Na tym { -device }
ai-provider-anthropic = API Anthropic
ai-provider-openai = API OpenAI
ai-provider-gemini = API Gemini
ai-provider-custom = Inna usługa
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Na tym { -device }

## Settings › AI

settings-tab-ai = AI
settings-ai-on = Pomoc w pisaniu
settings-ai-on-detail = Podsumowania, tłumaczenia i poprawki od wybranego przez ciebie modelu. Nimbra nie ma własnego serwera: zapytania trafiają tylko tam, gdzie wskażesz poniżej.
settings-ai-missing-model = Wybierz model poniżej. Do tego czasu Pomoc w pisaniu pozostaje ukryta w poczcie.
settings-ai-missing-key = Dodaj poniżej swój klucz API. Do tego czasu Pomoc w pisaniu pozostaje ukryta w poczcie.
settings-ai-missing-program = Program nie jest zainstalowany tam, gdzie szuka go Nimbra. Zainstaluj go i zaloguj się albo wybierz innego dostawcę. Do tego czasu Pomoc w pisaniu pozostaje ukryta w poczcie.
settings-ai-missing-address = Tego adresu nie można użyć: wymaga https albo zwykłego http do localhost. Dopóki nie zostanie poprawiony, Pomoc w pisaniu pozostaje ukryta w poczcie.
settings-ai-provider = Dokąd trafiają zapytania
settings-ai-provider-label = Dostawca
settings-ai-stays-local = Zostaje na tym { -device }: twoja poczta nigdzie nie jest wysyłana.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Wysyła pocztę, o którą pytasz, do: { $provider }, na jego warunkach.
settings-ai-voice = Pisz jak ja
settings-ai-voice-detail-local = Pokazuje modelowi do 10 wysłanych przez ciebie e-maili, żeby jego teksty brzmiały jak twoje. Zostają na tym { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Pokazuje modelowi do 10 wysłanych przez ciebie e-maili, żeby jego teksty brzmiały jak twoje. Są wysyłane z twoją prośbą do: { $provider }.
settings-ai-address = Adres
settings-ai-address-local-detail = Adres, pod którym Ollama, LM Studio, llama.cpp lub Jan nasłuchuje na tym { -device }.
settings-ai-address-detail = Adres usługi zgodny z OpenAI, zaczynający się od https://.
settings-ai-address-invalid = Użyj adresu https:// albo http:// na tym { -device }.
settings-ai-detecting = Szukam Ollamy i LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Działa teraz: { $runtimes }
settings-ai-detected-none = Pod zwykłymi adresami nic nie działa.
settings-ai-install-hint = Zainstaluj Ollamę lub LM Studio, a potem pobierz model, na przykład qwen3.5:9b lub gemma4:12b.
settings-ai-key = Klucz API
settings-ai-key-placeholder = Wklej swój klucz API
settings-ai-key-detail = Zapisywany do { -secrets }, nigdy więcej nie jest wyświetlany.
settings-ai-key-optional = Tylko jeśli usługa go wymaga. Zapisywany do { -secrets }.
settings-ai-key-saved = Zapisano do { -secrets }.
settings-ai-key-save = Zapisz
settings-ai-key-forget = Zapomnij
settings-ai-model = Model
settings-ai-model-default = Domyślny
settings-ai-model-detail = Modele, które oferuje ci ten dostawca.
settings-ai-models-loading = Wczytywanie modeli…
settings-ai-models-unavailable = Brak modeli
settings-ai-models-none = Nie oferuje żadnych modeli.
settings-ai-models-none-local = Nie ma jeszcze modeli. Pobierz jakiś, a potem kliknij Odśwież.
settings-ai-models-no-runtime = Nic nie działa. Uruchom Ollamę lub LM Studio, a potem kliknij Odśwież.
settings-ai-models-no-key = Najpierw zapisz swój klucz API.
settings-ai-models-refused = Klucz został odrzucony.
settings-ai-refresh = Odśwież
settings-ai-limit = Limit długości odpowiedzi
settings-ai-limit-detail = Najwięcej, ile model może napisać w jednej odpowiedzi, w tokenach, łącznie z jego rozumowaniem. Zwiększ go, jeśli odpowiedzi urywają się przed końcem.
settings-ai-cli-program = Program
settings-ai-cli-missing = Nie znaleziono. Zainstaluj go i zaloguj się, a potem otwórz to ponownie.
settings-ai-cli-model-detail = Domyślny to model wybrany przez Claude Code. Pozostałe to zawsze jego najnowsze modele danego rodzaju.
settings-ai-codex-model-detail = Model, który wybiera dla ciebie Codex.
settings-ai-claude-code-note = Działa przez twoje Claude Code, w ramach twojego planu Claude i na warunkach Anthropic. Nimbra nigdy nie odczytuje twoich danych logowania i nie daje mu żadnych narzędzi.
settings-ai-codex-note = Działa przez twój Codex, w ramach twojego planu ChatGPT lub klucza i na warunkach OpenAI. Nimbra nigdy nie odczytuje twoich danych logowania i zatrzymuje go, gdy próbuje użyć narzędzia.
settings-ai-gemini-note = Klucz zdobędziesz w Google AI Studio, z projektu Cloud z włączonymi płatnościami. W bezpłatnym planie Google to, co wysyłasz, może służyć do ulepszania produktów Google i być czytane przez jego weryfikatorów.
settings-ai-antigravity-model-detail = Modele, które oferuje twój Antigravity. Domyślny to ten, który wybiera sam.
settings-ai-antigravity-note = Działa przez twój Antigravity, w ramach twojego konta Google lub klucza i na warunkach Google. Nimbra nigdy nie odczytuje twoich danych logowania i zatrzymuje go, gdy próbuje użyć narzędzia. Wymaga wersji 1.5.1 lub nowszej.
settings-ai-try = Wypróbuj
settings-ai-try-detail = Poprawia krótkie zdanie, aby sprawdzić, czy odpowiada.
settings-ai-try-button = Wypróbuj
settings-ai-try-running = Pytam…
# { $answer }: the model's answer.
settings-ai-try-worked = Działa: „{ $answer }”
settings-ai-facts = Jak to działa
settings-ai-fact-server = Nimbra nie ma usługi AI ani serwera pośredniczącego: łączy się prosto z wybranym przez ciebie dostawcą, przy użyciu twojego klucza lub logowania.
settings-ai-fact-review = Model niczego nie wysyła, nie przenosi ani nie zmienia. Najpierw widzisz każdą odpowiedź i decydujesz, co zachować.
settings-ai-fact-tools = Modele dostają tekst, o który pytasz, i nic więcej: żadnych narzędzi, plików ani innej poczty.

## The reader's card

ai-card-summary = Podsumowanie
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Tłumaczenie · { $language }
ai-card-thinking = Myślę…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] na wzór { $count } twojego e-maila
    [few] na wzór { $count } twoich e-maili
    [many] na wzór { $count } twoich e-maili
   *[other] na wzór { $count } twoich e-maili
}
ai-card-copy = Kopiuj
ai-card-again = Spróbuj ponownie
ai-card-close = Zamknij
ai-card-open-settings = Otwórz Ustawienia
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Ten wątek zostanie wysłany do: { $provider }, na jego warunkach. Zapytamy o to tylko raz.
ai-card-continue = Kontynuuj
ai-card-cancel = Anuluj
ai-menu-summarize = Podsumuj
ai-menu-translate = Przetłumacz wiadomość
ai-menu-translate-to = Przetłumacz na…
ai-language-search = Szukaj języków
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Przetłumacz na: „{ $language }”
ai-review-go = Dalej

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Pomoc w pisaniu
ai-menu-write = Napisz…
ai-menu-reply = Odpowiedz…
ai-menu-tone = Zmień ton…
ai-menu-ask = Poproś…
ai-menu-back = Wstecz
ai-action-write = Napisz
ai-action-reply = Odpowiedz
ai-action-improve = Ulepsz
ai-action-fix-grammar = Popraw gramatykę
ai-action-shorten = Skróć
ai-action-expand = Rozwiń
ai-action-ask = Poproś
ai-tone-friendlier = Przyjaźniej
ai-tone-more-formal = Bardziej formalnie
ai-tone-more-direct = Bardziej bezpośrednio
ai-tone-more-confident = Pewniej
ai-card-title = Pomoc w pisaniu
ai-ask-write = Co ma być napisane?
ai-ask-reply = Co ma zawierać odpowiedź? (opcjonalnie)
ai-ask-ask = Co zmienić?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Zaakceptuj
ai-chip-decline = Uprzejmie odmów
ai-chip-more-time = Poproś o więcej czasu
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Twój tekst i wątek, na który odpowiadasz, zostaną wysłane do: { $provider }, na jego warunkach. Zapytamy o to tylko raz.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Twój tekst, wątek, na który odpowiadasz, i do 10 wysłanych wcześniej e-maili jako przykłady tego, jak piszesz, zostaną wysłane do: { $provider }, na jego warunkach. Zapytamy o to tylko raz.
ai-review-nothing = Najpierw coś napisz albo zaznacz tekst do zmiany.
ai-review-replace = Zastąp
ai-review-insert = Wstaw
ai-review-apply-tip = Wstaw do wiadomości
ai-review-stop = Zatrzymaj
ai-review-discard = Odrzuć

## What went wrong (`AiError`)

ai-error-not-set-up = Pomoc w pisaniu nie jest jeszcze skonfigurowana: wybierz dostawcę i model w Ustawieniach › AI.
ai-error-bad-endpoint = Tego adresu nie można użyć. Użyj https:// albo http:// tylko na tym { -device }.
ai-error-unreachable = Nic nie odpowiedziało. Czy model działa i czy jesteś online?
ai-error-unauthorized = Klucz lub logowanie zostały odrzucone.
ai-error-rate-limited = Dostawca jest zajęty albo wyczerpano limit twojego planu. Spróbuj ponownie później.
ai-error-no-such-model = Ten model jest niedostępny. Wybierz inny w Ustawieniach › AI.
ai-error-too-long = To za długie dla tego modelu.
ai-error-provider = Dostawca nie mógł tym razem odpowiedzieć.
ai-error-bad-answer = Nie udało się odczytać odpowiedzi.
ai-error-cli-missing = Program nie jest zainstalowany tam, gdzie szuka go Nimbra.
ai-error-cli-signed-out = Nie jest zalogowany. Otwórz go w terminalu i najpierw się zaloguj.
ai-error-tool-refused = Próbował użyć narzędzia, więc Nimbra go zatrzymała.
ai-error-cli-outdated = Ta wersja jest za stara dla Nimbry. Zaktualizuj ją i spróbuj ponownie.
ai-error-cli-extras = Ma skonfigurowane hooki lub serwery MCP, które mogłyby się uruchomić, zanim Nimbra je zatrzyma. Usuń je albo wybierz innego dostawcę.
ai-error-timed-out = Brak odpowiedzi na czas.
ai-error-cancelled = Zatrzymano.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Odpowiedź osiągnęła limit { $limit } tokenów i urwała się przed końcem.
ai-limit-change = Zmień limit
