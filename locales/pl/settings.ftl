# Settings › General

settings-language = Język
settings-language-detail = Menu, ustawienia i komunikaty. Systemowy używa języka ustawionego na twoim { -device }.
settings-language-system = Systemowy

# The sections, in the sidebar and as each page's title.
settings-tab-general = Ogólne
settings-tab-accounts = Konta
settings-tab-appearance = Wygląd
settings-tab-reading = Czytanie
settings-tab-composing = Pisanie
settings-tab-notifications = Powiadomienia
settings-tab-privacy = Prywatność i ochrona
settings-tab-assistants = Asystenci MCP
settings-tab-shortcuts = Skróty
settings-tab-about = Informacje
settings-tab-diagnostics = Diagnostyka
settings-sections-a11y = Sekcje ustawień

settings-cancel = Anuluj

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Bez nazwy
settings-address-name-placeholder = Jan Kowalski
settings-always-bcc-placeholder = archiwum@example.com
settings-alias-name-placeholder = Nazwa
settings-search = Szukaj ustawień
settings-shortcuts-search = Szukaj skrótów

# Settings search results.
settings-search-empty = Brak pasujących ustawień

# Settings › Diagnostics

settings-diagnostics-detail = Raport o tym, jak działa Nimbra, pomocny przy problemie takim jak konto, które nie kończy się wczytywać. Powstaje na tym komputerze i nigdzie nie trafia, dopóki go nie wyślesz lub nie skopiujesz. Adresy, hasła i logowania są ukryte i nie ma w nim żadnej twojej poczty.
settings-diagnostics-making = Tworzenie raportu…
settings-diagnostics-email = Wyślij do pomocy technicznej
# { $address } is support's email address.
settings-diagnostics-emailed = W głównym oknie otwarto wiadomość do { $address } z raportem w załączniku. Opisz, co się stało, i wyślij ją.
settings-diagnostics-copy = Kopiuj
settings-diagnostics-copied = Skopiowano. Wklej go w wiadomości do { $address } lub w zgłoszeniu na GitHubie.
settings-diagnostics-log = Pokaż plik dziennika
settings-diagnostics-refresh = Odśwież
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Raport o tym, jak działa Nimbra, pomocny przy problemie takim jak konto, które nie kończy się wczytywać. Powstaje na tym komputerze i nigdzie nie trafia, dopóki go nie wyślesz lub nie skopiujesz.
settings-diagnostics-private = Adresy, hasła i logowania są ukryte i nie ma w nim żadnej twojej poczty.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Raport utworzony
settings-diagnostics-mailbox = Pokazana skrzynka
settings-diagnostics-state-sample = Przykładowa poczta
settings-diagnostics-state-signed-out = Wylogowano
settings-diagnostics-state-signing-in = Logowanie
settings-diagnostics-state-loading = Wczytywanie
settings-diagnostics-state-loaded = Wczytana
settings-diagnostics-state-failed = Błąd
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Czeka na serwer, { $count } próba
        [few] Czeka na serwer, { $count } próby
        [many] Czeka na serwer, { $count } prób
       *[other] Czeka na serwer, { $count } próby
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Nie ma jeszcze kont
settings-diagnostics-shown = Pokazane
settings-diagnostics-all-kept = Wszystko zachowane
settings-diagnostics-downloading = Pobieranie
settings-diagnostics-paused = Wstrzymane
settings-diagnostics-stopped = Zatrzymane
settings-diagnostics-not-started = Nie rozpoczęto
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } wątek
        [few] { $count } wątki
        [many] { $count } wątków
       *[other] { $count } wątku
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = od { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Ostatni błąd: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Czeka na wysłanie
settings-diagnostics-changes =
    { $n ->
        [one] { $count } zmiana
        [few] { $count } zmiany
        [many] { $count } zmian
       *[other] { $count } zmiany
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Zatrzymane raz
        [few] Zatrzymane { $count } razy z rzędu
        [many] Zatrzymane { $count } razy z rzędu
       *[other] Zatrzymane { $count } razy z rzędu
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Ostatnia próba: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Dziennik
settings-diagnostics-lines =
    { $n ->
        [one] { $count } wiersz
        [few] { $count } wiersze
        [many] { $count } wierszy
       *[other] { $count } wiersza
    }
settings-diagnostics-no-log = Na tym systemie nie ma dziennika.
settings-diagnostics-log-empty = Dziennik jest pusty.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Zawijaj wiersze
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Wyczyść dziennik
settings-diagnostics-clear-title = Wyczyścić dziennik?
settings-diagnostics-clear-detail = Dziennik Nimbry na tym komputerze zostanie opróżniony, a nowe wiersze zaczną się od teraz. Tego nie można cofnąć.
settings-diagnostics-clear-confirm = Wyczyść
settings-diagnostics-clear-failed = Nie udało się wyczyścić dziennika.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Zablokowani nadawcy
settings-blocked-what = Ich poczta trafia prosto pod etykietę Zablokowane, oznaczona jako przeczytana, i nigdy nie powiadamia.
settings-blocked-how = Aby kogoś zablokować, otwórz jego wiadomość i wybierz Zablokuj w menu ⋯ tej wiadomości.
settings-blocked-none = Nikt nie jest zablokowany
settings-blocked-unblock = Odblokuj
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Brak

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS nie ustawił Nimbry jako domyślnej aplikacji pocztowej. Spróbuj ponownie za chwilę.
        [windows] Windows nie ustawił Nimbry jako domyślnej aplikacji pocztowej. Spróbuj ponownie za chwilę.
       *[linux] Twój system nie ustawił Nimbry jako domyślnej aplikacji pocztowej. Spróbuj ponownie za chwilę.
    }

# The dialog before removing an account.
settings-sign-out = Wyloguj się
# { $email } is the account's address.
settings-sign-out-title = Wylogować się z { $email }?
settings-sign-out-detail = Nimbra wyloguje się z niego i usunie jego pocztę zapisaną na tym { -device }. Poczta na serwerze i twoje pozostałe konta pozostaną bez zmian.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Wyłącz konto
settings-account-turn-on = Włącz konto
# The switch's tip when the account is the only one on.
settings-account-last-on = Co najmniej jedno konto pozostaje włączone

# Settings › General

settings-login = Otwieraj Nimbrę po zalogowaniu
settings-check-every = Sprawdzaj nową pocztę
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Zapisuj załączniki w
settings-save-downloads = Pobrane
# The choice that picks a folder (before one is picked).
settings-save-other = Inny…
settings-save-ask = Pytaj za każdym razem
# The button of the system's folder picker.
settings-save-choose = Wybierz
# { $folder } is the folder's name.
settings-save-ask-detail = Pyta przy każdym pliku, zaczynając od folderu { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Pokazuj Nimbrę na pasku menu
       *[other] Trzymaj Nimbrę w zasobniku systemowym
    }
settings-tray-detail =
    { $os ->
        [macos] Z ikony na pasku menu otworzysz Nimbrę, sprawdzisz pocztę lub ją zakończysz.
       *[other] Po zamknięciu okna Nimbra działa dalej w zasobniku systemowym, sprawdza pocztę i powiadamia cię. Zakończysz ją z menu ikony.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Twoje środowisko pulpitu nie ma zasobnika systemowego, w którym Nimbra mogłaby zostać, więc zamknięcie okna kończy Nimbrę.
settings-auto-update = Uaktualniaj automatycznie
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Co kilka godzin sprawdza nową wersję na nimbra.me, pobiera ją w tle i prosi o ponowne uruchomienie. Sprawdzanie nie wysyła niczego poza samym zapytaniem.
        [windows] Co kilka godzin sprawdza nową wersję w wydaniach Nimbry na GitHubie, pobiera ją w tle i prosi o ponowne uruchomienie. Sprawdzanie nie wysyła niczego poza samym zapytaniem.
       *[linux] Co kilka godzin sprawdza nową wersję na nimbra.me i ją proponuje. Twój system instaluje ją ze źródła pakietów Nimbry, a potem uruchamiasz ją ponownie. Sprawdzanie nie wysyła niczego poza samym zapytaniem.
    }
settings-mail-app = Domyślna aplikacja pocztowa
settings-mail-app-make-default = Ustaw jako domyślną
settings-mail-app-windows = Otwiera Ustawienia systemu Windows, gdzie wybierzesz Nimbrę dla poczty.

# Settings › Accounts

settings-account-add = Dodaj konto
settings-no-account = Brak kont
settings-drag-to-reorder = Przeciągnij, aby zmienić kolejność
# Tooltips of an account's photo.
settings-account-choose-picture = Wybierz zdjęcie
settings-account-remove-picture = Usuń zdjęcie
settings-account-sign-in-again = Zaloguj się ponownie
settings-account-sign-in-again-tip = Zaloguj się nowym hasłem lub kluczem API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nowy token
settings-account-new-token-tip = Zaloguj się nowym tokenem API
settings-account-photo-sign-in-tip = Aby pokazać zdjęcie z Microsoftu
settings-account-photo-microsoft = Pokaż zdjęcie z Microsoftu
settings-account-photo-microsoft-detail = Kliknij powyżej Zaloguj się ponownie, aby Microsoft je udostępnił. Do tego czasu możesz wybrać własne zdjęcie.
settings-account-photo-google = Pokaż zdjęcie z Google
settings-account-photo-google-detail = Zezwól raz w przeglądarce na dostęp do podstawowego profilu, na tym samym koncie.
settings-account-photo-allow = Zezwól
settings-account-photo-letter = Litera zamiast zdjęcia?
settings-account-photo-letter-detail = Google daje ten obraz każdej aplikacji. Twoje zdjęcie wymaga włączenia People API w projekcie Google Cloud Nimbry.
settings-account-photo-check-again = Sprawdź ponownie
settings-account-photo-none = Google nie ma zdjęcia dla tego konta
settings-account-photo-none-detail = Jeśli zdjęcie jest ustawione, administrator Workspace może je ukrywać przed aplikacjami.

# Settings › Appearance

settings-theme = Motyw
settings-theme-system = Systemowy
settings-theme-light = Jasny
settings-theme-dark = Ciemny
settings-colors = Kolory
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Własne
settings-custom-start = Zacznij od
settings-custom-start-detail = Kopiuje jasne i ciemne kolory zestawu, aby je dalej zmieniać
settings-custom-start-pick = Wybierz…
settings-custom-editing = Edycja
settings-custom-editing-detail = Motyw jasny i ciemny mają własne kolory
settings-custom-background = Tło
settings-custom-text = Tekst
settings-custom-sidebar = Pasek boczny
settings-custom-sidebar-text = Tekst paska bocznego
settings-custom-icons = Ikony paska bocznego
settings-custom-icons-detail = Foldery i etykiety każdy we własnym kolorze lub wszystkie w kolorze tekstu paska bocznego
settings-custom-icons-color = Wielobarwne
settings-custom-icons-plain = Jeden kolor
settings-custom-accent = Akcent
settings-custom-gradient-end = Koniec gradientu
settings-custom-alert = Usuwanie i alerty
settings-custom-star = Gwiazdki i przypomnienia
settings-custom-done = Gotowe
settings-custom-hex-detail = Kolor hex lub jeden z tych
settings-custom-low-contrast = Część tekstu może być trudna do odczytania na tle
settings-custom-send = Wyślij
settings-interface-size = Rozmiar interfejsu
settings-interface-size-detail = Wszystko w oknach Nimbry ({ -alt }{ -mod }+ i { -alt }{ -mod }−)
settings-follow-text-size = Używaj rozmiaru tekstu systemu
settings-follow-text-size-detail = Rozmiar interfejsu rośnie wraz z rozmiarem tekstu ustawionym w ustawieniach dostępności systemu
settings-text-size = Rozmiar tekstu poczty
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Tekst twoich wiadomości: { $size } ({ -mod }+ i { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Zwiększony rysuje tekst i krawędzie wyraźniej. Systemowy działa według ustawień dostępności systemu.
settings-contrast-system = Systemowy
settings-contrast-increased = Zwiększony
settings-scrollbars = Pokazuj paski przewijania
settings-scrollbars-detail = Pasek obok każdej przewijanej listy i wiadomości: widać, gdzie jesteś, a przeciągając go, przewijasz.
settings-app-icon = Ikona aplikacji
settings-inbox-type = Typ skrzynki
settings-inbox-default = Domyślny
settings-inbox-starred-first = Najpierw z gwiazdką
settings-reading-pane = Panel odczytu
settings-pane-right = Obok listy
settings-pane-no-split = Bez podziału
settings-density = Gęstość
settings-density-default = Domyślna
settings-density-comfortable = Wygodna
settings-density-compact = Zwarta
settings-separation = Między wiadomościami
settings-separation-none = Nic
settings-separation-lines = Linie
settings-separation-stripes = Paski
settings-subject-own-line = Temat w osobnym wierszu
settings-subject-own-line-detail = Na liście wiadomości początek wiadomości jest pod tematem.
settings-two-line-preview = Podgląd w dwóch wierszach
settings-two-line-preview-detail = Pod tematem początek wiadomości zajmuje dwa wiersze, w wysokości jednego.
settings-unread-stand-out = Wyróżniaj nieprzeczytane wiadomości
settings-unread-stand-out-detail = Nieprzeczytane pogrubione, przeczytane stonowane.
settings-account-colors = Kolory kont
settings-account-colors-detail = Na liście kilku kont, takiej jak Wszystkie odebrane, wąski pasek po lewej stronie każdej wiadomości pokazuje kolor jej konta.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Słońce i księżyc
settings-inbox-zero-classic = Klasyczny
settings-row-buttons = Przyciski przy wątku, do czterech
settings-row-button-done = Oznacz jako gotowe
settings-row-button-snooze = Odłóż
settings-row-button-remind = Przypomnij, jeśli nie będzie odpowiedzi
settings-row-button-read = Oznacz jako przeczytane lub nieprzeczytane
settings-row-button-star = Oznacz gwiazdką
settings-row-button-trash = Przenieś do kosza
settings-row-button-spam = Zgłoś spam
settings-newest-first = Najnowsza wiadomość na górze
settings-newest-first-detail = Wątki otwierają się z najnowszą wiadomością na górze.
settings-conversations = Grupuj wiadomości w wątki
settings-conversations-detail = Odpowiedzi są razem w jednym wierszu. Po wyłączeniu lista pokazuje każdą wiadomość osobno.
settings-pictures = Zdjęcia profilowe

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Mały
settings-text-size-default = Domyślny
settings-text-size-medium = Średni
settings-text-size-large = Duży
settings-text-size-extra-large = Bardzo duży
settings-text-size-huge = Ogromny
settings-text-size-largest = Największy
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Rozmiar tekstu: { $size }
settings-text-size-back-to-default = Przywróć domyślny

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatyczna
settings-app-icon-nimbra-light = Nimbra jasna
settings-app-icon-nimbra-dark = Nimbra ciemna
settings-app-icon-daybreak = Świt
settings-app-icon-borealis = Zorza
settings-app-icon-ember = Żar
settings-app-icon-tide = Przypływ
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Papier
settings-app-icon-full-moon = Pełnia
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luksus
settings-app-icon-blue-moon = Błękitny księżyc
settings-app-icon-lunar-tide = Księżycowy przypływ
settings-app-icon-starlight = Blask gwiazd
settings-app-icon-detail = Widoczna { -dock }, także gdy Nimbra jest zamknięta.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakty
settings-apple-contacts = Kontakty Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Spróbuj ponownie
settings-contacts-allow = Zezwól na dostęp
settings-contacts-open-settings = Otwórz Ustawienia systemowe
settings-encrypted-dns = Szyfrowany DNS
settings-encrypted-dns-detail = Wyszukiwanie zdjęć idzie do 1.1.1.1 przez HTTPS.

# Settings › Reading

settings-mark-read = Oznaczaj jako przeczytane
settings-mark-read-opened = Po otwarciu
settings-mark-read-after =
    { $n ->
        [one] Po { $n } sekundzie
        [few] Po { $n } sekundach
        [many] Po { $n } sekundach
       *[other] Po { $n } sekundy
    }
settings-mark-read-manually = Ręcznie
settings-space-next-unread = Spacja otwiera następną nieprzeczytaną
settings-space-next-unread-detail = Na końcu wiadomości spacja przechodzi do następnej nieprzeczytanej konwersacji.
settings-original = Pokazuj oryginalne formatowanie
settings-original-detail = Naciśnij ⇧V, aby przełączyć jedną wiadomość.
settings-images = Wczytuj zdalne obrazy
settings-images-detail = Obrazy mogą zdradzić nadawcom, że ich wiadomość została otwarta.
settings-images-from = Zawsze wczytuj obrazy od
settings-images-from-what = Ich zdalne obrazy wczytują się nawet przy wyłączonych obrazach, jeśli wiadomość dowodzi, że pochodzi od nich.
settings-images-from-how = Aby dodać nadawcę lub domenę, wybierz „Zawsze od” pod „Wczytaj obrazy” w jednej z ich wiadomości.
settings-images-from-none = Jeszcze nikogo
settings-images-from-remove = Usuń
settings-reader-images = Pokazuj obrazy w widoku czytnika
settings-reader-images-detail = Wyłącz, aby czytać bez rozpraszania. Obrazy w wiadomości nadal możesz pokazać.
settings-dark-emails = Przyciemniaj wiadomości w ciemnym motywie
settings-dark-emails-detail = Zdjęcia zachowują swoje kolory.

# Settings › Composing

settings-undo-send = Cofnij wysłanie
settings-undo-send-off = Wył.
settings-quote = Dołączaj oryginał w odpowiedziach
settings-done-after-answer = Oznacz jako gotowe po odpowiedzi lub przekazaniu
settings-done-after-answer-detail = Po wysłaniu wątek opuszcza Odebrane, tak jak przy Gotowe.
settings-send-from = Wysyłaj nowe wiadomości z
settings-send-from-detail = Używane we Wszystkich odebranych i dla linków z innych aplikacji. Na pojedynczym koncie używany jest jego własny adres.

# Settings › Composing › Addresses

settings-addresses = Adresy
settings-addresses-no-account = Dodaj konto, aby wysyłać z jego innych adresów.
settings-addresses-account = Konto
settings-addresses-account-gmail = Adresy, z których to konto może wysyłać, tak jak wymienia je Gmail.
settings-addresses-account-jmap = Adresy, z których to konto może wysyłać, tak jak wymienia je jego serwer, oraz te, które dodasz.
settings-addresses-account-other = Inne adresy, z których to konto wysyła. Odpowiedź wychodzi z adresu, na który wysłano wiadomość.
settings-addresses-name = Twoje imię i nazwisko
settings-addresses-name-detail = Poczta z tego adresu wychodzi z nim, np. „Jan Kowalski <jan@kowalski.pl>”. Zostaw puste, aby wysyłać sam adres.
settings-always-bcc = Zawsze UDW
settings-always-bcc-detail = Każda wiadomość wysłana z tego konta, także odpowiedzi i przekazania, trafia na te adresy jako UDW. Oddziel je przecinkami. Z wiadomości usuniesz adres w polu UDW.
# { $address } is where replies go.
settings-addresses-reply-to = Odpowiedzi trafiają na { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Z Gmaila
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Przez { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Z: { $server }
settings-addresses-gmail-default = Od niego zaczynają się nowe wiadomości, tak jak w Gmailu.
settings-addresses-remove = Usuń adres
settings-addresses-unaligned = Gmail wysyła z niego przez własne serwery, więc niektórzy odbiorcy mogą uznać to za spam. W Gmailu wysyłaj go przez jego własny serwer SMTP albo dodaj Gmaila do rekordów SPF i DKIM jego domeny.
settings-addresses-add-gmail = Dodaj adres
settings-addresses-add-gmail-detail = Gmail najpierw sprawdza, czy jest twój. Nimbra go pobierze, gdy będzie gotowy.
settings-addresses-open-gmail = Otwórz ustawienia Gmaila
settings-addresses-add = Dodaj
# Under the card of addresses.
settings-addresses-caption-gmail = Pochodzą z ustawienia „Wyślij jako” w Gmailu i są z nim zgodne. Gmail wysyła z adresu dopiero wtedy, gdy zostanie tam potwierdzony.
settings-addresses-caption-jmap = Najpierw dodaj adres jako tożsamość w ustawieniach dostawcy. Nimbra go pobierze, gdy będzie gotowy, i wyśle z wpisanego adresu tylko wtedy, gdy obejmuje go jakaś tożsamość.
settings-addresses-caption-other = Najpierw skonfiguruj adres u swojego dostawcy poczty. Nimbra wysyła z niego przez serwer tego konta, a serwer, który go nie zna, może odrzucić wiadomość lub wysłać ją z twojego własnego adresu.
# Why an address typed in could not be added.
settings-addresses-not-an-address = To nie jest adres e-mail.
settings-addresses-own-address = To jest własny adres tego konta.
settings-addresses-already-there = Ten adres już tu jest.

# Settings › Composing › Signatures

settings-signatures = Podpisy
settings-signatures-by-address = Podpisy według adresu
settings-signature-gmail-own = Gmail ma podpis dla tego adresu. Użyj go jako domyślnego dla konta.
settings-signature-use-gmail = Użyj podpisu Gmaila
settings-signature-use-gmail-tip = Dodaje podpis, który Gmail ma dla tego adresu
settings-signature-account-default = Domyślny dla konta
settings-signature-none = Bez podpisu
settings-signatures-no-account = Dodaj konto, aby nadać mu podpisy.
settings-signatures-account = Każde konto ma swoje podpisy oraz te wspólne dla wszystkich.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = { $n ->
        [one] Konto może mieć { $n } podpis.
        [few] Konto może mieć { $n } podpisy.
        [many] Konto może mieć { $n } podpisów.
       *[other] Konto może mieć { $n } podpisu.
    }
settings-signature-new = Nowy podpis
settings-signature-sent-with = Wysłano z Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Domyślny
settings-signature-make-default = Ustaw jako domyślny
settings-signature-none-detail-empty = Wiadomości z tego konta nie mają podpisu. Utwórz go przyciskiem Nowy podpis.
settings-signature-none-detail = Wiadomości z tego konta zaczynają się bez podpisu. Wybierz go w edytorze, gdy zechcesz.
settings-signature-shared = Używaj we wszystkich kontach
settings-signature-shared-detail = Ten sam podpis we wszystkich twoich kontach. Zmiana tutaj pojawi się w każdym z nich.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nazwa
settings-signature-delete = Usuń podpis
# The editor's three forms.
settings-signature-text = Tekst
settings-signature-html = HTML
settings-signature-preview = Podgląd
settings-signature-mode-a11y = Format podpisu
settings-signature-text-hint = Formatowany jak wiadomość: { -mod }B, { -mod }I, { -mod }U oraz { -mod }K dla linków.
settings-signature-html-hint = Skrypty, formularze i niebezpieczne linki są usuwane przy zapisie.
settings-signature-preview-hint = Obrazy są przechowywane na tym { -device }.
settings-signature-refresh-images = Odśwież obrazy
settings-signature-ai-tip = Utwórz z pomocą w pisaniu
settings-signature-ai-placeholder = Opisz swój podpis: imię i nazwisko, stanowisko, telefon, linki…
settings-signature-ai-change = Poproś o zmianę: mniejszy, link, dwie kolumny…
settings-signature-ai-hint = Powiedz, co ma zawierać: imię i nazwisko, stanowisko, firmę, telefon, stronę i kolory. Dla logo podaj jego adres https://. Każda odpowiedź zastępuje podpis, a Cofnij przywraca poprzedni.
settings-signature-ai-go = Utwórz
settings-signature-ai-stop = Zatrzymaj
settings-signature-ai-writing = Piszę Twój podpis…
settings-signature-ai-notice = To wysyła Twoją prośbę i obecny podpis do { $provider }, na jego warunkach. Zapytamy tylko raz.
settings-signature-ai-undo = Cofnij
settings-signature-ai-undo-tip = Wróć do podpisu sprzed zmiany przez pomoc w pisaniu
settings-signature-html-only = Ten podpis zawiera HTML, którego edytor tekstu nie zachowa. Edytuj go w HTML.
settings-signature-edit-html = Edytuj w HTML
settings-signature-empty = Ten podpis jest pusty.
settings-signature-placeholder = Napisz swój podpis…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Obraz
settings-signature-picture-detail = Logo lub zdjęcie: PNG, JPEG, GIF albo WebP. Trafia do treści każdej wiadomości, nie jako załącznik. Trafia w miejsce kursora: przeciągnij, aby je przenieść, i kliknij, aby zmienić rozmiar.
settings-signature-picture-add = Dodaj obraz…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Dodawanie…
# The Open dialog's button.
settings-signature-picture-prompt = Wybierz
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Nie udało się odczytać pliku.
settings-signature-picture-too-large = Ten plik ma ponad 10 MB. Wybierz mniejszy.
settings-signature-picture-not-picture = Nimbra nie może użyć tego pliku. Wybierz obraz PNG, JPEG, GIF albo WebP.
settings-signature-picture-too-detailed = Ten obraz jest zbyt szczegółowy jak na podpis. Najlepiej sprawdzi się prostsze logo.
settings-signature-picture-not-saved = Nie udało się zapisać obrazu na tym { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Usunąć „{ $name }”?
settings-signature-delete-shared = Jest wspólny, więc stracą go wszystkie konta. Wysłane już wiadomości i wersje robocze zachowają go bez zmian.
settings-signature-delete-detail = Nowe wiadomości nie będą mogły go używać. Wysłane już wiadomości i wersje robocze zachowają go bez zmian.
settings-signature-delete-confirm = Usuń

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Klawisze jak w
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Jeden zmieniony względem układu { $preset }
        [few] { $n } zmienione względem układu { $preset }
        [many] { $n } zmienionych względem układu { $preset }
       *[other] { $n } zmienione względem układu { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Przywrócić wszystkie skróty?
settings-shortcuts-reset-confirm = Przywróć
settings-shortcuts-reset-own =
    { $n ->
        [one] Jedyny zmieniony przez ciebie skrót wróci do swoich klawiszy.
        [few] { $n } zmienione przez ciebie skróty wrócą do swoich klawiszy.
        [many] { $n } zmienionych przez ciebie skrótów wróci do swoich klawiszy.
       *[other] { $n } zmienionego przez ciebie skrótu wróci do swoich klawiszy.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Jedyny zmieniony przez ciebie skrót wróci do klawiszy z układu { $preset }.
        [few] { $n } zmienione przez ciebie skróty wrócą do klawiszy z układu { $preset }.
        [many] { $n } zmienionych przez ciebie skrótów wróci do klawiszy z układu { $preset }.
       *[other] { $n } zmienionego przez ciebie skrótu wróci do klawiszy z układu { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Użyć skrótów z układu { $preset }?
settings-shortcuts-preset-confirm = Użyj układu { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Jedyny zmieniony przez ciebie skrót też dostanie klawisze z układu { $preset }.
        [few] { $n } zmienione przez ciebie skróty też dostaną klawisze z układu { $preset }.
        [many] { $n } zmienionych przez ciebie skrótów też dostanie klawisze z układu { $preset }.
       *[other] { $n } zmienionego przez ciebie skrótu też dostanie klawisze z układu { $preset }.
    }

# Settings › Notifications

settings-notify = Powiadamiaj o nowej poczcie
settings-mute-new-mail = Wycisz powiadomienia o nowych wiadomościach
settings-mute-spaces = Wycisz przestrzenie
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Wyłączone dla Nimbry w { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Wyślij test
settings-notification-testing = Czekam na system…
settings-notification-failed = Nie można wysłać powiadomienia. Sprawdź ustawienia systemowe.
settings-guide-ask = Pozwól na powiadomienia o nowej poczcie
settings-guide-ask-detail = { -device } zapyta, czy Nimbra może wysyłać Ci powiadomienia.
settings-guide-allow = Poproś o zgodę
settings-guide-prompt = Czekam na zgodę
settings-guide-prompt-detail = Wybierz „Pozwól” w prośbie systemu { -os }.
settings-guide-checking = Sprawdzanie ustawień powiadomień…
settings-guide-bundle = Otwórz Nimbra.app, aby skonfigurować powiadomienia.
settings-guide-unavailable = Brak dostępu do ustawień powiadomień
settings-guide-manual = Otwórz Ustawienia systemowe › Powiadomienia › Nimbra, a potem wróć tutaj.
settings-guide-blocked = Powiadomienia Nimbry są wyłączone na tym urządzeniu ({ -device })
settings-guide-still-blocked = Powiadomienia są nadal wyłączone w Ustawieniach systemowych
settings-guide-still-quiet = Banery są nadal wyłączone w Ustawieniach systemowych
settings-guide-allow-detail = W Ustawieniach systemowych › Powiadomienia › Nimbra włącz „Pozwalaj na powiadomienia”. Wróć tutaj, aby przetestować.
settings-guide-quiet = Banery są wyłączone
settings-guide-banner-detail = W Ustawieniach systemowych › Powiadomienia › Nimbra wybierz „Banery” lub „Alerty”. Wróć tutaj, aby przetestować.
settings-guide-open = Otwórz Ustawienia systemowe
settings-guide-check = Sprawdź ponownie
settings-guide-ready = Powiadomienia są dozwolone
settings-guide-sample = To jest testowe powiadomienie z Nimbry.
settings-guide-test-detail = Wyślij testowy baner bez używania Twojej poczty.
settings-guide-confirm = Czy widzisz testowy baner?
settings-guide-seen = Tak, widzę
settings-guide-not-seen = Nie
settings-guide-done = Powiadomienia działają
settings-guide-missing = Sprawdź Skupienie i banery
settings-guide-focus = W Centrum sterowania sprawdź, czy tryb skupienia nie wycisza Nimbry. W Ustawieniach systemowych › Powiadomienia › Nimbra wybierz „Banery” lub „Alerty”. Potem spróbuj ponownie.
settings-notify-about = Powiadamiaj o
settings-notify-inbox = Odebrane
settings-notify-all-folders = Wszystkie foldery
settings-notify-all-folders-detail = Także twoje własne foldery i etykiety. Nigdy Spam, Kosz ani Wysłane.
settings-sound = Odtwarzaj dźwięk
settings-sound-hear = Posłuchaj
settings-notification-pictures = Pokazuj zdjęcia nadawców
settings-notification-buttons = Przyciski powiadomień
settings-badge = Plakietka na ikonie aplikacji
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Pokazuj liczbę nieprzeczytanych na pasku menu
settings-menu-bar-count-off = Aby tego użyć, włącz Pokazuj Nimbrę na pasku menu w sekcji Ogólne.
settings-badge-counts = Liczby na plakietce
settings-badge-spaces = Przestrzenie na plakietce

# Settings › Privacy & Security

settings-mail-here = Poczta na tym { -device }
settings-keep-mail = Przechowuj pocztę na tym { -device } przez
settings-keep-mail-every = Dla wszystkich kont. Konto może mieć własne ustawienie na swojej stronie w sekcji Konta.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } tydzień
        [few] { $n } tygodnie
        [many] { $n } tygodni
       *[other] { $n } tygodnia
    }
settings-keep-months =
    { $n ->
        [one] { $n } miesiąc
        [few] { $n } miesiące
        [many] { $n } miesięcy
       *[other] { $n } miesiąca
    }
settings-keep-years =
    { $n ->
        [one] { $n } rok
        [few] { $n } lata
        [many] { $n } lat
       *[other] { $n } roku
    }
settings-keep-everything = Zawsze
settings-clear = Wyczyść pocztę przechowywaną na tym { -device }
settings-clear-detail = Twoja poczta zostaje na serwerze i w razie potrzeby zostanie pobrana ponownie.
settings-clear-detail-contacts = Twoja poczta zostaje na serwerze i w razie potrzeby zostanie pobrana ponownie. To, co Nimbra przechowuje z Kontaktów Apple, też zostanie usunięte, a Kontakty Apple zostaną wyłączone.
settings-clear-button = Wyczyść
# Privacy's Clear: every account's mail.
settings-clear-all-button = Wyczyść wszystko
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Kliknij ponownie, aby wyczyścić
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Zajęte na tym { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } na 1 koncie
        [few] { $messages } na { $accounts } kontach
        [many] { $messages } na { $accounts } kontach
       *[other] { $messages } na { $accounts } konta
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } wiadomość
        [few] { $count } wiadomości
        [many] { $count } wiadomości
       *[other] { $count } wiadomości
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = To konto · { $size }
settings-storage-other-accounts = Inne konta · { $size }
settings-storage-other-apps = Inne aplikacje · { $size }
settings-storage-free = Wolne · { $free } z { $total }
settings-usage-counts = Anonimowe statystyki użycia
settings-usage-counts-detail = Każde uruchomienie wysyła jedno zliczenie z wersją aplikacji i systemu { -os }: bez ID, bez adresu, nic o twojej poczcie. Dzięki temu wiemy, ile osób używa Nimbry.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Szyfrowanie na dysku
settings-fact-encrypted-detail =
    { $os ->
        [macos] Poczta na tym { -device } jest zabezpieczona kluczem przechowywanym tylko w twoim pęku kluczy.
        [windows] Poczta na tym { -device } jest zabezpieczona kluczem przechowywanym tylko w Menedżerze poświadczeń Windows.
       *[linux] Poczta na tym { -device } jest zabezpieczona kluczem przechowywanym tylko w twojej bazie kluczy logowania.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Logowania w pęku kluczy
        [windows] Logowania w Menedżerze poświadczeń
       *[linux] Logowania w bazie kluczy
    }
settings-fact-sign-ins-detail = Hasła i logowania nigdy nie są zapisywane w pliku.
settings-fact-scopes = Tylko to, co potrzebne
settings-fact-scopes-detail = Nimbra prosi o odczyt, porządkowanie i wysyłanie. O trwałe usuwanie pyta raz.
settings-fact-safe = Bezpieczne wyświetlanie poczty
settings-fact-safe-detail = Skrypty nigdy się nie uruchamiają, a linki otwierają się w przeglądarce. O zdalnych obrazach, które mogą zdradzić nadawcom, że ich wiadomość została otwarta, decydujesz w Ustawienia › Czytanie.
settings-shortcuts-how = Kliknij skrót, aby go zmienić. Esc anuluje.
settings-shortcuts-search-clear = Wyczyść
settings-shortcuts-no-match = Brak pasujących skrótów
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nic nie nazywa się „{ $query }”. Spróbuj innego słowa.
settings-shortcuts-reset-all = Przywróć wszystkie skróty
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Wpisz skrót
settings-shortcuts-no-key = Brak klawisza
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Przywróć
settings-shortcuts-replace = Zastąp
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } i { $two }
settings-shortcuts-more = { $one }, { $two } i jeszcze { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Jego klawisze ({ $key }) są teraz używane przez: { $names }. Odzyskać je?
settings-shortcuts-replace-question = { $key } jest używany przez: { $names }. Zastąpić?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Użyj tu klawisza z ⌘ lub ⌃, aby nigdy nie wpisywał się do wiadomości.
       *[other] Użyj tu klawisza z Ctrl, aby nigdy nie wpisywał się do wiadomości.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } to { $name } i nie można tego zmienić.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Wersja { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Wersja { $version } · { $status }
settings-about-restart = Uruchom ponownie, aby uaktualnić
settings-about-update-now = Uaktualnij teraz
settings-about-updating = Uaktualnianie…
settings-about-check = Sprawdź uaktualnienia
settings-about-checking = Sprawdzanie…
settings-about-website = Odwiedź witrynę
# Opens the newsletter question again.
settings-about-news = Otrzymuj nowości o Nimbrze
settings-about-privacy = Prywatność
settings-about-terms = Warunki

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Zdjęcie z karty osoby w twoich kontaktach. Odczytywane na tym { -device } i nigdzie nie wysyłane.
settings-source-business = Logo firm
settings-source-business-detail = Własne logo firmy, tylko w poczcie, która na pewno od niej pochodzi.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Zdjęcie ustawione przez daną osobę w Gravatarze. Gravatar otrzymuje skrót jej adresu, który można z nim powiązać, oraz twój adres IP.
settings-source-website = Ikony witryn
settings-source-website-detail = Ikona witryny firmy nadawcy. Ta witryna widzi twój adres IP.
settings-source-google = Ikony Google
settings-source-google-detail = Ta sama ikona, którą przechowuje Google, dla witryn odrzucających aplikacje. Google widzi domenę nadawcy i twój adres IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Obraz
settings-signature-image-alt = Obraz: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Edytuj konto
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nazwa
settings-account-nickname-detail = Wyświetlana na pasku bocznym zamiast adresu. Nigdy nie jest wysyłana.
settings-account-color = Kolor
settings-account-color-detail = Barwi zaznaczenie na pasku bocznym, gdy wyświetlane jest to konto.
settings-account-avatar-color = Kolor awatara
settings-account-avatar-color-detail = Za Twoimi inicjałami wszędzie tam, gdzie nie ma zdjęcia, także w Twojej poczcie.
settings-mailbox-behaviors = Działanie skrzynek
settings-mailbox-behavior = Działanie skrzynki
settings-mailbox-archive = Archiwum
settings-mailbox-trash = Kosz
settings-mailbox-spam = Spam
settings-mailbox-sent = Wysłane
settings-mailbox-drafts = Wersje robocze
settings-mailbox-server = Domyślny serwera
settings-mailbox-default = { $name } (domyślny)
settings-mailbox-all-mail = Wszystkie
settings-mailbox-gmail-detail = Archiwizowanie może też dodać etykietę. Gmail zachowuje własny Kosz, Spam, Wysłane i Wersje robocze.
settings-mailbox-missing = Wybranego folderu nie ma już na serwerze, więc używany jest domyślny.
settings-mailbox-emptied = Opróżnienie trwale usuwa wszystko w tym folderze.
settings-mailbox-trash-title = Użyć „{ $folder }” jako Kosz?
settings-mailbox-spam-title = Użyć „{ $folder }” jako Spam?
settings-mailbox-use-trash = Użyj jako Kosz
settings-mailbox-use-spam = Użyj jako Spam
# The group title above signing in again.
settings-account-sign-in = Logowanie
settings-account-change-servers = Zmień serwery
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Przychodzący { $incoming }, wychodzący { $outgoing }. Zmień je lub hasło: Nimbra sprawdzi je przed zapisaniem.
settings-account-token-detail = Loguje się tokenem API z Fastmail. Utwórz nowy, jeśli stary przestał działać.
settings-account-password-detail = Loguje się hasłem lub kluczem API.
settings-account-sign-in-microsoft = Loguje się przez Microsoft w przeglądarce.
settings-account-sign-in-google = Loguje się przez Google w przeglądarce.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Udostępnione skrzynki
settings-account-shared-detail = Skrzynki, do których masz pełny dostęp w Microsoft 365, na przykład support@. Są widoczne na pasku bocznym w sekcji Udostępnione.
settings-account-shared-add = Dodaj
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Sprawdzanie…
settings-account-shared-remove = Usuń udostępnioną skrzynkę
# The group title above the account's mail on this device.
settings-account-storage = Pamięć
settings-account-storage-here = Na tym { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, najstarsza: { $date }
settings-account-storage-nothing = Jeszcze nic nie zapisano
settings-account-clear = Wyczyść pocztę tego konta
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Zwalnia około { $size }. Poczta zostaje na serwerze i w razie potrzeby zostanie pobrana ponownie. Konto pozostaje zalogowane.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Wczytywanie…
settings-assistants-on = Pozwól asystentom używać Nimbry
settings-assistants-on-detail = Claude, Cursor i inne aplikacje obsługujące MCP mają dostęp do kont, na które zezwolisz poniżej. Nic nie jest udostępniane, dopóki nie wybierzesz poziomu dla konta.
settings-assistants-accounts = Konta
settings-assistants-live = Teraz korzystają z Nimbry
settings-assistants-off = Wyłączone
settings-assistants-read = Odczyt
settings-assistants-triage = Porządkowanie
settings-assistants-drafts = Wersje robocze
settings-assistants-send = Wysyłanie
settings-assistants-off-detail = Asystenci nie widzą tego konta.
settings-assistants-read-detail = Asystenci mogą wyszukiwać i czytać jego pocztę oraz załączniki.
settings-assistants-triage-detail = Także archiwizować, przenosić do kosza, oznaczać gwiazdką lub etykietą i oznaczać pocztę jako przeczytaną lub nieprzeczytaną.
settings-assistants-drafts-detail = Także pisać wersje robocze. Są one tylko zapisywane w Wersjach roboczych.
settings-assistants-send-detail = Także prosić o wysłanie wersji roboczej. Nimbra pokazuje ci każdą wiadomość i wysyła ją tylko po twoim „tak”.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Pliki na tym { -device }
settings-assistants-files-label = Dołączanie do wersji roboczych
settings-assistants-files-none = Nic
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Wybierz folder…
settings-assistants-files-any = Dowolny plik
settings-assistants-files-none-detail = Asystenci mogą dołączać tylko pliki z Twojej poczty i pliki tekstowe, które sami napiszą.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Pliki w folderze { $folder } i w folderach w nim.
settings-assistants-files-any-detail = Dowolny plik, który możesz otworzyć, z wyjątkiem plików ukrytych i tego, co system i aplikacje zachowują dla siebie.
settings-assistants-files-any-warning = Asystent może dołączyć do wersji roboczej dowolny Twój plik, także gdy każe mu to e-mail. Przed wysłaniem sprawdź każdy plik.
# The button of the system's folder picker.
settings-assistants-files-choose = Zezwól
settings-assistants-connect-title = Połącz asystenta
settings-assistants-claude-code = Uruchom to raz w terminalu, aby dodać Nimbrę do Claude Code.
settings-assistants-copy = Kopiuj
settings-assistants-copied = Skopiowano. Wklej to tam, gdzie prosi o to asystent.
settings-assistants-connect = Połącz
settings-assistants-disconnect = Rozłącz
settings-assistants-connected = Aplikacja { $name } jest połączona z Nimbrą.
settings-assistants-not-connected = Dodaje Nimbrę do ustawień aplikacji { $name }.
settings-assistants-not-installed = Aplikacja { $name } nie jest jeszcze skonfigurowana na tym komputerze.
settings-assistants-restart-app = Połączono. Uruchom aplikację ponownie, aby zobaczyć w niej Nimbrę.
settings-assistants-removed = Rozłączono.
settings-assistants-status-connected = Połączono
settings-assistants-status-ready = Nie połączono
settings-assistants-status-missing = Nie zainstalowano
settings-assistants-other = Inna aplikacja
settings-assistants-other-detail = Każdej aplikacji, która uruchamia lokalny serwer MCP, podaj to polecenie.
settings-assistants-clients = Asystenci, którym już odpowiedziano
settings-assistants-allowed = Zezwolono
settings-assistants-refused = Nie zezwolono
settings-assistants-forget = Zapomnij
settings-assistants-activity = Ostatnia aktywność
settings-assistants-activity-all = Cała aktywność
settings-assistants-clear = Wyczyść aktywność
settings-assistants-clear-detail = Usuwa zapis tego, co robili asystenci. Nie cofa niczego, co zrobili.
settings-assistants-clear-button = Wyczyść
settings-assistants-clear-armed = Kliknij ponownie, aby wyczyścić
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }: przejrzano twoje konta
settings-assistants-did-mailboxes = { $name }: wyświetlono listę skrzynek
settings-assistants-did-list = { $name }: wyświetlono listę wątków
settings-assistants-did-search = { $name }: przeszukano twoją pocztę
settings-assistants-did-read = { $name }: przeczytano wątek
settings-assistants-did-open = { $name }: sprawdzono, co masz otwarte
settings-assistants-did-attachments = { $name }: przejrzano załączniki
settings-assistants-did-change = { $name }: uporządkowano wątki
settings-assistants-did-draft = { $name }: napisano wersję roboczą
settings-assistants-did-edit-draft = { $name }: zmieniono wersję roboczą
settings-assistants-did-delete-draft = { $name }: usunięto wersję roboczą
settings-assistants-did-send = { $name }: poproszono o wysłanie wersji roboczej
settings-assistants-no-activity = Na razie nic.
settings-assistants-was-refused = Odmówiono
settings-assistants-failed = Nie powiodło się
settings-assistants-facts = Prywatność i bezpieczeństwo
settings-assistants-fact-provider-title = Twoja poczta trafia do dostawcy asystenta
settings-assistants-fact-provider = Poczta, którą czyta asystent, jest przetwarzana na warunkach tego dostawcy. Nimbra nigdy nie używa twojej poczty do trenowania.
settings-assistants-fact-send-title = Zatwierdzasz każdą wiadomość
settings-assistants-fact-send = Nic nie zostanie wysłane bez twojego „tak” w Nimbrze, a przez kilka sekund po wysłaniu nadal możesz to cofnąć.
settings-assistants-fact-never-title = Niektóre rzeczy pozostają niedostępne
settings-assistants-fact-never = Asystenci nigdy nie mogą trwale usunąć poczty, zmienić filtrów ani ustawień, ani zobaczyć twoich danych logowania.
settings-assistants-fact-injection-title = Poczta może zawierać polecenia
settings-assistants-fact-injection = E-mail może próbować wydawać asystentowi polecenia. Daj każdemu kontu tylko taki poziom, jakiego potrzebuje.
settings-sidebar = Pasek boczny
settings-sidebar-inbox-stays = Przy jednym koncie to droga do odebranych, więc zostaje.
settings-sidebar-hidden-row = Pokazuj wiersz z ukrytymi skrzynkami
settings-sidebar-hidden-row-detail = Kończy sekcję wierszem „Ukryte: 4”, by na chwilę je pokazać. Gdy jest wyłączone, włącz je ponownie tutaj.
settings-smime = S/MIME
settings-smime-certificate = Certyfikat
settings-smime-certificate-detail = Podpisuj swoją pocztę i czytaj pocztę zaszyfrowaną dla ciebie. Zaimportuj swój certyfikat jako plik .p12 lub .pfx.
settings-smime-import = Importuj…
settings-smime-import-prompt = Importuj
settings-smime-import-button = Importuj
settings-smime-cancel = Anuluj
settings-smime-password = Hasło do { $file }
settings-smime-password-detail = Hasło, z którym wyeksportowano plik. Nimbra zapisuje certyfikat do { -secrets }, nigdy nie przechowuje pliku ani jego hasła.
settings-smime-password-placeholder = Hasło
settings-smime-issued = Wystawca: { $issuer }, ważny do { $date }
settings-smime-remove = Usuń
settings-smime-remove-ask = Usunąć certyfikat dla { $address }?
settings-smime-remove-detail = Poczta zaszyfrowana dla tego certyfikatu nie otworzy się na tym { -device }, dopóki nie zaimportujesz go ponownie.
settings-smime-sign = Podpisuj nowe wiadomości
settings-smime-sign-detail = Odbiorcy widzą, że wiadomość jest od ciebie i nie została zmieniona.
settings-smime-encrypt = Szyfruj nowe wiadomości
settings-smime-encrypt-detail = Tylko odbiorcy z certyfikatem mogą je przeczytać. Nimbra ma certyfikat odbiorcy, gdy ten wyśle ci podpisaną wiadomość.
settings-smime-unreadable = Nie udało się odczytać tego pliku.
settings-smime-wrong-password = To hasło nie otwiera pliku.
settings-smime-no-key = Plik zawiera certyfikat, ale nie zawiera klucza prywatnego. Wyeksportuj go ponownie razem z kluczem.
settings-smime-not-for-mail = Ten certyfikat nie służy do podpisywania ani szyfrowania poczty.
settings-smime-not-for-address = Ten certyfikat dotyczy innego adresu niż adres tego konta.
settings-smime-expired = Ten certyfikat wygasł.
settings-smime-keychain = Nie udało się zapisać certyfikatu do { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Klucz
settings-openpgp-key-detail = Podpisuj swoją pocztę i czytaj pocztę zaszyfrowaną dla ciebie. Utwórz klucz albo zaimportuj swój jako plik .asc, .gpg lub .key.
settings-openpgp-create = Utwórz klucz
settings-openpgp-creating = Tworzenie…
settings-openpgp-import = Importuj…
settings-openpgp-import-prompt = Importuj
settings-openpgp-import-button = Importuj
settings-openpgp-cancel = Anuluj
settings-openpgp-passphrase = Hasło do { $file }
settings-openpgp-passphrase-detail = Ten klucz jest chroniony hasłem. Nimbra pyta o nie raz i zapisuje klucz do { -secrets }, nigdy nie przechowuje pliku ani jego hasła.
settings-openpgp-passphrase-placeholder = Hasło
settings-openpgp-fingerprint = Odcisk { $fingerprint }
settings-openpgp-details = { $algorithm }, utworzony { $created }
settings-openpgp-details-expires = { $algorithm }, utworzony { $created }, wygasa { $expires }
settings-openpgp-public = Klucz publiczny
settings-openpgp-public-detail = Udostępnij go, aby inni mogli szyfrować do ciebie pocztę i sprawdzać twój podpis.
settings-openpgp-export = Eksportuj…
settings-openpgp-backup = Kopia zapasowa klucza tajnego
settings-openpgp-backup-detail = Każdy, kto ma ten plik, może czytać pocztę zaszyfrowaną dla ciebie i podpisywać się jako ty. Przechowuj go w bezpiecznym miejscu.
settings-openpgp-backup-button = Utwórz kopię…
settings-openpgp-backup-passphrase = Hasło do kopii zapasowej
settings-openpgp-backup-passphrase-detail = Chroni plik. Będzie potrzebne, aby ponownie zaimportować klucz. Zostaw puste, aby zapisać klucz bez hasła.
settings-openpgp-backup-file = tajny
settings-openpgp-save = Zapisz…
settings-openpgp-saved = Zapisano { $name }.
settings-openpgp-not-saved = Nie udało się zapisać pliku: { $error }
settings-openpgp-remove = Usuń
settings-openpgp-remove-ask = Usunąć klucz OpenPGP dla { $address }?
settings-openpgp-remove-detail = Poczta zaszyfrowana dla tego klucza nie otworzy się na tym { -device }, dopóki nie zaimportujesz go ponownie. Jeśli to jego jedyna kopia, najpierw utwórz kopię zapasową.
settings-openpgp-scheme = Nowe wiadomości używają
settings-openpgp-scheme-detail = To konto ma certyfikat S/MIME i klucz OpenPGP. Wybierz, czym mają być podpisywane i szyfrowane nowe wiadomości.
settings-openpgp-sign = Podpisuj nowe wiadomości przez OpenPGP
settings-openpgp-sign-detail = Odbiorcy widzą, że wiadomość jest od ciebie i nie została zmieniona.
settings-openpgp-encrypt = Szyfruj nowe wiadomości przez OpenPGP
settings-openpgp-encrypt-detail = Mogą je przeczytać tylko odbiorcy, których klucz OpenPGP ma Nimbra.
settings-openpgp-unreadable = Ten plik nie jest kluczem OpenPGP.
settings-openpgp-wrong-passphrase = To hasło nie odblokowuje klucza.
settings-openpgp-no-secret = To jest klucz publiczny. Zaimportuj klucz tajny, aby podpisywać i czytać zaszyfrowaną pocztę.
settings-openpgp-not-for-address = Ten klucz dotyczy innego adresu niż adres tego konta.
settings-openpgp-unusable = Ten klucz wygasł, został unieważniony albo nie da się go użyć.
settings-openpgp-keychain = Nie udało się zapisać klucza do { -secrets }.
settings-openpgp-not-created = Nie udało się utworzyć klucza: { $error }
settings-openpgp-people = Klucze OpenPGP innych osób
settings-openpgp-people-detail = Klucze, którymi Nimbra szyfruje pocztę do innych osób i sprawdza ich podpisy.
settings-openpgp-people-import-title = Zaimportuj klucz publiczny
settings-openpgp-people-empty = Nie ma jeszcze kluczy
settings-openpgp-people-empty-detail = Nimbra dodaje klucz, gdy go zaimportujesz, znajdziesz podczas pisania albo dodasz z wiadomości.
settings-openpgp-people-added =
    { $count ->
        [one] Dodano { $count } klucz.
        [few] Dodano { $count } klucze.
        [many] Dodano { $count } kluczy.
       *[other] Dodano { $count } klucza.
    }
settings-openpgp-origin-imported = Zaimportowany
settings-openpgp-origin-autocrypt = Z ich poczty
settings-openpgp-origin-wkd = Z ich domeny
settings-openpgp-origin-keyserver = Z keys.openpgp.org
settings-openpgp-origin-attached = Dołączony do wiadomości
settings-openpgp-origin-manual = Dodany przez ciebie
settings-openpgp-trust-unverified = Niezweryfikowany
settings-openpgp-trust-verified = Zweryfikowany
settings-openpgp-trust-changed = Zmieniony
settings-openpgp-verify = Zweryfikuj…
settings-openpgp-verify-ask = Porównaj ten odcisk z { $address }
settings-openpgp-verify-detail = Poproś tę osobę, aby odczytała ci swój, osobiście albo podczas rozmowy. Oznacz go jako zweryfikowany tylko wtedy, gdy każda grupa się zgadza.
settings-openpgp-mark-verified = Oznacz jako zweryfikowany
settings-openpgp-remove-key-ask = Usunąć klucz dla { $address }?
settings-openpgp-remove-key-detail = Poczty do { $address } nie da się zaszyfrować, dopóki Nimbra znów nie będzie mieć klucza dla tego adresu.
settings-attachment-reminder = Przypomnienie o załączniku
settings-attachment-reminder-detail = Przed wysłaniem pyta, gdy wiadomość wspomina o załączniku, ale go nie ma.
settings-compose-in-window = Otwieraj nowe wiadomości i odpowiedzi w nowym oknie
