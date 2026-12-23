# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Overschakelen naar JMAP
accounts-convert-wait = Rond eerst concepten en wachtende wijzigingen af.
accounts-convert-later = Verwijder eerst geplande en uitgestelde berichten.
accounts-convert-failed = Overstappen lukte niet. IMAP is ongewijzigd.
accounts-convert-busy = De vorige overstap wordt nog afgerond. Probeer het zo opnieuw.
accounts-convert-restart = Herstart Nimbra om de vorige overstap af te ronden en probeer het dan opnieuw.
accounts-convert-save = Overstap onderbroken. IMAP-gegevens zijn bewaard.
accounts-check-jmap = Zoeken naar JMAP
accounts-checking-jmap = Zoeken naar JMAP…
accounts-jmap-missing = Deze server biedt geen JMAP.
accounts-jmap-unreachable = Kon de server niet bereiken om naar JMAP te zoeken.
accounts-jmap-found = Deze server biedt ook JMAP.
accounts-protocol = Protocol

accounts-no-microsoft = Dit account logt in met Microsoft, en dat is niet ingesteld op deze { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Voor een Gmail-account moet eerst inloggen met Google zijn ingesteld.
accounts-sign-in-other = Log in je browser in bij het andere account.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Er is geen account toegevoegd: { $error }
accounts-already-there = Dat account staat al in Nimbra.
accounts-picture-not-yet = Nimbra kan nog geen afbeelding voor dit account bewaren. Probeer het zo opnieuw.
# The button of the file picker for an account’s picture.
accounts-choose = Kies
accounts-continues-in-browser = Nimbra gaat verder in het hoofdvenster en in je browser.
accounts-allow-profile = Sta je profiel toe in je browser en kom dan terug.
accounts-photo-not-added = De foto is niet toegevoegd: { $error }
accounts-allow-deletion = Sta definitief verwijderen toe in je browser en kom dan terug.
accounts-nothing-deleted = Er is niets verwijderd: { $error }
accounts-cleared = De e-mail op deze { -device } is gewist. Die wordt opnieuw gedownload wanneer nodig.
accounts-still-sending = Er wordt nog een bericht van dit account verstuurd. Log zo opnieuw uit.
# { $email } is the account’s address.
accounts-removed = { $email } verwijderd. De e-mail ervan is van deze { -device } verwijderd.
# { $email } is the account’s address.
accounts-turned-off = { $email } staat uit. Zet het weer aan in Instellingen › Accounts.
accounts-still-sending-off = Er wordt nog een bericht van dit account verstuurd. Zet het zo opnieuw uit.
accounts-signed-out-other = Uitgelogd bij dat account. De e-mail ervan is van deze { -device } verwijderd.
accounts-signed-out = Uitgelogd. De e-mail op deze { -device } is verwijderd.
accounts-picture-not-opened = Nimbra kon dat bestand niet openen. Kies een andere afbeelding.
accounts-picture-not-read = Nimbra kon dat bestand niet lezen. Kies een andere afbeelding.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Standaard privé.
accounts-add-inbox = Voeg een inbox toe
accounts-add-another-inbox = Voeg nog een inbox toe
accounts-another-address = Ander adres
accounts-close = Sluit
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Accounts
accounts-add-account = Voeg account toe
accounts-card-google = Gmail en Google Workspace. Log in op de pagina van Google.
accounts-card-google-app-password = Gmail, met een appwachtwoord uit je Google-account.
accounts-card-microsoft = Outlook.com, Hotmail en Microsoft 365. Log in op de pagina van Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho of je eigen domein. Nimbra vindt de servers.
accounts-fastmail-title = Fastmail logt in met een API-token
accounts-fastmail-body = Maak er een aan in de instellingen van Fastmail, met toegang tot Mail en tot Email submission zodat Nimbra kan versturen. Je wachtwoord blijft bij Fastmail.
accounts-jmap-title = Deze server ondersteunt JMAP
accounts-jmap-body = Log in met je wachtwoord. Als je provider appwachtwoorden of API-sleutels aanbiedt, werkt een daarvan ook.
accounts-jmap-foreign = De JMAP-server die voor { $asked } is opgegeven, is { $name }, van een andere organisatie. Misschien doet iemand zich voor als je provider om je wachtwoord te krijgen. Ga alleen verder met die server als je provider hem je heeft gegeven.
accounts-make-api-token = Maak een API-token aan
accounts-google-review-title = Google beoordeelt Nimbra nog
accounts-google-review-body = Voeg tot die tijd Gmail toe met een appwachtwoord. Dat duurt een minuut en vereist dat verificatie in twee stappen aan staat.
accounts-make-app-password = Maak een appwachtwoord aan
accounts-make-app-specific-password = Maak een appspecifiek wachtwoord aan
accounts-step-by-step = Stap voor stap
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Liever IMAP?
accounts-use-password-instead = Gebruik liever een wachtwoord
accounts-use-imap-instead = Gebruik liever IMAP
accounts-takes-tokens = Deze server accepteert ook API-tokens.
accounts-use-token-instead = Gebruik liever een API-token
accounts-has-jmap = Deze server ondersteunt ook JMAP.
accounts-use-jmap-instead = Gebruik liever JMAP
accounts-manual-prompt = Ken je de serverinstellingen?
accounts-manual-setup = Handmatig instellen

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Wachtwoord
accounts-app-password = Appwachtwoord
accounts-api-token = API-token
accounts-user-name = Gebruikersnaam
accounts-jmap-server = JMAP-server
accounts-incoming = Inkomend (IMAP)
accounts-outgoing = Uitgaand (SMTP)
accounts-port = Poort
accounts-security = Beveiliging
accounts-smtp-own-login = Andere inloggegevens gebruiken voor de uitgaande server (SMTP)
accounts-password-hint = Wachtwoord of appwachtwoord
accounts-username-hint = Meestal je adres
# The Gmail form’s app password field.
accounts-app-password-hint = 16 letters van Google
accounts-token-hint = Plak de token hier
accounts-secret-hint = Wachtwoord, appwachtwoord of API-sleutel
accounts-back = Terug
accounts-help = Help
accounts-checking = Controleren…
accounts-add = Voeg toe

## What the form says under its fields.

accounts-finish-microsoft = Rond het inloggen bij Microsoft af in je browser…
accounts-checking-token = De server zoeken en de token controleren…
accounts-checking-jmap-password = De server zoeken en het wachtwoord controleren…
accounts-checking-password = De servers zoeken en het wachtwoord controleren…
accounts-kept-token = Bewaard in { $os ->
        [macos] de sleutelhanger van je Mac
        [windows] Windows Referentiebeheer
       *[linux] je aanmeldsleutelbos
    }. Trek de token op elk moment in bij Fastmail.
accounts-kept-jmap = Bewaard in { $os ->
        [macos] je sleutelhanger
        [windows] Windows Referentiebeheer
       *[linux] je aanmeldsleutelbos
    }. Inloggen in twee stappen vraagt om een appwachtwoord of API-sleutel.
accounts-kept-password = Bewaard in { $os ->
        [macos] de sleutelhanger van je Mac
        [windows] Windows Referentiebeheer
       *[linux] je aanmeldsleutelbos
    }. Inloggen in twee stappen vraagt om een appwachtwoord.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra kon de servers van dit account niet vinden. Controleer ze hierboven.
accounts-whole-address = Typ je volledige e-mailadres.
accounts-paste-token = Plak de API-token.
accounts-type-password = Typ het wachtwoord van het account.
accounts-smtp-login-missing = Typ de gebruikersnaam en het wachtwoord van de uitgaande server.
accounts-smtp-login-refused = De uitgaande (SMTP-)server accepteerde zijn gebruikersnaam en wachtwoord niet.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Accounts van { $provider } hebben de eigen inlog van { $provider } nodig, en die heeft Nimbra nog niet.
accounts-microsoft-off = Inloggen met Microsoft staat uit in deze previewversie.
accounts-microsoft-unreachable = De mailserver van Microsoft was niet bereikbaar. Controleer de verbinding en probeer het opnieuw.
accounts-no-jmap = Nimbra kon geen JMAP-server voor dit adres vinden. Controleer het adres, of voeg het toe onder Ander adres met een wachtwoord.
accounts-jmap-not-found = Nimbra kon geen JMAP-server voor dit adres vinden. Vul hierboven het adres van de server in, of schakel over naar IMAP.
accounts-jmap-server-missing = Typ het adres van de JMAP-server.
accounts-jmap-server-https = De JMAP-server moet HTTPS gebruiken.
accounts-jmap-server-invalid = Dat is geen geldig adres voor een JMAP-server.
accounts-google-app-password-only = Typ een appwachtwoord uit je Google-account. Nimbra kan inloggen met Google nog niet gebruiken voor nieuwe accounts.
accounts-server-unreachable = De server was niet bereikbaar. Controleer de verbinding en probeer het opnieuw.
accounts-icloud-custom-domain = iCloud logt een adres op je eigen domein in met je iCloud-adres, niet met dit adres. Typ dat hieronder als gebruikersnaam (het eindigt op @icloud.com, @me.com of @mac.com) en gebruik een appspecifiek wachtwoord van account.apple.com.
accounts-use-app-password-google = Gebruik een appwachtwoord uit je Google-account, niet je Google-wachtwoord.
accounts-use-app-password-yahoo = Yahoo accepteert hier alleen een appwachtwoord, niet je Yahoo-wachtwoord. Maak er een aan in de accountbeveiligingsinstellingen van Yahoo en plak het hier.
accounts-use-app-password-aol = AOL accepteert hier alleen een appwachtwoord, niet je AOL-wachtwoord. Maak er een aan in de accountbeveiligingsinstellingen van AOL en plak het hier.
accounts-use-app-password-apple = iCloud accepteert hier alleen een appspecifiek wachtwoord, niet het wachtwoord van je Apple Account. Maak er een aan op account.apple.com, onder Inloggen en beveiliging, en plak het hier.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}De server zei: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] De inkomende (IMAP-)server accepteerde dat wachtwoord niet.{ $reason } Controleer of IMAP aan staat voor het account, en gebruik bij inloggen in twee stappen een appwachtwoord.
       *[outgoing] De uitgaande (SMTP-)server accepteerde dat wachtwoord niet.{ $reason } Controleer of IMAP aan staat voor het account, en gebruik bij inloggen in twee stappen een appwachtwoord.
    }
accounts-server-not-reached = { $which ->
        [incoming] De inkomende (IMAP-)server was niet bereikbaar. Controleer de naam en poort.
       *[outgoing] De uitgaande (SMTP-)server was niet bereikbaar. Controleer de naam en poort.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] De inkomende (IMAP-)server: { $error }
       *[outgoing] De uitgaande (SMTP-)server: { $error }
    }
accounts-port-number = { $which ->
        [incoming] De inkomende poort is een getal, zoals 993 of 465.
       *[outgoing] De uitgaande poort is een getal, zoals 993 of 465.
    }
accounts-already-with-google = Dat adres staat al in Nimbra, met Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Het certificaat van de inkomende (IMAP-)server is voor een andere naam: { $name }. Nimbra kan die naam gebruiken en controleert het certificaat zoals altijd.
       *[outgoing] Het certificaat van de uitgaande (SMTP-)server is voor een andere naam: { $name }. Nimbra kan die naam gebruiken en controleert het certificaat zoals altijd.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] De inkomende (IMAP-)server voor { $asked } toonde een certificaat voor { $name }, dat van een andere organisatie is. Misschien doet iemand zich voor als je provider om je wachtwoord te krijgen. Ga alleen verder met die naam als je provider hem je heeft gegeven.
       *[outgoing] De uitgaande (SMTP-)server voor { $asked } toonde een certificaat voor { $name }, dat van een andere organisatie is. Misschien doet iemand zich voor als je provider om je wachtwoord te krijgen. Ga alleen verder met die naam als je provider hem je heeft gegeven.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] De inkomende (IMAP-)server op deze computer ({ $host }) heeft een eigen certificaat, zoals Proton Mail Bridge. Vertrouw het alleen als je zo’n programma hebt ingesteld. SHA-256: { $fingerprint }
       *[outgoing] De uitgaande (SMTP-)server op deze computer ({ $host }) heeft een eigen certificaat, zoals Proton Mail Bridge. Vertrouw het alleen als je zo’n programma hebt ingesteld. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = { $name } gebruiken
# The button under accounts-certificate-local.
accounts-certificate-trust = Dit certificaat vertrouwen
accounts-incoming-port-a11y = Poort, Inkomend (IMAP)
accounts-outgoing-port-a11y = Poort, Uitgaand (SMTP)
accounts-incoming-security-a11y = Beveiliging, Inkomend (IMAP)
accounts-outgoing-security-a11y = Beveiliging, Uitgaand (SMTP)
accounts-outgoing-user-name-a11y = Gebruikersnaam, Uitgaand (SMTP)
accounts-outgoing-password-a11y = Wachtwoord, Uitgaand (SMTP)
