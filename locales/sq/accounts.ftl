# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Kalo në JMAP
accounts-convert-wait = Përfundo fillimisht skicat dhe ndryshimet në pritje.
accounts-convert-later = Hiq fillimisht dërgimet e planifikuara dhe të shtyrat.
accounts-convert-failed = Kalimi nuk u bë. IMAP mbetet i pandryshuar.
accounts-convert-busy = Kalimi i mëparshëm po përfundon ende. Provo sërish pas pak.
accounts-convert-restart = Rinis Nimbra-n për të përfunduar kalimin e mëparshëm, pastaj provo sërish.
accounts-convert-save = Kalimi u ndërpre. Të dhënat IMAP u ruajtën.
accounts-check-jmap = Kërko JMAP
accounts-checking-jmap = Po kërkohet JMAP…
accounts-jmap-missing = Ky server nuk ofron JMAP.
accounts-jmap-unreachable = Serveri nuk u arrit për të kërkuar JMAP.
accounts-jmap-found = Ky server ofron edhe JMAP.
accounts-protocol = Protokolli

accounts-no-microsoft = Kjo llogari hyn me Microsoft, i cili nuk është konfiguruar në këtë { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Për të shtuar një llogari Gmail, duhet konfiguruar më parë hyrja me Google.
accounts-sign-in-other = Hyni në llogarinë tjetër në shfletuesin tuaj.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nuk u shtua asnjë llogari: { $error }
accounts-already-there = Kjo llogari është tashmë në Nimbra.
accounts-picture-not-yet = Nimbra nuk mund të ruajë ende një foto për këtë llogari. Provoni përsëri pas pak.
# The button of the file picker for an account’s picture.
accounts-choose = Zgjidh
accounts-continues-in-browser = Nimbra vazhdon në dritaren e saj kryesore dhe në shfletuesin tuaj.
accounts-allow-profile = Lejoni profilin tuaj në shfletues, pastaj kthehuni.
accounts-photo-not-added = Fotoja nuk u shtua: { $error }
accounts-allow-deletion = Lejoni fshirjen përgjithmonë në shfletues, pastaj kthehuni.
accounts-nothing-deleted = Nuk u fshi asgjë: { $error }
accounts-cleared = U pastrua posta e ruajtur në këtë { -device }. Shkarkohet përsëri kur duhet.
accounts-still-sending = Një mesazh nga kjo llogari ende po dërgohet. Dilni përsëri pas pak.
# { $email } is the account’s address.
accounts-removed = { $email } u hoq. Posta e saj u hoq nga ky { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } u çaktivizua. Aktivizojeni përsëri te Preferencat › Llogaritë.
accounts-still-sending-off = Një mesazh nga kjo llogari ende po dërgohet. Çaktivizojeni përsëri pas pak.
accounts-signed-out-other = Dolët nga ajo llogari. Posta e saj u hoq nga ky { -device }.
accounts-signed-out = Dolët. Posta e ruajtur në këtë { -device } u hoq.
accounts-picture-not-opened = Nimbra nuk mundi ta hapë atë skedar. Zgjidhni një foto tjetër.
accounts-picture-not-read = Nimbra nuk mundi ta lexojë atë skedar. Zgjidhni një foto tjetër.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Private si parazgjedhje.
accounts-add-inbox = Shto një kuti hyrëse
accounts-add-another-inbox = Shto një kuti tjetër hyrëse
accounts-another-address = Adresë tjetër
accounts-close = Mbyll
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Llogaritë
accounts-add-account = Shto llogari
accounts-card-google = Gmail dhe Google Workspace. Hyni në faqen e Google.
accounts-card-google-app-password = Gmail, me një fjalëkalim aplikacioni nga llogaria juaj Google.
accounts-card-microsoft = Outlook.com, Hotmail dhe Microsoft 365. Hyni në faqen e Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho ose domeni juaj. Nimbra i gjen serverët.
accounts-fastmail-title = Fastmail hyn me një token API
accounts-fastmail-body = Krijoni një të tillë te preferencat e Fastmail, me qasje te Mail dhe te Email submission, që Nimbra të mund të dërgojë. Fjalëkalimi juaj mbetet te Fastmail.
accounts-jmap-title = Ky server ka JMAP
accounts-jmap-body = Hyni me fjalëkalimin tuaj. Nëse ofruesi juaj krijon fjalëkalime aplikacioni ose çelësa API, edhe ato funksionojnë.
accounts-jmap-foreign = Serveri JMAP i treguar për { $asked } është { $name }, që i përket një organizate tjetër. Dikush mund të hiqet si ofruesi juaj për të marrë fjalëkalimin tuaj. Vazhdoni me këtë server vetëm nëse jua ka dhënë ofruesi juaj.
accounts-make-api-token = Krijo një token API
accounts-google-review-title = Google ende po e shqyrton Nimbra-n
accounts-google-review-body = Deri atëherë, shtoni Gmail me një fjalëkalim aplikacioni. Zgjat një minutë dhe kërkon verifikimin me 2 hapa të aktivizuar.
accounts-make-app-password = Krijo një fjalëkalim aplikacioni
accounts-make-app-specific-password = Krijo një fjalëkalim specifik aplikacioni
accounts-step-by-step = Hap pas hapi
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Preferoni IMAP?
accounts-use-password-instead = Përdor një fjalëkalim
accounts-use-imap-instead = Përdor IMAP
accounts-takes-tokens = Ky server pranon edhe tokenë API.
accounts-use-token-instead = Përdor një token API
accounts-has-jmap = Ky server ka edhe JMAP.
accounts-use-jmap-instead = Përdor JMAP
accounts-manual-prompt = I njihni cilësimet e serverit?
accounts-manual-setup = Konfiguro manualisht

## The form’s fields and buttons.

accounts-email = Email
accounts-password = Fjalëkalimi
accounts-app-password = Fjalëkalimi i aplikacionit
accounts-api-token = Token API
accounts-user-name = Emri i përdoruesit
accounts-jmap-server = Serveri JMAP
accounts-incoming = Hyrëse (IMAP)
accounts-outgoing = Dalëse (SMTP)
accounts-port = Porta
accounts-security = Siguria
accounts-smtp-own-login = Përdor një hyrje tjetër për serverin dalës (SMTP)
accounts-password-hint = Fjalëkalim ose fjalëkalim aplikacioni
accounts-username-hint = Zakonisht adresa juaj
# The Gmail form’s app password field.
accounts-app-password-hint = 16 shkronja nga Google
accounts-token-hint = Ngjiteni tokenin këtu
accounts-secret-hint = Fjalëkalim, fjalëkalim aplikacioni ose çelës API
accounts-back = Prapa
accounts-help = Ndihmë
accounts-checking = Po kontrollohet…
accounts-add = Shto

## What the form says under its fields.

accounts-finish-microsoft = Përfundoni hyrjen me Microsoft në shfletuesin tuaj…
accounts-checking-token = Po gjendet serveri dhe po kontrollohet tokeni…
accounts-checking-jmap-password = Po gjendet serveri dhe po kontrollohet fjalëkalimi…
accounts-checking-password = Po gjenden serverët dhe po kontrollohet fjalëkalimi…
accounts-kept-token = Ruhet { $os ->
        [macos] në Keychain të Mac-ut tuaj
        [windows] te Menaxheri i kredencialeve të Windows
       *[linux] te unaza e çelësave të hyrjes
    }. Mund ta revokoni te Fastmail në çdo kohë.
accounts-kept-jmap = Ruhet { $os ->
        [macos] në Keychain
        [windows] te Menaxheri i kredencialeve të Windows
       *[linux] te unaza e çelësave të hyrjes
    }. Hyrja me dy hapa kërkon një fjalëkalim aplikacioni ose çelës API.
accounts-kept-password = Ruhet { $os ->
        [macos] në Keychain të Mac-ut tuaj
        [windows] te Menaxheri i kredencialeve të Windows
       *[linux] te unaza e çelësave të hyrjes
    }. Hyrja me dy hapa kërkon një fjalëkalim aplikacioni.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra nuk i gjeti dot serverët e kësaj llogarie. Kontrollojini më sipër.
accounts-whole-address = Shkruani adresën e plotë të emailit.
accounts-paste-token = Ngjitni tokenin API.
accounts-type-password = Shkruani fjalëkalimin e llogarisë.
accounts-smtp-login-missing = Shkruani emrin e përdoruesit dhe fjalëkalimin e serverit dalës.
accounts-smtp-login-refused = Serveri dalës (SMTP) nuk e pranoi emrin e tij të përdoruesit dhe fjalëkalimin.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Llogaritë { $provider } kërkojnë hyrjen e vetë { $provider }, të cilën Nimbra nuk e ka ende.
accounts-microsoft-off = Hyrja me Microsoft është e çaktivizuar në këtë kopje paraprake.
accounts-microsoft-unreachable = Serveri i postës i Microsoft nuk u arrit. Kontrolloni lidhjen dhe provoni përsëri.
accounts-no-jmap = Nimbra nuk gjeti një server JMAP për këtë adresë. Kontrolloni adresën, ose shtojeni te Adresë tjetër me një fjalëkalim.
accounts-jmap-not-found = Nimbra nuk gjeti një server JMAP për këtë adresë. Shkruani adresën e tij më sipër, ose kaloni te IMAP.
accounts-jmap-server-missing = Shkruani adresën e serverit JMAP.
accounts-jmap-server-https = Serveri JMAP duhet të përdorë HTTPS.
accounts-jmap-server-invalid = Kjo nuk është një adresë e vlefshme serveri JMAP.
accounts-google-app-password-only = Shkruani një fjalëkalim aplikacioni nga llogaria juaj Google. Nimbra nuk mund të përdorë ende hyrjen me Google për llogari të reja.
accounts-server-unreachable = Serveri nuk u arrit. Kontrolloni lidhjen dhe provoni përsëri.
accounts-icloud-custom-domain = Për një adresë në domenin tuaj, iCloud hyn me adresën tuaj iCloud, jo me këtë. Shkruajeni si Emri i përdoruesit më poshtë (mbaron me @icloud.com, @me.com ose @mac.com) dhe përdorni një fjalëkalim specifik aplikacioni nga account.apple.com.
accounts-use-app-password-google = Përdorni një fjalëkalim aplikacioni nga llogaria juaj Google, jo fjalëkalimin tuaj të Google.
accounts-use-app-password-yahoo = Yahoo pranon këtu vetëm një fjalëkalim aplikacioni, jo fjalëkalimin tuaj të Yahoo. Krijoni një te preferencat Account security të Yahoo dhe ngjiteni këtu.
accounts-use-app-password-aol = AOL pranon këtu vetëm një fjalëkalim aplikacioni, jo fjalëkalimin tuaj të AOL. Krijoni një te preferencat Account security të AOL dhe ngjiteni këtu.
accounts-use-app-password-apple = iCloud pranon këtu vetëm një fjalëkalim specifik aplikacioni, jo fjalëkalimin e Apple Account. Krijoni një në account.apple.com, te Sign-In and Security, dhe ngjiteni këtu.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Ai tha: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Serveri hyrës (IMAP) nuk e pranoi atë fjalëkalim.{ $reason } Kontrolloni që IMAP të jetë i aktivizuar për llogarinë dhe, me hyrjen me dy hapa, përdorni një fjalëkalim aplikacioni.
       *[outgoing] Serveri dalës (SMTP) nuk e pranoi atë fjalëkalim.{ $reason } Kontrolloni që IMAP të jetë i aktivizuar për llogarinë dhe, me hyrjen me dy hapa, përdorni një fjalëkalim aplikacioni.
    }
accounts-server-not-reached = { $which ->
        [incoming] Serveri hyrës (IMAP) nuk u arrit. Kontrolloni emrin dhe portën e tij.
       *[outgoing] Serveri dalës (SMTP) nuk u arrit. Kontrolloni emrin dhe portën e tij.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Serveri hyrës (IMAP): { $error }
       *[outgoing] Serveri dalës (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Porta hyrëse është një numër, si 993 ose 465.
       *[outgoing] Porta dalëse është një numër, si 993 ose 465.
    }
accounts-already-with-google = Kjo adresë është tashmë në Nimbra, me Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Certifikata e serverit hyrës (IMAP) është për një emër tjetër: { $name }. Nimbra mund ta përdorë këtë emër dhe e kontrollon certifikatën si zakonisht.
       *[outgoing] Certifikata e serverit dalës (SMTP) është për një emër tjetër: { $name }. Nimbra mund ta përdorë këtë emër dhe e kontrollon certifikatën si zakonisht.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Serveri hyrës (IMAP) për { $asked } tregoi një certifikatë për { $name }, që i përket një organizate tjetër. Dikush mund të hiqet si ofruesi juaj për të marrë fjalëkalimin tuaj. Vazhdoni me këtë emër vetëm nëse jua ka dhënë ofruesi juaj.
       *[outgoing] Serveri dalës (SMTP) për { $asked } tregoi një certifikatë për { $name }, që i përket një organizate tjetër. Dikush mund të hiqet si ofruesi juaj për të marrë fjalëkalimin tuaj. Vazhdoni me këtë emër vetëm nëse jua ka dhënë ofruesi juaj.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Serveri hyrës (IMAP) në këtë kompjuter ({ $host }) ka certifikatën e vet, si Proton Mail Bridge. Besojini vetëm nëse keni konfiguruar një program të tillë. SHA-256: { $fingerprint }
       *[outgoing] Serveri dalës (SMTP) në këtë kompjuter ({ $host }) ka certifikatën e vet, si Proton Mail Bridge. Besojini vetëm nëse keni konfiguruar një program të tillë. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Përdor { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Besoji kësaj certifikate
accounts-incoming-port-a11y = Porta, Hyrëse (IMAP)
accounts-outgoing-port-a11y = Porta, Dalëse (SMTP)
accounts-incoming-security-a11y = Siguria, Hyrëse (IMAP)
accounts-outgoing-security-a11y = Siguria, Dalëse (SMTP)
accounts-outgoing-user-name-a11y = Emri i përdoruesit, Dalëse (SMTP)
accounts-outgoing-password-a11y = Fjalëkalimi, Dalëse (SMTP)
