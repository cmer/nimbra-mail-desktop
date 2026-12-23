# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Przełącz na JMAP
accounts-convert-wait = Najpierw dokończ wersje robocze i oczekujące zmiany.
accounts-convert-later = Najpierw usuń zaplanowane i odłożone wiadomości.
accounts-convert-failed = Nie udało się przejść. IMAP pozostaje bez zmian.
accounts-convert-busy = Poprzednie przejście jeszcze się kończy. Spróbuj ponownie za chwilę.
accounts-convert-restart = Uruchom Nimbrę ponownie, aby dokończyć poprzednie przejście, a potem spróbuj jeszcze raz.
accounts-convert-save = Przejście przerwane. Dane IMAP zachowano.
accounts-check-jmap = Sprawdź JMAP
accounts-checking-jmap = Sprawdzanie JMAP…
accounts-jmap-missing = Ten serwer nie oferuje JMAP.
accounts-jmap-unreachable = Nie udało się połączyć z serwerem, aby sprawdzić JMAP.
accounts-jmap-found = Ten serwer oferuje też JMAP.
accounts-protocol = Protokół

accounts-no-microsoft = To konto loguje się przez Microsoft, które nie jest skonfigurowane na tym { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Dodanie konta Gmail wymaga najpierw skonfigurowania logowania Google.
accounts-sign-in-other = Zaloguj się do drugiego konta w przeglądarce.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nie dodano konta: { $error }
accounts-already-there = To konto jest już w Nimbrze.
accounts-picture-not-yet = Nimbra nie może jeszcze zapisać zdjęcia dla tego konta. Spróbuj ponownie za chwilę.
# The button of the file picker for an account’s picture.
accounts-choose = Wybierz
accounts-continues-in-browser = Nimbra kontynuuje w swoim głównym oknie i w przeglądarce.
accounts-allow-profile = Zezwól na dostęp do profilu w przeglądarce, a potem wróć.
accounts-photo-not-added = Nie dodano zdjęcia: { $error }
accounts-allow-deletion = Zezwól na trwałe usuwanie w przeglądarce, a potem wróć.
accounts-nothing-deleted = Nic nie usunięto: { $error }
accounts-cleared = Wyczyszczono pocztę zapisaną na tym { -device }. W razie potrzeby zostanie pobrana ponownie.
accounts-still-sending = Wiadomość z tego konta jest nadal wysyłana. Wyloguj się ponownie za chwilę.
# { $email } is the account’s address.
accounts-removed = Usunięto { $email }. Jego poczta na tym { -device } została usunięta.
# { $email } is the account’s address.
accounts-turned-off = Wyłączono { $email }. Włączysz je ponownie w Ustawieniach › Konta.
accounts-still-sending-off = Wiadomość z tego konta jest nadal wysyłana. Wyłącz je ponownie za chwilę.
accounts-signed-out-other = Wylogowano z tego konta. Jego poczta na tym { -device } została usunięta.
accounts-signed-out = Wylogowano. Poczta zapisana na tym { -device } została usunięta.
accounts-picture-not-opened = Nimbra nie mogła otworzyć tego pliku. Wybierz inne zdjęcie.
accounts-picture-not-read = Nimbra nie mogła odczytać tego pliku. Wybierz inne zdjęcie.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Domyślnie prywatnie.
accounts-add-inbox = Dodaj skrzynkę
accounts-add-another-inbox = Dodaj kolejną skrzynkę
accounts-another-address = Inny adres
accounts-close = Zamknij
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Konta
accounts-add-account = Dodaj konto
accounts-card-google = Gmail i Google Workspace. Zaloguj się na stronie Google.
accounts-card-google-app-password = Gmail, z hasłem aplikacji z Konta Google.
accounts-card-microsoft = Outlook.com, Hotmail i Microsoft 365. Zaloguj się na stronie Microsoftu.
accounts-card-other = Fastmail, iCloud, Zoho lub własna domena. Nimbra znajdzie serwery.
accounts-fastmail-title = Fastmail loguje przez token API
accounts-fastmail-body = Utwórz go w ustawieniach Fastmaila z dostępem do poczty (Mail) i do wysyłania (Email submission), aby Nimbra mogła wysyłać. Twoje hasło zostaje w Fastmailu.
accounts-jmap-title = Ten serwer obsługuje JMAP
accounts-jmap-body = Zaloguj się hasłem. Jeśli twój dostawca tworzy hasła aplikacji lub klucze API, one też zadziałają.
accounts-jmap-foreign = Serwer JMAP podany dla { $asked } to { $name }, który należy do innej organizacji. Ktoś może podszywać się pod twojego dostawcę, aby zdobyć twoje hasło. Kontynuuj z tym serwerem tylko wtedy, gdy podał ci go dostawca.
accounts-make-api-token = Utwórz token API
accounts-google-review-title = Google wciąż weryfikuje Nimbrę
accounts-google-review-body = Do tego czasu dodaj Gmaila z hasłem aplikacji. To zajmuje minutę i wymaga włączonej weryfikacji dwuetapowej.
accounts-make-app-password = Utwórz hasło aplikacji
accounts-make-app-specific-password = Utwórz hasło dla aplikacji
accounts-step-by-step = Krok po kroku
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Wolisz IMAP?
accounts-use-password-instead = Użyj hasła
accounts-use-imap-instead = Użyj IMAP
accounts-takes-tokens = Ten serwer przyjmuje też tokeny API.
accounts-use-token-instead = Użyj tokenu API
accounts-has-jmap = Ten serwer obsługuje też JMAP.
accounts-use-jmap-instead = Użyj JMAP
accounts-manual-prompt = Znasz ustawienia serwera?
accounts-manual-setup = Skonfiguruj ręcznie

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Hasło
accounts-app-password = Hasło aplikacji
accounts-api-token = Token API
accounts-user-name = Nazwa użytkownika
accounts-jmap-server = Serwer JMAP
accounts-incoming = Przychodzący (IMAP)
accounts-outgoing = Wychodzący (SMTP)
accounts-port = Port
accounts-security = Zabezpieczenia
accounts-smtp-own-login = Użyj innego logowania dla serwera wychodzącego (SMTP)
accounts-password-hint = Hasło lub hasło aplikacji
accounts-username-hint = Zwykle twój adres
# The Gmail form’s app password field.
accounts-app-password-hint = 16 liter od Google
accounts-token-hint = Wklej tu token
accounts-secret-hint = Hasło, hasło aplikacji lub klucz API
accounts-back = Wstecz
accounts-help = Pomoc
accounts-checking = Sprawdzanie…
accounts-add = Dodaj

## What the form says under its fields.

accounts-finish-microsoft = Dokończ logowanie przez Microsoft w przeglądarce…
accounts-checking-token = Wyszukiwanie serwera i sprawdzanie tokenu…
accounts-checking-jmap-password = Wyszukiwanie serwera i sprawdzanie hasła…
accounts-checking-password = Wyszukiwanie serwerów i sprawdzanie hasła…
accounts-kept-token = Przechowywany { $os ->
        [macos] w pęku kluczy twojego Maca
        [windows] w Menedżerze poświadczeń Windows
       *[linux] w twojej bazie kluczy logowania
    }. Możesz go w każdej chwili unieważnić w Fastmailu.
accounts-kept-jmap = Przechowywane { $os ->
        [macos] w twoim pęku kluczy
        [windows] w Menedżerze poświadczeń Windows
       *[linux] w twojej bazie kluczy logowania
    }. Logowanie dwuetapowe wymaga hasła aplikacji lub klucza API.
accounts-kept-password = Przechowywane { $os ->
        [macos] w pęku kluczy twojego Maca
        [windows] w Menedżerze poświadczeń Windows
       *[linux] w twojej bazie kluczy logowania
    }. Logowanie dwuetapowe wymaga hasła aplikacji.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra nie znalazła serwerów tego konta. Sprawdź je powyżej.
accounts-whole-address = Wpisz pełny adres e-mail.
accounts-paste-token = Wklej token API.
accounts-type-password = Wpisz hasło do konta.
accounts-smtp-login-missing = Wpisz nazwę użytkownika i hasło serwera wychodzącego.
accounts-smtp-login-refused = Serwer wychodzący (SMTP) nie przyjął swojej nazwy użytkownika i hasła.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Konta { $provider } wymagają własnego logowania { $provider }, którego Nimbra jeszcze nie ma.
accounts-microsoft-off = Logowanie przez Microsoft jest wyłączone w tej wersji testowej.
accounts-microsoft-unreachable = Nie udało się połączyć z serwerem poczty Microsoftu. Sprawdź połączenie i spróbuj ponownie.
accounts-no-jmap = Nimbra nie znalazła serwera JMAP dla tego adresu. Sprawdź adres lub dodaj go w sekcji Inny adres z hasłem.
accounts-jmap-not-found = Nimbra nie znalazła serwera JMAP dla tego adresu. Wpisz jego adres powyżej lub przełącz na IMAP.
accounts-jmap-server-missing = Wpisz adres serwera JMAP.
accounts-jmap-server-https = Serwer JMAP musi używać HTTPS.
accounts-jmap-server-invalid = To nie jest prawidłowy adres serwera JMAP.
accounts-google-app-password-only = Wpisz hasło aplikacji z Konta Google. Nimbra nie może jeszcze używać logowania Google dla nowych kont.
accounts-server-unreachable = Nie udało się połączyć z serwerem. Sprawdź połączenie i spróbuj ponownie.
accounts-icloud-custom-domain = iCloud loguje adres we własnej domenie twoim adresem iCloud, a nie tym. Wpisz go poniżej jako nazwę użytkownika (kończy się na @icloud.com, @me.com lub @mac.com) i użyj hasła dla aplikacji z account.apple.com.
accounts-use-app-password-google = Użyj hasła aplikacji z Konta Google, a nie hasła Google.
accounts-use-app-password-yahoo = Yahoo przyjmuje tu tylko hasło aplikacji, a nie hasło Yahoo. Utwórz je w ustawieniach zabezpieczeń konta Yahoo i wklej tutaj.
accounts-use-app-password-aol = AOL przyjmuje tu tylko hasło aplikacji, a nie hasło AOL. Utwórz je w ustawieniach zabezpieczeń konta AOL i wklej tutaj.
accounts-use-app-password-apple = iCloud przyjmuje tu tylko hasło dla aplikacji, a nie hasło do Konta Apple. Utwórz je na account.apple.com, w sekcji Logowanie i bezpieczeństwo, i wklej tutaj.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Odpowiedź serwera: „{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Serwer przychodzący (IMAP) nie przyjął tego hasła.{ $reason } Sprawdź, czy IMAP jest włączony dla konta, a przy logowaniu dwuetapowym użyj hasła aplikacji.
       *[outgoing] Serwer wychodzący (SMTP) nie przyjął tego hasła.{ $reason } Sprawdź, czy IMAP jest włączony dla konta, a przy logowaniu dwuetapowym użyj hasła aplikacji.
    }
accounts-server-not-reached = { $which ->
        [incoming] Nie udało się połączyć z serwerem przychodzącym (IMAP). Sprawdź jego nazwę i port.
       *[outgoing] Nie udało się połączyć z serwerem wychodzącym (SMTP). Sprawdź jego nazwę i port.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Serwer przychodzący (IMAP): { $error }
       *[outgoing] Serwer wychodzący (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Port przychodzący to liczba, np. 993 lub 465.
       *[outgoing] Port wychodzący to liczba, np. 993 lub 465.
    }
accounts-already-with-google = Ten adres jest już w Nimbrze, przez Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Certyfikat serwera przychodzącego (IMAP) jest wystawiony na inną nazwę: { $name }. Nimbra może użyć tej nazwy i sprawdza certyfikat jak zwykle.
       *[outgoing] Certyfikat serwera wychodzącego (SMTP) jest wystawiony na inną nazwę: { $name }. Nimbra może użyć tej nazwy i sprawdza certyfikat jak zwykle.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Serwer przychodzący (IMAP) dla { $asked } pokazał certyfikat dla { $name }, który należy do innej organizacji. Ktoś może podszywać się pod twojego dostawcę, aby zdobyć twoje hasło. Kontynuuj z tą nazwą tylko wtedy, gdy podał ci ją dostawca.
       *[outgoing] Serwer wychodzący (SMTP) dla { $asked } pokazał certyfikat dla { $name }, który należy do innej organizacji. Ktoś może podszywać się pod twojego dostawcę, aby zdobyć twoje hasło. Kontynuuj z tą nazwą tylko wtedy, gdy podał ci ją dostawca.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Serwer przychodzący (IMAP) na tym komputerze ({ $host }) ma własny certyfikat, jak Proton Mail Bridge. Zaufaj mu tylko, jeśli taki program działa na tym komputerze. SHA-256: { $fingerprint }
       *[outgoing] Serwer wychodzący (SMTP) na tym komputerze ({ $host }) ma własny certyfikat, jak Proton Mail Bridge. Zaufaj mu tylko, jeśli taki program działa na tym komputerze. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Użyj { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Zaufaj temu certyfikatowi
accounts-incoming-port-a11y = Port, Przychodzący (IMAP)
accounts-outgoing-port-a11y = Port, Wychodzący (SMTP)
accounts-incoming-security-a11y = Zabezpieczenia, Przychodzący (IMAP)
accounts-outgoing-security-a11y = Zabezpieczenia, Wychodzący (SMTP)
accounts-outgoing-user-name-a11y = Nazwa użytkownika, Wychodzący (SMTP)
accounts-outgoing-password-a11y = Hasło, Wychodzący (SMTP)
