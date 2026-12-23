# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Přepnout na JMAP
accounts-convert-wait = Nejdříve dokončete koncepty a čekající změny.
accounts-convert-later = Nejdříve odstraňte naplánované a odložené zprávy.
accounts-convert-failed = Přechod se nezdařil. IMAP zůstává beze změny.
accounts-convert-busy = Předchozí přechod se ještě dokončuje. Zkuste to za chvíli znovu.
accounts-convert-restart = Restartujte Nimbru, aby se předchozí přechod dokončil, a pak to zkuste znovu.
accounts-convert-save = Přechod byl přerušen. Data IMAP zůstala zachována.
accounts-check-jmap = Zjistit JMAP
accounts-checking-jmap = Zjišťování JMAP…
accounts-jmap-missing = Tento server JMAP nenabízí.
accounts-jmap-unreachable = Nepodařilo se spojit se serverem a zjistit JMAP.
accounts-jmap-found = Tento server nabízí i JMAP.
accounts-protocol = Protokol

accounts-no-microsoft = Tento účet se přihlašuje přes Microsoft, který na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    } není nastavený (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Přidání účtu Gmail vyžaduje nejdřív nastavit přihlášení přes Google.
accounts-sign-in-other = Přihlas se k druhému účtu v prohlížeči.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Žádný účet nebyl přidán: { $error }
accounts-already-there = Tento účet už v Nimbře je.
accounts-picture-not-yet = Nimbra zatím nemůže pro tento účet uložit obrázek. Zkus to za chvíli znovu.
# The button of the file picker for an account’s picture.
accounts-choose = Vybrat
accounts-continues-in-browser = Nimbra pokračuje ve svém hlavním okně a v prohlížeči.
accounts-allow-profile = Povol v prohlížeči přístup k profilu a pak se vrať.
accounts-photo-not-added = Fotka nebyla přidána: { $error }
accounts-allow-deletion = Povol v prohlížeči trvalé mazání a pak se vrať.
accounts-nothing-deleted = Nic nebylo smazáno: { $error }
accounts-cleared = Pošta uložená na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    } byla vymazána. Podle potřeby se stáhne znovu.
accounts-still-sending = Zpráva z tohoto účtu se ještě odesílá. Odhlas se znovu za chvíli.
# { $email } is the account’s address.
accounts-removed = Účet { $email } byl odebrán. Jeho pošta byla z { $os ->
        [macos] tohoto Macu
        [windows] tohoto PC
       *[linux] tohoto počítače
    } odstraněna.
# { $email } is the account’s address.
accounts-turned-off = Účet { $email } je vypnutý. Znovu ho zapneš v Nastavení › Účty.
accounts-still-sending-off = Zpráva z tohoto účtu se ještě odesílá. Vypni ho znovu za chvíli.
accounts-signed-out-other = Odhlášeno z tohoto účtu. Jeho pošta byla z { $os ->
        [macos] tohoto Macu
        [windows] tohoto PC
       *[linux] tohoto počítače
    } odstraněna.
accounts-signed-out = Odhlášeno. Pošta uložená na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    } byla odstraněna.
accounts-picture-not-opened = Nimbra nemohla tento soubor otevřít. Vyber jiný obrázek.
accounts-picture-not-read = Nimbra nemohla tento soubor přečíst. Vyber jiný obrázek.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Soukromé už od základu.
accounts-add-inbox = Přidat schránku
accounts-add-another-inbox = Přidat další schránku
accounts-another-address = Jiná adresa
accounts-close = Zavřít
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Účty
accounts-add-account = Přidat účet
accounts-card-google = Gmail a Google Workspace. Přihlášení na stránce Googlu.
accounts-card-google-app-password = Gmail s heslem aplikace z tvého účtu Google.
accounts-card-microsoft = Outlook.com, Hotmail a Microsoft 365. Přihlášení na stránce Microsoftu.
accounts-card-other = Fastmail, iCloud, Zoho nebo vlastní doména. Nimbra najde servery sama.
accounts-fastmail-title = Fastmail se přihlašuje tokenem API
accounts-fastmail-body = Vytvoř ho v nastavení Fastmailu s přístupem k poště a k odesílání e-mailů, aby Nimbra mohla odesílat. Tvé heslo zůstane u Fastmailu.
accounts-jmap-title = Tento server podporuje JMAP
accounts-jmap-body = Přihlas se heslem. Pokud tvůj poskytovatel vydává hesla aplikací nebo klíče API, funguje i ono.
accounts-jmap-foreign = Server JMAP uvedený pro { $asked } je { $name }, který patří jiné organizaci. Někdo se možná vydává za tvého poskytovatele, aby získal tvé heslo. Pokračuj s tímto serverem, jen pokud ti ho dal tvůj poskytovatel.
accounts-make-api-token = Vytvořit token API
accounts-google-review-title = Google Nimbru ještě posuzuje
accounts-google-review-body = Do té doby přidej Gmail s heslem aplikace. Zabere to minutu a vyžaduje zapnuté dvoufázové ověření.
accounts-make-app-password = Vytvořit heslo aplikace
accounts-make-app-specific-password = Vytvořit heslo pro aplikaci
accounts-step-by-step = Krok za krokem
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Raději IMAP?
accounts-use-password-instead = Použít raději heslo
accounts-use-imap-instead = Použít raději IMAP
accounts-takes-tokens = Tento server přijímá i tokeny API.
accounts-use-token-instead = Použít raději token API
accounts-has-jmap = Tento server podporuje i JMAP.
accounts-use-jmap-instead = Použít raději JMAP
accounts-manual-prompt = Znáš nastavení serveru?
accounts-manual-setup = Nastavit ručně

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Heslo
accounts-app-password = Heslo aplikace
accounts-api-token = Token API
accounts-user-name = Uživatelské jméno
accounts-jmap-server = Server JMAP
accounts-incoming = Příchozí (IMAP)
accounts-outgoing = Odchozí (SMTP)
accounts-port = Port
accounts-security = Zabezpečení
accounts-smtp-own-login = Pro odchozí server (SMTP) použít jiné přihlašovací údaje
accounts-password-hint = Heslo nebo heslo aplikace
accounts-username-hint = Obvykle tvá adresa
# The Gmail form’s app password field.
accounts-app-password-hint = 16 písmen od Googlu
accounts-token-hint = Sem vlož token
accounts-secret-hint = Heslo, heslo aplikace nebo klíč API
accounts-back = Zpět
accounts-help = Nápověda
accounts-checking = Ověřování…
accounts-add = Přidat

## What the form says under its fields.

accounts-finish-microsoft = Dokonči přihlášení k Microsoftu v prohlížeči…
accounts-checking-token = Hledání serveru a ověřování tokenu…
accounts-checking-jmap-password = Hledání serveru a ověřování hesla…
accounts-checking-password = Hledání serverů a ověřování hesla…
accounts-kept-token = Uloženo { $os ->
        [macos] v Klíčence tvého Macu
        [windows] ve Správci pověření Windows
       *[linux] v tvé přihlašovací klíčence
    }. Ve Fastmailu ho můžeš kdykoli zrušit.
accounts-kept-jmap = Uloženo { $os ->
        [macos] v tvé Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v tvé přihlašovací klíčence
    }. Dvoufázové přihlášení vyžaduje heslo aplikace nebo klíč API.
accounts-kept-password = Uloženo { $os ->
        [macos] v Klíčence tvého Macu
        [windows] ve Správci pověření Windows
       *[linux] v tvé přihlašovací klíčence
    }. Dvoufázové přihlášení vyžaduje heslo aplikace.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra nenašla servery tohoto účtu. Zkontroluj je výše.
accounts-whole-address = Zadej celou e-mailovou adresu.
accounts-paste-token = Vlož token API.
accounts-type-password = Zadej heslo k účtu.
accounts-smtp-login-missing = Zadej uživatelské jméno a heslo odchozího serveru.
accounts-smtp-login-refused = Odchozí server (SMTP) nepřijal své uživatelské jméno a heslo.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Účty { $provider } vyžadují vlastní přihlášení služby { $provider }, které Nimbra zatím nemá.
accounts-microsoft-off = Přihlášení přes Microsoft je v této zkušební verzi vypnuté.
accounts-microsoft-unreachable = Poštovní server Microsoftu není dostupný. Zkontroluj připojení a zkus to znovu.
accounts-no-jmap = Nimbra pro tuto adresu nenašla server JMAP. Zkontroluj adresu, nebo ji přidej v části Jiná adresa s heslem.
accounts-jmap-not-found = Nimbra pro tuto adresu nenašla server JMAP. Zadej jeho adresu výše, nebo přepni na IMAP.
accounts-jmap-server-missing = Zadej adresu serveru JMAP.
accounts-jmap-server-https = Server JMAP musí používat HTTPS.
accounts-jmap-server-invalid = Toto není platná adresa serveru JMAP.
accounts-google-app-password-only = Zadej heslo aplikace ze svého účtu Google. Nimbra zatím nemůže pro nové účty použít přihlášení přes Google.
accounts-server-unreachable = Server není dostupný. Zkontroluj připojení a zkus to znovu.
accounts-icloud-custom-domain = iCloud přihlašuje adresu na vlastní doméně tvou adresou iCloud, ne touto. Zadej ji níže jako Uživatelské jméno (končí na @icloud.com, @me.com nebo @mac.com) a použij heslo pro konkrétní aplikaci z account.apple.com.
accounts-use-app-password-google = Použij heslo aplikace ze svého účtu Google, ne heslo ke Googlu.
accounts-use-app-password-yahoo = Yahoo tu přijímá jen heslo aplikace, ne tvé heslo k Yahoo. Vytvoř ho v nastavení zabezpečení účtu Yahoo a vlož ho sem.
accounts-use-app-password-aol = AOL tu přijímá jen heslo aplikace, ne tvé heslo k AOL. Vytvoř ho v nastavení zabezpečení účtu AOL a vlož ho sem.
accounts-use-app-password-apple = iCloud tu přijímá jen heslo pro konkrétní aplikaci, ne heslo k Apple účtu. Vytvoř ho na account.apple.com v části Přihlašování a zabezpečení a vlož ho sem.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Odpověď serveru: „{ $said }“.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Příchozí server (IMAP) toto heslo nepřijal.{ $reason } Zkontroluj, že je u účtu zapnutý IMAP, a při dvoufázovém přihlášení použij heslo aplikace.
       *[outgoing] Odchozí server (SMTP) toto heslo nepřijal.{ $reason } Zkontroluj, že je u účtu zapnutý IMAP, a při dvoufázovém přihlášení použij heslo aplikace.
    }
accounts-server-not-reached = { $which ->
        [incoming] Příchozí server (IMAP) není dostupný. Zkontroluj jeho název a port.
       *[outgoing] Odchozí server (SMTP) není dostupný. Zkontroluj jeho název a port.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Příchozí server (IMAP): { $error }
       *[outgoing] Odchozí server (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Příchozí port je číslo, například 993 nebo 465.
       *[outgoing] Odchozí port je číslo, například 993 nebo 465.
    }
accounts-already-with-google = Tato adresa už v Nimbře je, s přihlášením přes Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Certifikát příchozího serveru (IMAP) je vystaven na jiný název: { $name }. Nimbra může použít tento název a certifikát ověří jako obvykle.
       *[outgoing] Certifikát odchozího serveru (SMTP) je vystaven na jiný název: { $name }. Nimbra může použít tento název a certifikát ověří jako obvykle.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Příchozí server (IMAP) pro { $asked } ukázal certifikát pro { $name }, který patří jiné organizaci. Někdo se možná vydává za tvého poskytovatele, aby získal tvé heslo. Pokračuj s tímto názvem, jen pokud ti ho dal tvůj poskytovatel.
       *[outgoing] Odchozí server (SMTP) pro { $asked } ukázal certifikát pro { $name }, který patří jiné organizaci. Někdo se možná vydává za tvého poskytovatele, aby získal tvé heslo. Pokračuj s tímto názvem, jen pokud ti ho dal tvůj poskytovatel.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Příchozí server (IMAP) na tomto počítači ({ $host }) má vlastní certifikát, jako Proton Mail Bridge. Důvěřuj mu, jen pokud na tomto počítači takový program běží. SHA-256: { $fingerprint }
       *[outgoing] Odchozí server (SMTP) na tomto počítači ({ $host }) má vlastní certifikát, jako Proton Mail Bridge. Důvěřuj mu, jen pokud na tomto počítači takový program běží. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Použít { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Důvěřovat tomuto certifikátu
accounts-incoming-port-a11y = Port, Příchozí (IMAP)
accounts-outgoing-port-a11y = Port, Odchozí (SMTP)
accounts-incoming-security-a11y = Zabezpečení, Příchozí (IMAP)
accounts-outgoing-security-a11y = Zabezpečení, Odchozí (SMTP)
accounts-outgoing-user-name-a11y = Uživatelské jméno, Odchozí (SMTP)
accounts-outgoing-password-a11y = Heslo, Odchozí (SMTP)
