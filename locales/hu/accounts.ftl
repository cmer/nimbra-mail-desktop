# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Váltás JMAP-ra
accounts-convert-wait = Előbb fejezd be a piszkozatokat és a függő módosításokat.
accounts-convert-later = Előbb töröld az ütemezett és elhalasztott leveleket.
accounts-convert-failed = A váltás nem sikerült. Az IMAP változatlan.
accounts-convert-busy = Az előző váltás még folyamatban van. Próbáld újra egy kicsit később.
accounts-convert-restart = Indítsd újra a Nimbrát az előző váltás befejezéséhez, majd próbáld újra.
accounts-convert-save = A váltás megszakadt. Az IMAP-adatok megmaradtak.
accounts-check-jmap = JMAP keresése
accounts-checking-jmap = JMAP keresése…
accounts-jmap-missing = Ez a szerver nem kínál JMAP-ot.
accounts-jmap-unreachable = Nem sikerült elérni a szervert a JMAP kereséséhez.
accounts-jmap-found = Ez a szerver JMAP-ot is kínál.
accounts-protocol = Protokoll

accounts-no-microsoft = Ez a fiók Microsofttal jelentkezik be, ami nincs beállítva ezen a { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Gmail-fiók hozzáadásához előbb be kell állítani a Google-bejelentkezést.
accounts-sign-in-other = Jelentkezzen be a másik fiókba a böngészőben.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nem lett fiók hozzáadva: { $error }
accounts-already-there = Ez a fiók már szerepel a Nimbrában.
accounts-picture-not-yet = A Nimbra még nem tud képet tárolni ehhez a fiókhoz. Próbálja újra egy pillanat múlva.
# The button of the file picker for an account’s picture.
accounts-choose = Kiválasztás
accounts-continues-in-browser = A Nimbra a fő ablakában és a böngészőben folytatódik.
accounts-allow-profile = Engedélyezze a profilját a böngészőben, majd térjen vissza.
accounts-photo-not-added = A fotó nem lett hozzáadva: { $error }
accounts-allow-deletion = Engedélyezze a végleges törlést a böngészőben, majd térjen vissza.
accounts-nothing-deleted = Semmi sem lett törölve: { $error }
accounts-cleared = Az ezen a { -device } tárolt levelek törölve. Szükség szerint újra letöltődnek.
accounts-still-sending = Ebből a fiókból még küldés alatt van egy üzenet. Jelentkezzen ki újra egy pillanat múlva.
# { $email } is the account’s address.
accounts-removed = Eltávolítva: { $email }. A levelei törlődtek ezen a { -device }.
# { $email } is the account’s address.
accounts-turned-off = Kikapcsolva: { $email }. A Beállítások › Fiókok részben kapcsolhatja be újra.
accounts-still-sending-off = Ebből a fiókból még küldés alatt van egy üzenet. Kapcsolja ki újra egy pillanat múlva.
accounts-signed-out-other = Kijelentkezett abból a fiókból. A levelei törlődtek ezen a { -device }.
accounts-signed-out = Kijelentkezett. Az ezen a { -device } tárolt levelek törlődtek.
accounts-picture-not-opened = A Nimbra nem tudta megnyitni ezt a fájlt. Válasszon másik képet.
accounts-picture-not-read = A Nimbra nem tudta beolvasni ezt a fájlt. Válasszon másik képet.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Alapból privát.
accounts-add-inbox = Postafiók hozzáadása
accounts-add-another-inbox = Másik postafiók hozzáadása
accounts-another-address = Másik cím
accounts-close = Bezárás
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Fiókok
accounts-add-account = Fiók hozzáadása
accounts-card-google = Gmail és Google Workspace. Bejelentkezés a Google oldalán.
accounts-card-google-app-password = Gmail, a Google-fiókjában létrehozott alkalmazásjelszóval.
accounts-card-microsoft = Outlook.com, Hotmail és Microsoft 365. Bejelentkezés a Microsoft oldalán.
accounts-card-other = Fastmail, iCloud, Zoho vagy saját domain. A Nimbra megkeresi a szervereket.
accounts-fastmail-title = A Fastmail API-tokennel jelentkezik be
accounts-fastmail-body = Hozzon létre egyet a Fastmail beállításaiban, hozzáféréssel a Mail és az Email submission részhez, hogy a Nimbra küldeni is tudjon. A jelszava a Fastmailnél marad.
accounts-jmap-title = Ez a szerver támogatja a JMAP-ot
accounts-jmap-body = Jelentkezzen be a jelszavával. Ha a szolgáltatója alkalmazásjelszót vagy API-kulcsot ad, azokkal is működik.
accounts-jmap-foreign = A(z) { $asked } címhez megadott JMAP-szerver a(z) { $name }, amely egy másik szervezeté. Lehet, hogy valaki az Ön szolgáltatójának adja ki magát, hogy megszerezze a jelszavát. Csak akkor folytassa ezzel a szerverrel, ha a szolgáltatója adta meg.
accounts-make-api-token = API-token létrehozása
accounts-google-review-title = A Google még ellenőrzi a Nimbrát
accounts-google-review-body = Addig alkalmazásjelszóval adja hozzá a Gmailt. Egy percig tart, és be kell hozzá kapcsolni a kétlépcsős azonosítást.
accounts-make-app-password = Alkalmazásjelszó létrehozása
accounts-make-app-specific-password = Alkalmazásspecifikus jelszó létrehozása
accounts-step-by-step = Lépésről lépésre
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Inkább IMAP-ot használna?
accounts-use-password-instead = Inkább jelszóval
accounts-use-imap-instead = Inkább IMAP-pal
accounts-takes-tokens = Ez a szerver API-tokent is elfogad.
accounts-use-token-instead = Inkább API-tokennel
accounts-has-jmap = Ez a szerver JMAP-ot is támogat.
accounts-use-jmap-instead = Inkább JMAP-pal
accounts-manual-prompt = Ismeri a szerver beállításait?
accounts-manual-setup = Kézi beállítás

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Jelszó
accounts-app-password = Alkalmazásjelszó
accounts-api-token = API-token
accounts-user-name = Felhasználónév
accounts-jmap-server = JMAP-szerver
accounts-incoming = Bejövő (IMAP)
accounts-outgoing = Kimenő (SMTP)
accounts-port = Port
accounts-security = Biztonság
accounts-smtp-own-login = Másik bejelentkezés használata a kimenő (SMTP) szerverhez
accounts-password-hint = Jelszó vagy alkalmazásjelszó
accounts-username-hint = Általában az e-mail-cím
# The Gmail form’s app password field.
accounts-app-password-hint = 16 betű a Google-tól
accounts-token-hint = Illessze be ide a tokent
accounts-secret-hint = Jelszó, alkalmazásjelszó vagy API-kulcs
accounts-back = Vissza
accounts-help = Súgó
accounts-checking = Ellenőrzés…
accounts-add = Hozzáadás

## What the form says under its fields.

accounts-finish-microsoft = Fejezze be a Microsoft-bejelentkezést a böngészőben…
accounts-checking-token = A szerver keresése és a token ellenőrzése…
accounts-checking-jmap-password = A szerver keresése és a jelszó ellenőrzése…
accounts-checking-password = A szerverek keresése és a jelszó ellenőrzése…
accounts-kept-token = Tárolás helye: { $os ->
        [macos] a Mac kulcskarikája
        [windows] Windows Hitelesítőadat-kezelő
       *[linux] a bejelentkezési kulcstartó
    }. A Fastmailnél bármikor visszavonható.
accounts-kept-jmap = Tárolás helye: { $os ->
        [macos] a kulcskarika
        [windows] Windows Hitelesítőadat-kezelő
       *[linux] a bejelentkezési kulcstartó
    }. A kétlépcsős bejelentkezéshez alkalmazásjelszó vagy API-kulcs kell.
accounts-kept-password = Tárolás helye: { $os ->
        [macos] a Mac kulcskarikája
        [windows] Windows Hitelesítőadat-kezelő
       *[linux] a bejelentkezési kulcstartó
    }. A kétlépcsős bejelentkezéshez alkalmazásjelszó kell.

## What went wrong while adding an account.

accounts-servers-not-found = A Nimbra nem találta a fiók szervereit. Ellenőrizze őket fent.
accounts-whole-address = Írja be a teljes e-mail-címét.
accounts-paste-token = Illessze be az API-tokent.
accounts-type-password = Írja be a fiók jelszavát.
accounts-smtp-login-missing = Írja be a kimenő szerver felhasználónevét és jelszavát.
accounts-smtp-login-refused = A kimenő (SMTP) szerver nem fogadta el a felhasználónevét és a jelszavát.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = A(z) { $provider }-fiókokhoz a szolgáltató saját bejelentkezése kell, ami a Nimbrában még nincs meg.
accounts-microsoft-off = A Microsoft-bejelentkezés ki van kapcsolva ebben az előzetes verzióban.
accounts-microsoft-unreachable = A Microsoft levelezőszervere nem érhető el. Ellenőrizze a kapcsolatot, és próbálja újra.
accounts-no-jmap = A Nimbra nem talált JMAP-szervert ehhez a címhez. Ellenőrizze a címet, vagy adja hozzá jelszóval a Másik cím alatt.
accounts-jmap-not-found = A Nimbra nem talált JMAP-szervert ehhez a címhez. Adja meg fent a címét, vagy váltson IMAP-ra.
accounts-jmap-server-missing = Írja be a JMAP-szerver címét.
accounts-jmap-server-https = A JMAP-szervernek HTTPS-t kell használnia.
accounts-jmap-server-invalid = Ez nem érvényes JMAP-szervercím.
accounts-google-app-password-only = Írjon be egy alkalmazásjelszót a Google-fiókjából. A Nimbra új fiókokhoz még nem tudja használni a Google-bejelentkezést.
accounts-server-unreachable = A szerver nem érhető el. Ellenőrizze a kapcsolatot, és próbálja újra.
accounts-icloud-custom-domain = Az iCloud a saját domainen lévő címet az iCloud-címével jelentkezteti be, nem ezzel. Írja be azt lent Felhasználónévként (@icloud.com, @me.com vagy @mac.com végű), és használjon alkalmazásspecifikus jelszót az account.apple.com oldalról.
accounts-use-app-password-google = A Google-fiókjából származó alkalmazásjelszót használjon, ne a Google-jelszavát.
accounts-use-app-password-yahoo = A Yahoo itt csak alkalmazásjelszót fogad el, a Yahoo-jelszavát nem. Hozzon létre egyet a Yahoo fiókbiztonsági beállításaiban, és illessze be.
accounts-use-app-password-aol = Az AOL itt csak alkalmazásjelszót fogad el, az AOL-jelszavát nem. Hozzon létre egyet az AOL fiókbiztonsági beállításaiban, és illessze be.
accounts-use-app-password-apple = Az iCloud itt csak alkalmazásspecifikus jelszót fogad el, az Apple-fiókja jelszavát nem. Hozzon létre egyet az account.apple.com oldalon, a Bejelentkezés és biztonság részben, és illessze be.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}A válasza: „{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] A bejövő (IMAP) szerver nem fogadta el a jelszót.{ $reason } Ellenőrizze, hogy az IMAP be van-e kapcsolva a fióknál, és kétlépcsős bejelentkezésnél használjon alkalmazásjelszót.
       *[outgoing] A kimenő (SMTP) szerver nem fogadta el a jelszót.{ $reason } Ellenőrizze, hogy az IMAP be van-e kapcsolva a fióknál, és kétlépcsős bejelentkezésnél használjon alkalmazásjelszót.
    }
accounts-server-not-reached = { $which ->
        [incoming] A bejövő (IMAP) szerver nem érhető el. Ellenőrizze a nevét és a portját.
       *[outgoing] A kimenő (SMTP) szerver nem érhető el. Ellenőrizze a nevét és a portját.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] A bejövő (IMAP) szerver: { $error }
       *[outgoing] A kimenő (SMTP) szerver: { $error }
    }
accounts-port-number = { $which ->
        [incoming] A bejövő port egy szám, például 993 vagy 465.
       *[outgoing] A kimenő port egy szám, például 993 vagy 465.
    }
accounts-already-with-google = Ez a cím már szerepel a Nimbrában, Google-lal.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] A bejövő (IMAP) szerver tanúsítványa egy másik névre szól: { $name }. A Nimbra használhatja ezt a nevet, és a tanúsítványt a szokásos módon ellenőrzi.
       *[outgoing] A kimenő (SMTP) szerver tanúsítványa egy másik névre szól: { $name }. A Nimbra használhatja ezt a nevet, és a tanúsítványt a szokásos módon ellenőrzi.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] A(z) { $asked } bejövő (IMAP) szervere a(z) { $name } névre szóló tanúsítványt mutatott, amely egy másik szervezeté. Lehet, hogy valaki az Ön szolgáltatójának adja ki magát, hogy megszerezze a jelszavát. Csak akkor folytassa ezzel a névvel, ha a szolgáltatója adta meg.
       *[outgoing] A(z) { $asked } kimenő (SMTP) szervere a(z) { $name } névre szóló tanúsítványt mutatott, amely egy másik szervezeté. Lehet, hogy valaki az Ön szolgáltatójának adja ki magát, hogy megszerezze a jelszavát. Csak akkor folytassa ezzel a névvel, ha a szolgáltatója adta meg.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] A számítógépen futó bejövő (IMAP) szervernek ({ $host }) saját tanúsítványa van, mint a Proton Mail Bridge-nek. Csak akkor bízzon meg benne, ha ilyen programot állított be. SHA-256: { $fingerprint }
       *[outgoing] A számítógépen futó kimenő (SMTP) szervernek ({ $host }) saját tanúsítványa van, mint a Proton Mail Bridge-nek. Csak akkor bízzon meg benne, ha ilyen programot állított be. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = { $name } használata
# The button under accounts-certificate-local.
accounts-certificate-trust = A tanúsítvány elfogadása
accounts-incoming-port-a11y = Port, Bejövő (IMAP)
accounts-outgoing-port-a11y = Port, Kimenő (SMTP)
accounts-incoming-security-a11y = Biztonság, Bejövő (IMAP)
accounts-outgoing-security-a11y = Biztonság, Kimenő (SMTP)
accounts-outgoing-user-name-a11y = Felhasználónév, Kimenő (SMTP)
accounts-outgoing-password-a11y = Jelszó, Kimenő (SMTP)
