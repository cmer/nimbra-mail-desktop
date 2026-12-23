# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Skift til JMAP
accounts-convert-wait = Gør først kladder og ventende ændringer færdige.
accounts-convert-later = Fjern først planlagte og udsatte beskeder.
accounts-convert-failed = Kunne ikke skifte. IMAP er uændret.
accounts-convert-busy = Det forrige skift bliver stadig gjort færdigt. Prøv igen om lidt.
accounts-convert-restart = Genstart Nimbra for at gøre det forrige skift færdigt, og prøv så igen.
accounts-convert-save = Skiftet blev afbrudt. IMAP-data er bevaret.
accounts-check-jmap = Søg efter JMAP
accounts-checking-jmap = Søger efter JMAP…
accounts-jmap-missing = Denne server tilbyder ikke JMAP.
accounts-jmap-unreachable = Kunne ikke nå serveren for at søge efter JMAP.
accounts-jmap-found = Denne server tilbyder også JMAP.
accounts-protocol = Protokol

accounts-no-microsoft = Denne konto logger ind med Microsoft, som ikke er sat op på denne { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = For at tilføje en Gmail-konto skal Google-login først sættes op.
accounts-sign-in-other = Log ind på den anden konto i din browser.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Ingen konto blev tilføjet: { $error }
accounts-already-there = Den konto er allerede i Nimbra.
accounts-picture-not-yet = Nimbra kan ikke gemme et billede til denne konto endnu. Prøv igen om et øjeblik.
# The button of the file picker for an account’s picture.
accounts-choose = Vælg
accounts-continues-in-browser = Nimbra fortsætter i sit hovedvindue og i din browser.
accounts-allow-profile = Giv adgang til din profil i din browser, og kom så tilbage.
accounts-photo-not-added = Billedet blev ikke tilføjet: { $error }
accounts-allow-deletion = Tillad permanent sletning i din browser, og kom så tilbage.
accounts-nothing-deleted = Intet blev slettet: { $error }
accounts-cleared = Mailen på denne { -device } er ryddet. Den hentes igen efter behov.
accounts-still-sending = En besked fra denne konto er stadig ved at blive sendt. Log ud igen om et øjeblik.
# { $email } is the account’s address.
accounts-removed = { $email } er fjernet. Dens mail blev fjernet fra denne { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } er slået fra. Slå den til igen i Indstillinger › Konti.
accounts-still-sending-off = En besked fra denne konto er stadig ved at blive sendt. Slå den fra igen om et øjeblik.
accounts-signed-out-other = Logget ud af den konto. Dens mail blev fjernet fra denne { -device }.
accounts-signed-out = Logget ud. Mailen på denne { -device } blev fjernet.
accounts-picture-not-opened = Nimbra kunne ikke åbne den fil. Vælg et andet billede.
accounts-picture-not-read = Nimbra kunne ikke læse den fil. Vælg et andet billede.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privat som standard.
accounts-add-inbox = Tilføj en indbakke
accounts-add-another-inbox = Tilføj endnu en indbakke
accounts-another-address = En anden adresse
accounts-close = Luk
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Konti
accounts-add-account = Tilføj konto
accounts-card-google = Gmail og Google Workspace. Log ind på Googles side.
accounts-card-google-app-password = Gmail, med en app-adgangskode fra din Google-konto.
accounts-card-microsoft = Outlook.com, Hotmail og Microsoft 365. Log ind på Microsofts side.
accounts-card-other = Fastmail, iCloud, Zoho eller dit eget domæne. Nimbra finder serverne.
accounts-fastmail-title = Fastmail logger ind med et API-token
accounts-fastmail-body = Lav et i Fastmails indstillinger med adgang til Mail og til Email submission, så Nimbra kan sende. Din adgangskode bliver hos Fastmail.
accounts-jmap-title = Denne server har JMAP
accounts-jmap-body = Log ind med din adgangskode. Hvis din udbyder laver app-adgangskoder eller API-nøgler, virker en af dem også.
accounts-jmap-foreign = JMAP-serveren angivet for { $asked } er { $name }, som tilhører en anden organisation. Nogen udgiver sig måske for at være din udbyder for at få din adgangskode. Fortsæt kun med den server, hvis din udbyder har givet dig den.
accounts-make-api-token = Lav et API-token
accounts-google-review-title = Google gennemgår stadig Nimbra
accounts-google-review-body = Indtil da kan du tilføje Gmail med en app-adgangskode. Det tager et minut og kræver, at totrinsbekræftelse er slået til.
accounts-make-app-password = Lav en app-adgangskode
accounts-make-app-specific-password = Lav en app-specifik adgangskode
accounts-step-by-step = Trin for trin
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Vil du hellere bruge IMAP?
accounts-use-password-instead = Brug en adgangskode i stedet
accounts-use-imap-instead = Brug IMAP i stedet
accounts-takes-tokens = Denne server tager også API-tokens.
accounts-use-token-instead = Brug et API-token i stedet
accounts-has-jmap = Denne server har også JMAP.
accounts-use-jmap-instead = Brug JMAP i stedet
accounts-manual-prompt = Kender du dine serverindstillinger?
accounts-manual-setup = Konfigurer manuelt

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Adgangskode
accounts-app-password = App-adgangskode
accounts-api-token = API-token
accounts-user-name = Brugernavn
accounts-jmap-server = JMAP-server
accounts-incoming = Indgående (IMAP)
accounts-outgoing = Udgående (SMTP)
accounts-port = Port
accounts-security = Sikkerhed
accounts-smtp-own-login = Brug et andet login til den udgående server (SMTP)
accounts-password-hint = Adgangskode eller app-adgangskode
accounts-username-hint = Som regel din adresse
# The Gmail form’s app password field.
accounts-app-password-hint = 16 bogstaver fra Google
accounts-token-hint = Indsæt tokenet her
accounts-secret-hint = Adgangskode, app-adgangskode eller API-nøgle
accounts-back = Tilbage
accounts-help = Hjælp
accounts-checking = Tjekker…
accounts-add = Tilføj

## What the form says under its fields.

accounts-finish-microsoft = Gør login hos Microsoft færdigt i din browser…
accounts-checking-token = Finder serveren og tjekker tokenet…
accounts-checking-jmap-password = Finder serveren og tjekker adgangskoden…
accounts-checking-password = Finder serverne og tjekker adgangskoden…
accounts-kept-token = Gemmes i { $os ->
        [macos] din Macs nøglering
        [windows] Windows Legitimationsstyring
       *[linux] din login-nøglering
    }. Du kan tilbagekalde det hos Fastmail når som helst.
accounts-kept-jmap = Gemmes i { $os ->
        [macos] din nøglering
        [windows] Windows Legitimationsstyring
       *[linux] din login-nøglering
    }. Totrinslogin kræver en app-adgangskode eller API-nøgle.
accounts-kept-password = Gemmes i { $os ->
        [macos] din Macs nøglering
        [windows] Windows Legitimationsstyring
       *[linux] din login-nøglering
    }. Totrinslogin kræver en app-adgangskode.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra kunne ikke finde kontoens servere. Tjek dem ovenfor.
accounts-whole-address = Skriv hele din e-mailadresse.
accounts-paste-token = Indsæt API-tokenet.
accounts-type-password = Skriv kontoens adgangskode.
accounts-smtp-login-missing = Skriv den udgående servers brugernavn og adgangskode.
accounts-smtp-login-refused = Den udgående (SMTP) server godtog ikke sit brugernavn og sin adgangskode.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider }-konti kræver { $provider }s eget login, som Nimbra ikke har endnu.
accounts-microsoft-off = Login med Microsoft er slået fra i denne prøveudgave.
accounts-microsoft-unreachable = Microsofts mailserver kunne ikke nås. Tjek forbindelsen, og prøv igen.
accounts-no-jmap = Nimbra kunne ikke finde en JMAP-server til denne adresse. Tjek adressen, eller tilføj den under En anden adresse med en adgangskode.
accounts-jmap-not-found = Nimbra kunne ikke finde en JMAP-server til denne adresse. Indtast dens adresse ovenfor, eller skift til IMAP.
accounts-jmap-server-missing = Skriv JMAP-serverens adresse.
accounts-jmap-server-https = JMAP-serveren skal bruge HTTPS.
accounts-jmap-server-invalid = Det er ikke en gyldig adresse på en JMAP-server.
accounts-google-app-password-only = Skriv en app-adgangskode fra din Google-konto. Nimbra kan ikke bruge Google-login til nye konti endnu.
accounts-server-unreachable = Serveren kunne ikke nås. Tjek forbindelsen, og prøv igen.
accounts-icloud-custom-domain = iCloud logger en adresse på dit eget domæne ind med din iCloud-adresse, ikke med denne. Skriv den som Brugernavn nedenfor (den ender på @icloud.com, @me.com eller @mac.com), og brug en app-specifik adgangskode fra account.apple.com.
accounts-use-app-password-google = Brug en app-adgangskode fra din Google-konto, ikke din Google-adgangskode.
accounts-use-app-password-yahoo = Yahoo tager kun en app-adgangskode her, ikke din Yahoo-adgangskode. Lav en i Yahoos indstillinger for kontosikkerhed, og indsæt den.
accounts-use-app-password-aol = AOL tager kun en app-adgangskode her, ikke din AOL-adgangskode. Lav en i AOLs indstillinger for kontosikkerhed, og indsæt den.
accounts-use-app-password-apple = iCloud tager kun en app-specifik adgangskode her, ikke adgangskoden til din Apple-konto. Lav en på account.apple.com under Log ind og sikkerhed, og indsæt den.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Den sagde: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Den indgående (IMAP) server godtog ikke adgangskoden.{ $reason } Tjek, at IMAP er slået til for kontoen, og brug en app-adgangskode, hvis du har totrinslogin.
       *[outgoing] Den udgående (SMTP) server godtog ikke adgangskoden.{ $reason } Tjek, at IMAP er slået til for kontoen, og brug en app-adgangskode, hvis du har totrinslogin.
    }
accounts-server-not-reached = { $which ->
        [incoming] Den indgående (IMAP) server kunne ikke nås. Tjek dens navn og port.
       *[outgoing] Den udgående (SMTP) server kunne ikke nås. Tjek dens navn og port.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Den indgående (IMAP) server: { $error }
       *[outgoing] Den udgående (SMTP) server: { $error }
    }
accounts-port-number = { $which ->
        [incoming] Den indgående port er et tal, f.eks. 993 eller 465.
       *[outgoing] Den udgående port er et tal, f.eks. 993 eller 465.
    }
accounts-already-with-google = Den adresse er allerede i Nimbra, med Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Den indgående (IMAP) servers certifikat er til et andet navn: { $name }. Nimbra kan bruge det navn og tjekker certifikatet som altid.
       *[outgoing] Den udgående (SMTP) servers certifikat er til et andet navn: { $name }. Nimbra kan bruge det navn og tjekker certifikatet som altid.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Den indgående (IMAP) server for { $asked } viste et certifikat til { $name }, som tilhører en anden organisation. Nogen udgiver sig måske for at være din udbyder for at få din adgangskode. Fortsæt kun med det navn, hvis din udbyder har givet dig det.
       *[outgoing] Den udgående (SMTP) server for { $asked } viste et certifikat til { $name }, som tilhører en anden organisation. Nogen udgiver sig måske for at være din udbyder for at få din adgangskode. Fortsæt kun med det navn, hvis din udbyder har givet dig det.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Den indgående (IMAP) server på denne computer ({ $host }) har sit eget certifikat, ligesom Proton Mail Bridge. Stol kun på det, hvis du har sat sådan et program op. SHA-256: { $fingerprint }
       *[outgoing] Den udgående (SMTP) server på denne computer ({ $host }) har sit eget certifikat, ligesom Proton Mail Bridge. Stol kun på det, hvis du har sat sådan et program op. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Brug { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Stol på dette certifikat
accounts-incoming-port-a11y = Port, Indgående (IMAP)
accounts-outgoing-port-a11y = Port, Udgående (SMTP)
accounts-incoming-security-a11y = Sikkerhed, Indgående (IMAP)
accounts-outgoing-security-a11y = Sikkerhed, Udgående (SMTP)
accounts-outgoing-user-name-a11y = Brugernavn, Udgående (SMTP)
accounts-outgoing-password-a11y = Adgangskode, Udgående (SMTP)
