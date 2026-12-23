# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Byt till JMAP
accounts-convert-wait = Gör först klart utkast och väntande ändringar.
accounts-convert-later = Ta först bort schemalagda och snoozade meddelanden.
accounts-convert-failed = Kunde inte byta. IMAP är oförändrat.
accounts-convert-busy = Det förra bytet håller fortfarande på att slutföras. Försök igen om en stund.
accounts-convert-restart = Starta om Nimbra för att slutföra det förra bytet och försök sedan igen.
accounts-convert-save = Bytet avbröts. IMAP-data finns kvar.
accounts-check-jmap = Sök efter JMAP
accounts-checking-jmap = Söker efter JMAP…
accounts-jmap-missing = Den här servern erbjuder inte JMAP.
accounts-jmap-unreachable = Kunde inte nå servern för att söka efter JMAP.
accounts-jmap-found = Den här servern erbjuder även JMAP.
accounts-protocol = Protokoll

accounts-no-microsoft = Det här kontot loggar in med Microsoft, som inte är konfigurerat på din { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = För att lägga till ett Gmail-konto måste Google-inloggningen konfigureras först.
accounts-sign-in-other = Logga in på det andra kontot i webbläsaren.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Inget konto lades till: { $error }
accounts-already-there = Kontot finns redan i Nimbra.
accounts-picture-not-yet = Nimbra kan inte spara en bild för det här kontot än. Försök igen om en stund.
# The button of the file picker for an account’s picture.
accounts-choose = Välj
accounts-continues-in-browser = Nimbra fortsätter i huvudfönstret och i webbläsaren.
accounts-allow-profile = Tillåt din profil i webbläsaren och kom sedan tillbaka.
accounts-photo-not-added = Bilden lades inte till: { $error }
accounts-allow-deletion = Tillåt permanent radering i webbläsaren och kom sedan tillbaka.
accounts-nothing-deleted = Inget raderades: { $error }
accounts-cleared = E-posten som sparats på din { -device } har rensats. Den hämtas igen vid behov.
accounts-still-sending = Ett meddelande från det här kontot skickas fortfarande. Logga ut igen om en stund.
# { $email } is the account’s address.
accounts-removed = { $email } har tagits bort. Dess e-post har tagits bort från din { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } är avslaget. Slå på det igen i Inställningar › Konton.
accounts-still-sending-off = Ett meddelande från det här kontot skickas fortfarande. Slå av det igen om en stund.
accounts-signed-out-other = Utloggad från kontot. Dess e-post har tagits bort från din { -device }.
accounts-signed-out = Utloggad. E-posten som sparats på din { -device } har tagits bort.
accounts-picture-not-opened = Nimbra kunde inte öppna filen. Välj en annan bild.
accounts-picture-not-read = Nimbra kunde inte läsa filen. Välj en annan bild.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privat som standard.
accounts-add-inbox = Lägg till en inkorg
accounts-add-another-inbox = Lägg till en inkorg till
accounts-another-address = En annan adress
accounts-close = Stäng
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Konton
accounts-add-account = Lägg till konto
accounts-card-google = Gmail och Google Workspace. Logga in på Googles sida.
accounts-card-google-app-password = Gmail, med ett applösenord från ditt Google-konto.
accounts-card-microsoft = Outlook.com, Hotmail och Microsoft 365. Logga in på Microsofts sida.
accounts-card-other = Fastmail, iCloud, Zoho eller din egen domän. Nimbra hittar servrarna.
accounts-fastmail-title = Fastmail loggar in med en API-token
accounts-fastmail-body = Skapa en i Fastmails inställningar med åtkomst till Mail, och till Email submission så att Nimbra kan skicka. Ditt lösenord stannar hos Fastmail.
accounts-jmap-title = Den här servern har JMAP
accounts-jmap-body = Logga in med ditt lösenord. Om din leverantör erbjuder applösenord eller API-nycklar fungerar de också.
accounts-jmap-foreign = JMAP-servern som anges för { $asked } är { $name }, som tillhör en annan organisation. Någon kanske utger sig för att vara din leverantör för att komma åt ditt lösenord. Fortsätt med den servern bara om din leverantör har gett dig den.
accounts-make-api-token = Skapa en API-token
accounts-google-review-title = Google granskar fortfarande Nimbra
accounts-google-review-body = Lägg till Gmail med ett applösenord tills dess. Det tar en minut och kräver att tvåstegsverifiering är på.
accounts-make-app-password = Skapa ett applösenord
accounts-make-app-specific-password = Skapa ett appspecifikt lösenord
accounts-step-by-step = Steg för steg
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Hellre IMAP?
accounts-use-password-instead = Använd ett lösenord i stället
accounts-use-imap-instead = Använd IMAP i stället
accounts-takes-tokens = Den här servern tar även emot API-token.
accounts-use-token-instead = Använd en API-token i stället
accounts-has-jmap = Den här servern har även JMAP.
accounts-use-jmap-instead = Använd JMAP i stället
accounts-manual-prompt = Kan du serverinställningarna?
accounts-manual-setup = Konfigurera manuellt

## The form’s fields and buttons.

accounts-email = E-post
accounts-password = Lösenord
accounts-app-password = Applösenord
accounts-api-token = API-token
accounts-user-name = Användarnamn
accounts-jmap-server = JMAP-server
accounts-incoming = Inkommande (IMAP)
accounts-outgoing = Utgående (SMTP)
accounts-port = Port
accounts-security = Säkerhet
accounts-smtp-own-login = Använd en annan inloggning för den utgående servern (SMTP)
accounts-password-hint = Lösenord eller applösenord
accounts-username-hint = Oftast din adress
# The Gmail form’s app password field.
accounts-app-password-hint = 16 bokstäver från Google
accounts-token-hint = Klistra in token här
accounts-secret-hint = Lösenord, applösenord eller API-nyckel
accounts-back = Tillbaka
accounts-help = Hjälp
accounts-checking = Kontrollerar…
accounts-add = Lägg till

## What the form says under its fields.

accounts-finish-microsoft = Slutför inloggningen med Microsoft i webbläsaren…
accounts-checking-token = Letar upp servern och kontrollerar token…
accounts-checking-jmap-password = Letar upp servern och kontrollerar lösenordet…
accounts-checking-password = Letar upp servrarna och kontrollerar lösenordet…
accounts-kept-token = Sparas i { $os ->
        [macos] nyckelringen på din Mac
        [windows] Autentiseringshanteraren i Windows
       *[linux] din inloggningsnyckelring
    }. Återkalla den hos Fastmail när du vill.
accounts-kept-jmap = Sparas i { $os ->
        [macos] din nyckelring
        [windows] Autentiseringshanteraren i Windows
       *[linux] din inloggningsnyckelring
    }. Tvåstegsinloggning kräver ett applösenord eller en API-nyckel.
accounts-kept-password = Sparas i { $os ->
        [macos] nyckelringen på din Mac
        [windows] Autentiseringshanteraren i Windows
       *[linux] din inloggningsnyckelring
    }. Tvåstegsinloggning kräver ett applösenord.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra kunde inte hitta kontots servrar. Kontrollera dem ovan.
accounts-whole-address = Skriv hela din e-postadress.
accounts-paste-token = Klistra in API-token.
accounts-type-password = Skriv kontots lösenord.
accounts-smtp-login-missing = Skriv den utgående serverns användarnamn och lösenord.
accounts-smtp-login-refused = Den utgående servern (SMTP) godtog inte sitt användarnamn och lösenord.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider }-konton kräver { $provider }s egen inloggning, som Nimbra inte har än.
accounts-microsoft-off = Inloggning med Microsoft är avstängd i den här förhandsversionen.
accounts-microsoft-unreachable = Det gick inte att nå Microsofts e-postserver. Kontrollera anslutningen och försök igen.
accounts-no-jmap = Nimbra hittade ingen JMAP-server för den här adressen. Kontrollera adressen, eller lägg till den under En annan adress med ett lösenord.
accounts-jmap-not-found = Nimbra hittade ingen JMAP-server för den här adressen. Ange serverns adress ovan, eller byt till IMAP.
accounts-jmap-server-missing = Skriv JMAP-serverns adress.
accounts-jmap-server-https = JMAP-servern måste använda HTTPS.
accounts-jmap-server-invalid = Det är inte en giltig adress till en JMAP-server.
accounts-google-app-password-only = Skriv ett applösenord från ditt Google-konto. Nimbra kan inte använda Google-inloggning för nya konton än.
accounts-server-unreachable = Det gick inte att nå servern. Kontrollera anslutningen och försök igen.
accounts-icloud-custom-domain = iCloud loggar in en adress på din egen domän med din iCloud-adress, inte den här. Skriv den som Användarnamn nedan (den slutar på @icloud.com, @me.com eller @mac.com) och använd ett appspecifikt lösenord från account.apple.com.
accounts-use-app-password-google = Använd ett applösenord från ditt Google-konto, inte ditt Google-lösenord.
accounts-use-app-password-yahoo = Yahoo tar bara emot ett applösenord här, inte ditt Yahoo-lösenord. Skapa ett i Yahoos inställningar för kontosäkerhet och klistra in det.
accounts-use-app-password-aol = AOL tar bara emot ett applösenord här, inte ditt AOL-lösenord. Skapa ett i AOL:s inställningar för kontosäkerhet och klistra in det.
accounts-use-app-password-apple = iCloud tar bara emot ett appspecifikt lösenord här, inte lösenordet till ditt Apple-konto. Skapa ett på account.apple.com, under Inloggning och säkerhet, och klistra in det.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Den svarade: ”{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Den inkommande servern (IMAP) godtog inte lösenordet.{ $reason } Kontrollera att IMAP är på för kontot, och använd ett applösenord om du har tvåstegsinloggning.
       *[outgoing] Den utgående servern (SMTP) godtog inte lösenordet.{ $reason } Kontrollera att IMAP är på för kontot, och använd ett applösenord om du har tvåstegsinloggning.
    }
accounts-server-not-reached = { $which ->
        [incoming] Det gick inte att nå den inkommande servern (IMAP). Kontrollera namn och port.
       *[outgoing] Det gick inte att nå den utgående servern (SMTP). Kontrollera namn och port.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Den inkommande servern (IMAP): { $error }
       *[outgoing] Den utgående servern (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Den inkommande porten är ett nummer, till exempel 993 eller 465.
       *[outgoing] Den utgående porten är ett nummer, till exempel 993 eller 465.
    }
accounts-already-with-google = Adressen finns redan i Nimbra, med Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Den inkommande serverns (IMAP) certifikat gäller ett annat namn: { $name }. Nimbra kan använda det namnet och kontrollerar certifikatet som vanligt.
       *[outgoing] Den utgående serverns (SMTP) certifikat gäller ett annat namn: { $name }. Nimbra kan använda det namnet och kontrollerar certifikatet som vanligt.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Den inkommande servern (IMAP) för { $asked } visade ett certifikat för { $name }, som tillhör en annan organisation. Någon kanske utger sig för att vara din leverantör för att komma åt ditt lösenord. Fortsätt med det namnet bara om din leverantör har gett dig det.
       *[outgoing] Den utgående servern (SMTP) för { $asked } visade ett certifikat för { $name }, som tillhör en annan organisation. Någon kanske utger sig för att vara din leverantör för att komma åt ditt lösenord. Fortsätt med det namnet bara om din leverantör har gett dig det.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Den inkommande servern (IMAP) på den här datorn ({ $host }) har ett eget certifikat, som Proton Mail Bridge. Lita bara på det om du har konfigurerat ett sådant program. SHA-256: { $fingerprint }
       *[outgoing] Den utgående servern (SMTP) på den här datorn ({ $host }) har ett eget certifikat, som Proton Mail Bridge. Lita bara på det om du har konfigurerat ett sådant program. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Använd { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Lita på det här certifikatet
accounts-incoming-port-a11y = Port, Inkommande (IMAP)
accounts-outgoing-port-a11y = Port, Utgående (SMTP)
accounts-incoming-security-a11y = Säkerhet, Inkommande (IMAP)
accounts-outgoing-security-a11y = Säkerhet, Utgående (SMTP)
accounts-outgoing-user-name-a11y = Användarnamn, Utgående (SMTP)
accounts-outgoing-password-a11y = Lösenord, Utgående (SMTP)
