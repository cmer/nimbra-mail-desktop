# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Bytt til JMAP
accounts-convert-wait = Gjør først ferdig utkast og ventende endringer.
accounts-convert-later = Fjern først planlagte og slumrede meldinger.
accounts-convert-failed = Kunne ikke bytte. IMAP er uendret.
accounts-convert-busy = Det forrige byttet blir fortsatt fullført. Prøv igjen om litt.
accounts-convert-restart = Start Nimbra på nytt for å fullføre det forrige byttet, og prøv igjen.
accounts-convert-save = Byttet ble avbrutt. IMAP-data er beholdt.
accounts-check-jmap = Søk etter JMAP
accounts-checking-jmap = Søker etter JMAP …
accounts-jmap-missing = Denne serveren tilbyr ikke JMAP.
accounts-jmap-unreachable = Fikk ikke kontakt med serveren for å søke etter JMAP.
accounts-jmap-found = Denne serveren tilbyr også JMAP.
accounts-protocol = Protokoll

accounts-no-microsoft = Denne kontoen logger på med Microsoft, som ikke er satt opp på denne { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = For å legge til en Gmail-konto må Google-påloggingen settes opp først.
accounts-sign-in-other = Logg på den andre kontoen i nettleseren.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Ingen konto ble lagt til: { $error }
accounts-already-there = Den kontoen er allerede i Nimbra.
accounts-picture-not-yet = Nimbra kan ikke lagre et bilde for denne kontoen ennå. Prøv igjen om et øyeblikk.
# The button of the file picker for an account’s picture.
accounts-choose = Velg
accounts-continues-in-browser = Nimbra fortsetter i hovedvinduet og i nettleseren.
accounts-allow-profile = Gi tilgang til profilen din i nettleseren, og kom så tilbake.
accounts-photo-not-added = Bildet ble ikke lagt til: { $error }
accounts-allow-deletion = Tillat permanent sletting i nettleseren, og kom så tilbake.
accounts-nothing-deleted = Ingenting ble slettet: { $error }
accounts-cleared = Slettet e-posten som var lagret på denne { -device }. Den lastes ned igjen ved behov.
accounts-still-sending = En melding fra denne kontoen sendes fortsatt. Logg av igjen om et øyeblikk.
# { $email } is the account’s address.
accounts-removed = Fjernet { $email }. E-posten ble fjernet fra denne { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } er slått av. Slå den på igjen i Innstillinger › Kontoer.
accounts-still-sending-off = En melding fra denne kontoen sendes fortsatt. Slå den av igjen om et øyeblikk.
accounts-signed-out-other = Logget av den kontoen. E-posten ble fjernet fra denne { -device }.
accounts-signed-out = Logget av. E-posten som var lagret på denne { -device }, ble fjernet.
accounts-picture-not-opened = Nimbra kunne ikke åpne filen. Velg et annet bilde.
accounts-picture-not-read = Nimbra kunne ikke lese filen. Velg et annet bilde.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privat som standard.
accounts-add-inbox = Legg til en innboks
accounts-add-another-inbox = Legg til en innboks til
accounts-another-address = En annen adresse
accounts-close = Lukk
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Kontoer
accounts-add-account = Legg til konto
accounts-card-google = Gmail og Google Workspace. Logg på på Googles side.
accounts-card-google-app-password = Gmail, med et app-passord fra Google-kontoen din.
accounts-card-microsoft = Outlook.com, Hotmail og Microsoft 365. Logg på på Microsofts side.
accounts-card-other = Fastmail, iCloud, Zoho eller ditt eget domene. Nimbra finner tjenerne.
accounts-fastmail-title = Fastmail logger på med et API-token
accounts-fastmail-body = Lag et i innstillingene i Fastmail med tilgang til Mail, og til Email submission så Nimbra kan sende. Passordet ditt blir hos Fastmail.
accounts-jmap-title = Denne tjeneren har JMAP
accounts-jmap-body = Logg på med passordet ditt. Der leverandøren lager app-passord eller API-nøkler, fungerer et av dem også.
accounts-jmap-foreign = JMAP-tjeneren som er oppgitt for { $asked }, er { $name }, som tilhører en annen organisasjon. Noen kan utgi seg for å være leverandøren din for å få passordet ditt. Fortsett med den tjeneren bare hvis leverandøren din har gitt deg den.
accounts-make-api-token = Lag et API-token
accounts-google-review-title = Google vurderer fortsatt Nimbra
accounts-google-review-body = Inntil da kan du legge til Gmail med et app-passord. Det tar et minutt og krever at totrinnsbekreftelse er på.
accounts-make-app-password = Lag et app-passord
accounts-make-app-specific-password = Lag et appspesifikt passord
accounts-step-by-step = Steg for steg
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Vil du heller bruke IMAP?
accounts-use-password-instead = Bruk passord i stedet
accounts-use-imap-instead = Bruk IMAP i stedet
accounts-takes-tokens = Denne tjeneren tar også imot API-tokener.
accounts-use-token-instead = Bruk et API-token i stedet
accounts-has-jmap = Denne tjeneren har også JMAP.
accounts-use-jmap-instead = Bruk JMAP i stedet
accounts-manual-prompt = Kjenner du tjenerinnstillingene?
accounts-manual-setup = Sett opp manuelt

## The form’s fields and buttons.

accounts-email = E-post
accounts-password = Passord
accounts-app-password = App-passord
accounts-api-token = API-token
accounts-user-name = Brukernavn
accounts-jmap-server = JMAP-tjener
accounts-incoming = Innkommende (IMAP)
accounts-outgoing = Utgående (SMTP)
accounts-port = Port
accounts-security = Sikkerhet
accounts-smtp-own-login = Bruk en annen innlogging for den utgående tjeneren (SMTP)
accounts-password-hint = Passord eller app-passord
accounts-username-hint = Vanligvis adressen din
# The Gmail form’s app password field.
accounts-app-password-hint = 16 bokstaver fra Google
accounts-token-hint = Lim inn tokenet her
accounts-secret-hint = Passord, app-passord eller API-nøkkel
accounts-back = Tilbake
accounts-help = Hjelp
accounts-checking = Sjekker…
accounts-add = Legg til

## What the form says under its fields.

accounts-finish-microsoft = Fullfør påloggingen med Microsoft i nettleseren…
accounts-checking-token = Finner tjeneren og sjekker tokenet…
accounts-checking-jmap-password = Finner tjeneren og sjekker passordet…
accounts-checking-password = Finner tjenerne og sjekker passordet…
accounts-kept-token = Lagres i { $os ->
        [macos] nøkkelringen på Macen
        [windows] Legitimasjonsbehandling i Windows
       *[linux] påloggingsnøkkelringen
    }. Du kan trekke det tilbake hos Fastmail når som helst.
accounts-kept-jmap = Lagres i { $os ->
        [macos] nøkkelringen
        [windows] Legitimasjonsbehandling i Windows
       *[linux] påloggingsnøkkelringen
    }. Totrinnspålogging krever et app-passord eller en API-nøkkel.
accounts-kept-password = Lagres i { $os ->
        [macos] nøkkelringen på Macen
        [windows] Legitimasjonsbehandling i Windows
       *[linux] påloggingsnøkkelringen
    }. Totrinnspålogging krever et app-passord.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra fant ikke tjenerne til denne kontoen. Sjekk dem ovenfor.
accounts-whole-address = Skriv inn hele e-postadressen din.
accounts-paste-token = Lim inn API-tokenet.
accounts-type-password = Skriv inn passordet til kontoen.
accounts-smtp-login-missing = Skriv inn brukernavnet og passordet til den utgående tjeneren.
accounts-smtp-login-refused = Den utgående tjeneren (SMTP) godtok ikke brukernavnet og passordet sitt.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider }-kontoer krever egen pålogging fra { $provider }, som Nimbra ikke har ennå.
accounts-microsoft-off = Pålogging med Microsoft er slått av i denne forhåndsversjonen.
accounts-microsoft-unreachable = Fikk ikke kontakt med e-posttjeneren til Microsoft. Sjekk tilkoblingen og prøv igjen.
accounts-no-jmap = Nimbra fant ingen JMAP-tjener for denne adressen. Sjekk adressen, eller legg den til under En annen adresse med et passord.
accounts-jmap-not-found = Nimbra fant ingen JMAP-tjener for denne adressen. Skriv inn adressen til tjeneren ovenfor, eller bytt til IMAP.
accounts-jmap-server-missing = Skriv inn adressen til JMAP-tjeneren.
accounts-jmap-server-https = JMAP-tjeneren må bruke HTTPS.
accounts-jmap-server-invalid = Det er ikke en gyldig adresse til en JMAP-tjener.
accounts-google-app-password-only = Skriv inn et app-passord fra Google-kontoen din. Nimbra kan ikke bruke Google-pålogging for nye kontoer ennå.
accounts-server-unreachable = Fikk ikke kontakt med tjeneren. Sjekk tilkoblingen og prøv igjen.
accounts-icloud-custom-domain = iCloud logger på en adresse på ditt eget domene med iCloud-adressen din, ikke denne. Skriv den inn som Brukernavn nedenfor (den slutter på @icloud.com, @me.com eller @mac.com), og bruk et appspesifikt passord fra account.apple.com.
accounts-use-app-password-google = Bruk et app-passord fra Google-kontoen din, ikke Google-passordet ditt.
accounts-use-app-password-yahoo = Yahoo godtar bare et app-passord her, ikke Yahoo-passordet ditt. Lag et i Yahoos innstillinger for kontosikkerhet og lim det inn.
accounts-use-app-password-aol = AOL godtar bare et app-passord her, ikke AOL-passordet ditt. Lag et i AOLs innstillinger for kontosikkerhet og lim det inn.
accounts-use-app-password-apple = iCloud godtar bare et appspesifikt passord her, ikke passordet til Apple-kontoen din. Lag et på account.apple.com, under Pålogging og sikkerhet, og lim det inn.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Den svarte: «{ $said }».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Den innkommende tjeneren (IMAP) godtok ikke passordet.{ $reason } Sjekk at IMAP er slått på for kontoen, og bruk et app-passord hvis du har totrinnspålogging.
       *[outgoing] Den utgående tjeneren (SMTP) godtok ikke passordet.{ $reason } Sjekk at IMAP er slått på for kontoen, og bruk et app-passord hvis du har totrinnspålogging.
    }
accounts-server-not-reached = { $which ->
        [incoming] Fikk ikke kontakt med den innkommende tjeneren (IMAP). Sjekk navnet og porten.
       *[outgoing] Fikk ikke kontakt med den utgående tjeneren (SMTP). Sjekk navnet og porten.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Den innkommende tjeneren (IMAP): { $error }
       *[outgoing] Den utgående tjeneren (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Den innkommende porten er et tall, for eksempel 993 eller 465.
       *[outgoing] Den utgående porten er et tall, for eksempel 993 eller 465.
    }
accounts-already-with-google = Den adressen er allerede i Nimbra, med Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Sertifikatet til den innkommende tjeneren (IMAP) gjelder et annet navn: { $name }. Nimbra kan bruke det navnet og sjekker sertifikatet som vanlig.
       *[outgoing] Sertifikatet til den utgående tjeneren (SMTP) gjelder et annet navn: { $name }. Nimbra kan bruke det navnet og sjekker sertifikatet som vanlig.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Den innkommende tjeneren (IMAP) for { $asked } viste et sertifikat for { $name }, som tilhører en annen organisasjon. Noen kan utgi seg for å være leverandøren din for å få passordet ditt. Fortsett med det navnet bare hvis leverandøren din har gitt deg det.
       *[outgoing] Den utgående tjeneren (SMTP) for { $asked } viste et sertifikat for { $name }, som tilhører en annen organisasjon. Noen kan utgi seg for å være leverandøren din for å få passordet ditt. Fortsett med det navnet bare hvis leverandøren din har gitt deg det.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Den innkommende tjeneren (IMAP) på denne datamaskinen ({ $host }) har sitt eget sertifikat, slik Proton Mail Bridge har. Stol bare på det hvis du har satt opp et slikt program. SHA-256: { $fingerprint }
       *[outgoing] Den utgående tjeneren (SMTP) på denne datamaskinen ({ $host }) har sitt eget sertifikat, slik Proton Mail Bridge har. Stol bare på det hvis du har satt opp et slikt program. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Bruk { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Stol på dette sertifikatet
accounts-incoming-port-a11y = Port, Innkommende (IMAP)
accounts-outgoing-port-a11y = Port, Utgående (SMTP)
accounts-incoming-security-a11y = Sikkerhet, Innkommende (IMAP)
accounts-outgoing-security-a11y = Sikkerhet, Utgående (SMTP)
accounts-outgoing-user-name-a11y = Brukernavn, Utgående (SMTP)
accounts-outgoing-password-a11y = Passord, Utgående (SMTP)
