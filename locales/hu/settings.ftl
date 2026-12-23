# Settings › General

settings-language = Nyelv
settings-language-detail = Menük, beállítások és értesítések. A Rendszer a { -device } beállított nyelvet használja.
settings-language-system = Rendszer

# The sections, in the sidebar and as each page's title.
settings-tab-general = Általános
settings-tab-accounts = Fiókok
settings-tab-appearance = Megjelenés
settings-tab-reading = Olvasás
settings-tab-composing = Írás
settings-tab-notifications = Értesítések
settings-tab-privacy = Adatvédelem és biztonság
settings-tab-assistants = Asszisztensek MCP
settings-tab-shortcuts = Billentyűparancsok
settings-tab-about = Névjegy
settings-tab-diagnostics = Diagnosztika
settings-sections-a11y = Beállítások részei

settings-cancel = Mégsem

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Névtelen
settings-address-name-placeholder = Kovács János
settings-always-bcc-placeholder = archivum@example.com
settings-alias-name-placeholder = Név
settings-search = Beállítások keresése
settings-shortcuts-search = Billentyűparancsok keresése

# Settings search results.
settings-search-empty = Nincs egyező beállítás

# Settings › Diagnostics

settings-diagnostics-detail = Jelentés a Nimbra állapotáról, ami segít egy probléma megoldásában, például ha egy fiók nem tölt be teljesen. Ezen a számítógépen készül, és sehová sem kerül, amíg el nem küldi vagy ki nem másolja. A címek, jelszavak és bejelentkezések rejtve vannak, és egyetlen levele sincs benne.
settings-diagnostics-making = A jelentés készítése…
settings-diagnostics-email = E-mail a támogatásnak
# { $address } is support's email address.
settings-diagnostics-emailed = A fő ablakban megnyílt egy üzenet ide: { $address }, a jelentéssel mellékelve. Írja le, mi történt, majd küldje el.
settings-diagnostics-copy = Másolás
settings-diagnostics-copied = Kimásolva. Illessze be egy üzenetbe ide: { $address }, vagy egy GitHub-jelentésbe.
settings-diagnostics-log = Naplófájl mutatása
settings-diagnostics-refresh = Frissítés
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Jelentés a Nimbra állapotáról, ami segít egy probléma megoldásában, például ha egy fiók nem tölt be teljesen. Ezen a számítógépen készül, és sehová sem kerül, amíg el nem küldi vagy ki nem másolja.
settings-diagnostics-private = A címek, jelszavak és bejelentkezések rejtve vannak, és egyetlen levele sincs benne.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Jelentés ideje
settings-diagnostics-mailbox = Megjelenített postafiók
settings-diagnostics-state-sample = Mintalevelek
settings-diagnostics-state-signed-out = Kijelentkezve
settings-diagnostics-state-signing-in = Bejelentkezés
settings-diagnostics-state-loading = Betöltés
settings-diagnostics-state-loaded = Betöltve
settings-diagnostics-state-failed = Sikertelen
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Várakozás a szerverre, 1 próbálkozás
       *[other] Várakozás a szerverre, { $count } próbálkozás
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Még nincs fiók
settings-diagnostics-shown = Megjelenítve
settings-diagnostics-all-kept = Minden tárolva
settings-diagnostics-downloading = Letöltés
settings-diagnostics-paused = Szüneteltetve
settings-diagnostics-stopped = Leállt
settings-diagnostics-not-started = Nem indult el
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } beszélgetés
       *[other] { $count } beszélgetés
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = eddig: { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Utolsó hiba: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Küldésre vár
settings-diagnostics-changes =
    { $n ->
        [one] { $count } módosítás
       *[other] { $count } módosítás
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Egyszer leállt
       *[other] { $count } alkalommal leállt egymás után
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Utolsó próbálkozás: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Napló
settings-diagnostics-lines =
    { $n ->
        [one] { $count } sor
       *[other] { $count } sor
    }
settings-diagnostics-no-log = Ezen a rendszeren nincs napló.
settings-diagnostics-log-empty = A napló üres.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Sortörés
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Napló törlése
settings-diagnostics-clear-title = Törli a naplót?
settings-diagnostics-clear-detail = A Nimbra naplója ezen a számítógépen kiürül, és az új sorok mostantól kezdődnek. Ez nem vonható vissza.
settings-diagnostics-clear-confirm = Törlés
settings-diagnostics-clear-failed = A naplót nem sikerült törölni.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Letiltott feladók
settings-blocked-what = A leveleik egyenesen a Letiltott címkéhez kerülnek, olvasottként, és soha nem küldenek értesítést.
settings-blocked-how = Valaki letiltásához nyissa meg az üzenetét, és válassza az üzenet ⋯ menüjének letiltás parancsát.
settings-blocked-none = Senki sincs letiltva
settings-blocked-unblock = Tiltás feloldása
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Nincs

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] A macOS nem tette a Nimbrát alapértelmezett levelezőalkalmazássá. Próbálja újra egy pillanat múlva.
        [windows] A Windows nem tette a Nimbrát alapértelmezett levelezőalkalmazássá. Próbálja újra egy pillanat múlva.
       *[linux] A rendszer nem tette a Nimbrát alapértelmezett levelezőalkalmazássá. Próbálja újra egy pillanat múlva.
    }

# The dialog before removing an account.
settings-sign-out = Kijelentkezés
# { $email } is the account's address.
settings-sign-out-title = Kijelentkezik ebből: { $email }?
settings-sign-out-detail = A Nimbra kijelentkezik belőle, és törli a leveleit ezen a { -device }. A szerveren lévő levelei és a többi fiókja változatlanok maradnak.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Fiók kikapcsolása
settings-account-turn-on = Fiók bekapcsolása
# The switch's tip when the account is the only one on.
settings-account-last-on = Legalább egy fiók bekapcsolva marad

# Settings › General

settings-login = A Nimbra megnyitása bejelentkezéskor
settings-check-every = Új levelek ellenőrzése
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } mp
settings-minutes = { $n } perc
settings-save-to = Mellékletek mentése ide
settings-save-downloads = Letöltések
# The choice that picks a folder (before one is picked).
settings-save-other = Egyéb…
settings-save-ask = Rákérdezés minden alkalommal
# The button of the system's folder picker.
settings-save-choose = Kiválasztás
# { $folder } is the folder's name.
settings-save-ask-detail = Minden fájlnál rákérdez, kiindulva innen: { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] A Nimbra megjelenítése a menüsorban
       *[other] A Nimbra megtartása az értesítési területen
    }
settings-tray-detail =
    { $os ->
        [macos] A menüsorban lévő ikonjáról megnyithatja a Nimbrát, ellenőrizheti a leveleket, vagy kiléphet belőle.
       *[other] Az ablak bezárása után a Nimbra tovább fut az értesítési területen, ellenőrzi a leveleket és értesíti Önt. Kilépni az ikon menüjéből lehet.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Az asztali környezetnek nincs értesítési területe, ahol a Nimbra maradhatna, ezért az ablak bezárásakor a Nimbra kilép.
settings-auto-update = Automatikus frissítés
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Néhány óránként új verziót keres a nimbra.me oldalon, a háttérben letölti, és újraindítást kér. Az ellenőrzés a kérésen kívül semmit sem küld.
        [windows] Néhány óránként új verziót keres a Nimbra GitHub-kiadásai között, a háttérben letölti, és újraindítást kér. Az ellenőrzés a kérésen kívül semmit sem küld.
       *[linux] Néhány óránként új verziót keres a nimbra.me oldalon, és felajánlja. A rendszer a Nimbra csomagforrásából telepíti, majd Ön újraindítja. Az ellenőrzés a kérésen kívül semmit sem küld.
    }
settings-mail-app = Alapértelmezett levelezőalkalmazás
settings-mail-app-make-default = Legyen alapértelmezett
settings-mail-app-windows = Megnyitja a Windows Gépházat, ahol a Nimbrát választhatja az e-mailekhez.

# Settings › Accounts

settings-account-add = Fiók hozzáadása
settings-no-account = Még nincs fiók
settings-drag-to-reorder = Húzza az átrendezéshez
# Tooltips of an account's photo.
settings-account-choose-picture = Kép kiválasztása
settings-account-remove-picture = Kép eltávolítása
settings-account-sign-in-again = Újbóli bejelentkezés
settings-account-sign-in-again-tip = Bejelentkezés új jelszóval vagy API-kulccsal
# A Fastmail account's button, for a new API token.
settings-account-new-token = Új token
settings-account-new-token-tip = Bejelentkezés új API-tokennel
settings-account-photo-sign-in-tip = A Microsoft-fotója megjelenítéséhez
settings-account-photo-microsoft = Microsoft-fotó megjelenítése
settings-account-photo-microsoft-detail = Kattintson fent az Újbóli bejelentkezésre, hogy a Microsoft megossza. Addig választhat saját képet.
settings-account-photo-google = Google-fotó megjelenítése
settings-account-photo-google-detail = Engedélyezze egyszer az alapprofilját a böngészőben, ugyanezzel a fiókkal.
settings-account-photo-allow = Engedélyezés
settings-account-photo-letter = Betű a fotója helyett?
settings-account-photo-letter-detail = A Google minden alkalmazásnak ezt a képet adja. A sajátjához a People API-nak bekapcsolva kell lennie a Nimbra Google Cloud-projektjében.
settings-account-photo-check-again = Újraellenőrzés
settings-account-photo-none = A Google-nél nincs fotó ehhez a fiókhoz
settings-account-photo-none-detail = Ha beállított egyet, lehet, hogy a Workspace-rendszergazdája elrejti az alkalmazások elől.

# Settings › Appearance

settings-theme = Téma
settings-theme-system = Rendszer
settings-theme-light = Világos
settings-theme-dark = Sötét
settings-colors = Színek
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridián
settings-colors-custom = Egyéni
settings-custom-start = Kiindulás
settings-custom-start-detail = Átmásolja egy készlet világos és sötét színeit, hogy onnan módosítsa őket
settings-custom-start-pick = Válasszon…
settings-custom-editing = Szerkesztés
settings-custom-editing-detail = A világos és a sötét témának saját színei vannak
settings-custom-background = Háttér
settings-custom-text = Szöveg
settings-custom-sidebar = Oldalsáv
settings-custom-sidebar-text = Oldalsáv szövege
settings-custom-icons = Oldalsáv ikonjai
settings-custom-icons-detail = Mappák és címkék mind a saját színükben, vagy mind az oldalsáv szövegének színében
settings-custom-icons-color = Többszínű
settings-custom-icons-plain = Egy szín
settings-custom-accent = Kiemelés
settings-custom-gradient-end = Színátmenet vége
settings-custom-alert = Törlés és figyelmeztetések
settings-custom-star = Csillagok és emlékeztetők
settings-custom-done = Kész
settings-custom-hex-detail = Hex szín, vagy ezek egyike
settings-custom-low-contrast = Egyes szövegek nehezen olvashatók a hátterükön
settings-custom-send = Küldés
settings-interface-size = Felület mérete
settings-interface-size-detail = Minden a Nimbra ablakaiban ({ -alt }{ -mod }+ és { -alt }{ -mod }−)
settings-follow-text-size = A rendszer szövegméretének követése
settings-follow-text-size-detail = A felület mérete a rendszer akadálymentességi beállításaiban megadott szövegmérettel együtt nő
settings-text-size = Levelek betűmérete
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Az e-mailek szövege: { $size } ({ -mod }+ és { -mod }−)
settings-contrast = Kontraszt
settings-contrast-detail = A Fokozott erősebben rajzolja a szöveget és a széleket. A Rendszer a rendszer akadálymentességi beállításait követi.
settings-contrast-system = Rendszer
settings-contrast-increased = Fokozott
settings-scrollbars = Görgetősávok megjelenítése
settings-scrollbars-detail = Sáv minden görgethető lista és e-mail mellett: látod, hol tartasz, és húzással mozoghatsz.
settings-app-icon = Alkalmazásikon
settings-inbox-type = Bejövő típusa
settings-inbox-default = Alapértelmezett
settings-inbox-starred-first = Csillagozottak elöl
settings-reading-pane = Olvasóablak
settings-pane-right = A listától jobbra
settings-pane-no-split = Nincs felosztás
settings-density = Sűrűség
settings-density-default = Alapértelmezett
settings-density-comfortable = Kényelmes
settings-density-compact = Tömör
settings-separation = Az üzenetek között
settings-separation-none = Semmi
settings-separation-lines = Vonalak
settings-separation-stripes = Sávok
settings-subject-own-line = Tárgy külön sorban
settings-subject-own-line-detail = Az üzenetlistában az e-mail eleje a tárgy alá kerül.
settings-two-line-preview = Előnézet két sorban
settings-two-line-preview-detail = A tárgy alatt az e-mail eleje két sort foglal el, egy sor magasságában.
settings-unread-stand-out = Olvasatlan levelek kiemelése
settings-unread-stand-out-detail = Olvasatlan levelek félkövéren, olvasottak visszafogottabban.
settings-account-colors = Fiókszínek
settings-account-colors-detail = Több fiók listájában, például az Összes bejövőben, minden levél bal oldalán egy keskeny sáv mutatja a fiókja színét.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Nap és hold
settings-inbox-zero-classic = Klasszikus
settings-row-buttons = Gombok egy beszélgetésen, legfeljebb négy
settings-row-button-done = Késznek jelölés
settings-row-button-snooze = Elhalasztás
settings-row-button-remind = Emlékeztessen, ha nem jön válasz
settings-row-button-read = Olvasottnak vagy olvasatlannak jelölés
settings-row-button-star = Csillagozás
settings-row-button-trash = Áthelyezés a kukába
settings-row-button-spam = Spam bejelentése
settings-newest-first = Legújabb üzenet elöl
settings-newest-first-detail = A beszélgetések a legutóbbi üzenettel felül nyílnak meg.
settings-conversations = Üzenetek csoportosítása beszélgetésekbe
settings-conversations-detail = A válaszok egy sorban vannak együtt. Kikapcsolva a lista minden e-mailt külön mutat.
settings-pictures = Profilképek

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Kicsi
settings-text-size-default = Alapértelmezett
settings-text-size-medium = Közepes
settings-text-size-large = Nagy
settings-text-size-extra-large = Nagyon nagy
settings-text-size-huge = Óriási
settings-text-size-largest = Legnagyobb
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Betűméret: { $size }
settings-text-size-back-to-default = Vissza az alapértelmezettre

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatikus
settings-app-icon-nimbra-light = Nimbra világos
settings-app-icon-nimbra-dark = Nimbra sötét
settings-app-icon-daybreak = Hajnal
settings-app-icon-borealis = Sarki fény
settings-app-icon-ember = Parázs
settings-app-icon-tide = Dagály
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Papír
settings-app-icon-full-moon = Telihold
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luxus
settings-app-icon-blue-moon = Kék hold
settings-app-icon-lunar-tide = Holddagály
settings-app-icon-starlight = Csillagfény
settings-app-icon-detail = Megjelenik { -dock }, akkor is, ha a Nimbra be van zárva.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Névjegyek
settings-apple-contacts = Apple Kontaktok
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Újra
settings-contacts-allow = Hozzáférés engedélyezése
settings-contacts-open-settings = Rendszerbeállítások megnyitása
settings-encrypted-dns = Titkosított DNS
settings-encrypted-dns-detail = A képek keresése HTTPS-en keresztül az 1.1.1.1 címre megy.

# Settings › Reading

settings-mark-read = Olvasottnak jelölés
settings-mark-read-opened = Megnyitáskor
settings-mark-read-after =
    { $n ->
        [one] { $n } másodperc után
       *[other] { $n } másodperc után
    }
settings-mark-read-manually = Kézzel
settings-space-next-unread = A szóköz megnyitja a következő olvasatlant
settings-space-next-unread-detail = Egy üzenet végén a szóköz a következő olvasatlan beszélgetésre lép.
settings-original = Eredeti formázás mutatása
settings-original-detail = Egy üzenet váltásához nyomja meg a ⇧V billentyűt.
settings-images = Távoli képek betöltése
settings-images-detail = A képekből a feladók megtudhatják, hogy megnyitotta a levelüket.
settings-images-from = Képek betöltése mindig ezektől
settings-images-from-what = A távoli képeik akkor is betöltődnek, ha a képek ki vannak kapcsolva, ha a levél igazolja, hogy tőlük jött.
settings-images-from-how = Feladó vagy domain hozzáadásához válassza a „Mindig ettől” lehetőséget a „Képek betöltése” alatt valamelyik levelükben.
settings-images-from-none = Még senki
settings-images-from-remove = Eltávolítás
settings-reader-images = Képek mutatása olvasónézetben
settings-reader-images-detail = Kapcsolja ki a zavartalan olvasáshoz. Egy levél képeit így is megjelenítheti.
settings-dark-emails = E-mailek sötétítése sötét témában
settings-dark-emails-detail = A képek megtartják a színeiket.

# Settings › Composing

settings-undo-send = Küldés visszavonása
settings-undo-send-off = Ki
settings-quote = Az eredeti üzenet belefoglalása a válaszokba
settings-done-after-answer = Késznek jelölés válasz vagy továbbítás után
settings-done-after-answer-detail = Az elküldés után a beszélgetés kikerül a Bejövőből, mint a Kész esetén.
settings-send-from = Új üzenetek küldése innen
settings-send-from-detail = Az Összes bejövő nézetben és más alkalmazásokból érkező hivatkozásoknál használatos. Egyetlen fiók esetén annak saját címe lesz használva.

# Settings › Composing › Addresses

settings-addresses = Címek
settings-addresses-no-account = Adjon hozzá egy fiókot, hogy a többi címéről is küldhessen.
settings-addresses-account = Fiók
settings-addresses-account-gmail = A címek, amelyekről ez a fiók küldhet, ahogy a Gmail felsorolja őket.
settings-addresses-account-jmap = A címek, amelyekről ez a fiók küldhet, ahogy a szervere felsorolja őket, és amelyeket Ön ad hozzá.
settings-addresses-account-other = Más címek, amelyekről ez a fiók küld. A válasz arról a címről megy el, amelyre az üzenetet küldték.
settings-addresses-name = Az Ön neve
settings-addresses-name-detail = Az erről a címről küldött levelek ezzel a névvel mennek el, például „Kovács János <janos@kovacs.hu>”. Hagyja üresen, ha csak a címet küldené.
settings-always-bcc = Mindig titkos másolat
settings-always-bcc-detail = A fiók minden elküldött levele, a válaszok és továbbítások is, titkos másolatként ezekre a címekre is elmegy. Vesszővel válassza el őket. Egy levélből a Titkos másolat mezőben veheti ki.
# { $address } is where replies go.
settings-addresses-reply-to = A válaszok ide mennek: { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = A Gmailből
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Szerver: { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Forrás: { $server }
settings-addresses-gmail-default = Az új üzenetek erről a címről indulnak, mint a Gmailben.
settings-addresses-remove = Cím eltávolítása
settings-addresses-unaligned = A Gmail a saját szervereiről küldi, ezért egyes címzettek spamnek tekinthetik. A Gmailben küldje a cím saját SMTP-szerverén keresztül, vagy adja hozzá a Gmailt a domain SPF- és DKIM-rekordjaihoz.
settings-addresses-add-gmail = Cím hozzáadása
settings-addresses-add-gmail-detail = A Gmail előbb ellenőrzi, hogy az Öné. A Nimbra átveszi, amikor elkészült.
settings-addresses-open-gmail = Gmail-beállítások megnyitása
settings-addresses-add = Hozzáadás
# Under the card of addresses.
settings-addresses-caption-gmail = Ezek a Gmail „Levél küldése másként” beállításából származnak, és szinkronban maradnak vele. A Gmail csak akkor küld egy címről, ha azt ott megerősítették.
settings-addresses-caption-jmap = Előbb adja hozzá a címet identitásként a szolgáltatója beállításaiban. A Nimbra átveszi, amikor elkészült, és beírt címről csak akkor küld, ha egy identitás lefedi.
settings-addresses-caption-other = Előbb állítsa be a címet a levelezési szolgáltatójánál. A Nimbra ennek a fióknak a szerverén keresztül küld róla, és egy szerver, amely nem ismeri, elutasíthatja az üzenetet, vagy a saját címéről küldheti el.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Ez nem e-mail-cím.
settings-addresses-own-address = Ez a fiók saját címe.
settings-addresses-already-there = Ez a cím már szerepel.

# Settings › Composing › Signatures

settings-signatures = Aláírások
settings-signatures-by-address = Aláírások címenként
settings-signature-gmail-own = A Gmailben van aláírás ehhez a címhez. Használja a fiók alapértelmezettjeként.
settings-signature-use-gmail = A Gmailé
settings-signature-use-gmail-tip = Hozzáadja a Gmailben ehhez a címhez tartozó aláírást
settings-signature-account-default = Fiók alapértelmezettje
settings-signature-none = Nincs aláírás
settings-signatures-no-account = Adjon hozzá egy fiókot, hogy aláírásokat adhasson neki.
settings-signatures-account = Minden fióknak megvannak a saját aláírásai, és a mindegyikkel megosztottak.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Egy fióknak legfeljebb { $n } aláírása lehet.
settings-signature-new = Új aláírás
settings-signature-sent-with = A Nimbra alkalmazással küldve
# Beside the default signature, and its badge.
settings-signature-default = Alapértelmezett
settings-signature-make-default = Legyen alapértelmezett
settings-signature-none-detail-empty = Az ebből a fiókból küldött üzeneteknek nincs aláírása. Hozzon létre egyet az Új aláírással.
settings-signature-none-detail = Az ebből a fiókból küldött üzenetek aláírás nélkül indulnak. Bármikor választhat egyet a szerkesztőben.
settings-signature-shared = Használat minden fiókban
settings-signature-shared-detail = Ugyanaz az aláírás az összes fiókjában. Az itteni módosítás mindegyikben megjelenik.
# Over the signature's name field (shown in capitals).
settings-signature-name = Név
settings-signature-delete = Aláírás törlése
# The editor's three forms.
settings-signature-text = Szöveg
settings-signature-html = HTML
settings-signature-preview = Előnézet
settings-signature-mode-a11y = Aláírás formátuma
settings-signature-text-hint = Úgy formázható, mint egy üzenet: { -mod }B, { -mod }I, { -mod }U, és { -mod }K a hivatkozásokhoz.
settings-signature-html-hint = A szkriptek, űrlapok és nem biztonságos hivatkozások mentéskor eltávolításra kerülnek.
settings-signature-preview-hint = A képek ezen a { -device } vannak tárolva.
settings-signature-refresh-images = Képek frissítése
settings-signature-ai-tip = Elkészítés az írássegéddel
settings-signature-ai-placeholder = Írd le az aláírásod: név, beosztás, telefon, linkek…
settings-signature-ai-change = Kérj változtatást: kisebb, egy link, két oszlop…
settings-signature-ai-hint = Mondd el, mi legyen benne: neved, beosztásod, cég, telefon, webhely és színek. Logóhoz add meg a https:// címét. Minden válasz lecseréli az aláírást, a Visszavonás pedig visszahozza az előzőt.
settings-signature-ai-go = Elkészítés
settings-signature-ai-stop = Leállítás
settings-signature-ai-writing = Az aláírás készül…
settings-signature-ai-notice = Ez elküldi a kérésed és a mostani aláírásod ide: { $provider }, annak feltételei szerint. Csak egyszer kérdezünk rá.
settings-signature-ai-undo = Visszavonás
settings-signature-ai-undo-tip = Vissza az aláíráshoz, amilyen az írássegéd módosítása előtt volt
settings-signature-html-only = Ebben az aláírásban olyan HTML van, amelyet a szövegszerkesztő nem tud megtartani. Szerkessze HTML-ben.
settings-signature-edit-html = Szerkesztés HTML-ben
settings-signature-empty = Ez az aláírás üres.
settings-signature-placeholder = Írja meg az aláírását…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Kép
settings-signature-picture-detail = Logó vagy fénykép: PNG, JPEG, GIF vagy WebP. Minden üzenetbe bekerül, nem mellékletként. A kurzor helyére kerül: húzással áthelyezheti, kattintással átméretezheti.
settings-signature-picture-add = Kép hozzáadása…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Hozzáadás…
# The Open dialog's button.
settings-signature-picture-prompt = Kiválasztás
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = A fájlt nem sikerült beolvasni.
settings-signature-picture-too-large = Ez a fájl nagyobb 10 MB-nál. Válasszon kisebbet.
settings-signature-picture-not-picture = A Nimbra nem tudja használni ezt a fájlt. Válasszon PNG, JPEG, GIF vagy WebP képet.
settings-signature-picture-too-detailed = Ez a kép túl részletes egy aláíráshoz. Egy egyszerűbb logó működik a legjobban.
settings-signature-picture-not-saved = A képet nem sikerült menteni ezen a { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Törli ezt: „{ $name }”?
settings-signature-delete-shared = Megosztott, ezért minden fiókból eltűnik. A már elküldött üzenetekben és a piszkozatokban változatlanul megmarad.
settings-signature-delete-detail = Az új üzenetek már nem használhatják. A már elküldött üzenetekben és a piszkozatokban változatlanul megmarad.
settings-signature-delete-confirm = Törlés

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Billentyűkiosztás
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Egy eltér ettől: { $preset }
       *[other] { $n } eltér ettől: { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Visszaállítja az összes billentyűparancsot?
settings-shortcuts-reset-confirm = Visszaállítás
settings-shortcuts-reset-own =
    { $n ->
        [one] Az egy módosított billentyűparancs visszakapja a saját billentyűit.
       *[other] A(z) { $n } módosított billentyűparancs visszakapja a saját billentyűit.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Az egy módosított billentyűparancs visszakapja a(z) { $preset } billentyűit.
       *[other] A(z) { $n } módosított billentyűparancs visszakapja a(z) { $preset } billentyűit.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = A(z) { $preset } billentyűparancsait használja?
settings-shortcuts-preset-confirm = { $preset } használata
settings-shortcuts-preset-detail =
    { $n ->
        [one] Az egy módosított billentyűparancs is a(z) { $preset } billentyűit kapja.
       *[other] A(z) { $n } módosított billentyűparancs is a(z) { $preset } billentyűit kapja.
    }

# Settings › Notifications

settings-notify = Értesítés új levelekről
settings-mute-new-mail = Új levelek értesítéseinek némítása
settings-mute-spaces = Terek némítása
# Under a switch the system's settings keep from working.
settings-notifications-blocked = A Nimbra számára kikapcsolva itt: { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Teszt küldése
settings-notification-testing = Várakozás a rendszerre…
settings-notification-failed = Nem sikerült értesítést küldeni. Ellenőrizd a rendszerbeállításokat.
settings-guide-ask = Új levél értesítések engedélyezése
settings-guide-ask-detail = A { -device } megkérdezi, küldhet-e neked értesítéseket a Nimbra.
settings-guide-allow = Engedély kérése
settings-guide-prompt = Várakozás az engedélyre
settings-guide-prompt-detail = Válaszd az „Engedélyezés” lehetőséget a(z) { -os } kérésében.
settings-guide-checking = Értesítési beállítások ellenőrzése…
settings-guide-bundle = Az értesítések beállításához nyisd meg a Nimbra.app-ot.
settings-guide-unavailable = Nem sikerült elérni az értesítési beállításokat
settings-guide-manual = Nyisd meg: Rendszerbeállítások › Értesítések › Nimbra, majd térj vissza ide.
settings-guide-blocked = A Nimbra értesítései ki vannak kapcsolva ezen a gépen ({ -device })
settings-guide-still-blocked = Az értesítések továbbra is ki vannak kapcsolva a Rendszerbeállításokban
settings-guide-still-quiet = A szalagértesítések továbbra is ki vannak kapcsolva a Rendszerbeállításokban
settings-guide-allow-detail = A Rendszerbeállítások › Értesítések › Nimbra alatt kapcsold be az „Értesítések engedélyezése” opciót. A teszthez térj vissza ide.
settings-guide-quiet = A szalagértesítések ki vannak kapcsolva
settings-guide-banner-detail = A Rendszerbeállítások › Értesítések › Nimbra alatt válaszd a „Szalagértesítések” vagy „Figyelmeztetések” lehetőséget. A teszthez térj vissza ide.
settings-guide-open = Rendszerbeállítások megnyitása
settings-guide-check = Ellenőrzés újra
settings-guide-ready = Az értesítések engedélyezve vannak
settings-guide-sample = Ez egy tesztértesítés a Nimbrától.
settings-guide-test-detail = Küldj egy tesztszalagot a leveleid használata nélkül.
settings-guide-confirm = Láttad a tesztszalagot?
settings-guide-seen = Igen, láttam
settings-guide-not-seen = Nem
settings-guide-done = Az értesítések működnek
settings-guide-missing = Fókusz és szalagok ellenőrzése
settings-guide-focus = A Vezérlőközpontban nézd meg, hogy egy Fókusz nem némítja-e el a Nimbrát. A Rendszerbeállítások › Értesítések › Nimbra alatt válaszd a „Szalagértesítések” vagy „Figyelmeztetések” lehetőséget. Aztán próbáld újra.
settings-notify-about = Értesítés ezekről
settings-notify-inbox = Bejövő
settings-notify-all-folders = Összes mappa
settings-notify-all-folders-detail = A saját mappái és címkéi is. A Spam, a Kuka és az Elküldött soha.
settings-sound = Hang lejátszása
settings-sound-hear = Meghallgatás
settings-notification-pictures = Feladók képeinek mutatása
settings-notification-buttons = Értesítések gombjai
settings-badge = Jelvény az alkalmazásikonon
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Olvasatlanok számának megjelenítése a menüsorban
settings-menu-bar-count-off = Használatához kapcsold be A Nimbra megjelenítése a menüsorban beállítást az Általános részben.
settings-badge-counts = A jelvény számlálója
settings-badge-spaces = Terek a jelvényen

# Settings › Privacy & Security

settings-mail-here = Levelek ezen a { -device }
settings-keep-mail = Levelek tárolása ezen a { -device }
settings-keep-mail-every = Minden fióknak. Egy fióknak saját beállítása lehet a saját oldalán, a Fiókok alatt.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } hét
       *[other] { $n } hét
    }
settings-keep-months =
    { $n ->
        [one] { $n } hónap
       *[other] { $n } hónap
    }
settings-keep-years =
    { $n ->
        [one] { $n } év
       *[other] { $n } év
    }
settings-keep-everything = Mindent
settings-clear = Az ezen a { -device } tárolt levelek törlése
settings-clear-detail = A levelei a szerveren maradnak, és szükség szerint újra letöltődnek.
settings-clear-detail-contacts = A levelei a szerveren maradnak, és szükség szerint újra letöltődnek. Amit a Nimbra az Apple Kontaktokból tárol, az is törlődik, és az Apple Kontaktok kikapcsol.
settings-clear-button = Törlés
# Privacy's Clear: every account's mail.
settings-clear-all-button = Összes törlése
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Kattintson újra a törléshez
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Felhasználva ezen a { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } 1 fiókban
       *[other] { $messages } { $accounts } fiókban
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } üzenet
       *[other] { $count } üzenet
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Ez a fiók · { $size }
settings-storage-other-accounts = Többi fiók · { $size }
settings-storage-other-apps = Más alkalmazások · { $size }
settings-storage-free = Szabad · { $free } / { $total }
settings-usage-counts = Névtelen használati számlálás
settings-usage-counts-detail = Minden indításkor egyetlen számlálás megy el az alkalmazás és a { -os } verziószámával: nincs azonosító, nincs cím, semmi a leveleiről. Ebből tudjuk, hányan használják a Nimbrát.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Titkosítva a lemezen
settings-fact-encrypted-detail =
    { $os ->
        [macos] Az ezen a { -device } lévő leveleket egy kulcs zárja, amely csak a kulcskarikájában van tárolva.
        [windows] Az ezen a { -device } lévő leveleket egy kulcs zárja, amely csak a Windows Hitelesítőadat-kezelőben van tárolva.
       *[linux] Az ezen a { -device } lévő leveleket egy kulcs zárja, amely csak a bejelentkezési kulcstartójában van tárolva.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Bejelentkezések a kulcskarikában
        [windows] Bejelentkezések a Hitelesítőadat-kezelőben
       *[linux] Bejelentkezések a kulcstartóban
    }
settings-fact-sign-ins-detail = A jelszavak és bejelentkezések soha nem kerülnek fájlba.
settings-fact-scopes = Csak amire szüksége van
settings-fact-scopes-detail = A Nimbra olvasásra, rendszerezésre és küldésre kér engedélyt. A végleges törléshez egyszer kér.
settings-fact-safe = Biztonságos megjelenítés
settings-fact-safe-detail = A szkriptek soha nem futnak, a hivatkozások a böngészőben nyílnak meg. A távoli képekről, amelyekből a feladók megtudhatják, hogy megnyitotta a levelüket, Ön dönt a Beállítások › Olvasás részben.
settings-shortcuts-how = Kattintson egy billentyűparancsra a módosításához. Az Esc megszakítja.
settings-shortcuts-search-clear = Törlés
settings-shortcuts-no-match = Nincs egyező billentyűparancs
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Semmi sem ezt a nevet viseli: „{ $query }”. Próbálkozzon más szóval.
settings-shortcuts-reset-all = Összes billentyűparancs visszaállítása
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Nyomjon le egy billentyűparancsot
settings-shortcuts-no-key = Nincs billentyű
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Visszaállítás
settings-shortcuts-replace = Csere
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } és { $two }
settings-shortcuts-more = { $one }, { $two } és még { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = A billentyűit ({ $key }) most ez használja: { $names }. Visszaveszi őket?
settings-shortcuts-replace-question = { $key }: már ez használja: { $names }. Lecseréli?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Itt ⌘ vagy ⌃ billentyűvel együtt használjon billentyűt, hogy soha ne gépeljen bele az üzenetbe.
       *[other] Itt a Ctrl billentyűvel együtt használjon billentyűt, hogy soha ne gépeljen bele az üzenetbe.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key }: { $name }, ez nem módosítható.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Verzió: { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Verzió: { $version } · { $status }
settings-about-restart = Újraindítás a frissítéshez
settings-about-update-now = Frissítés most
settings-about-updating = Frissítés…
settings-about-check = Frissítések keresése
settings-about-checking = Ellenőrzés…
settings-about-website = Weboldal megnyitása
# Opens the newsletter question again.
settings-about-news = Feliratkozás a Nimbra híreire
settings-about-privacy = Adatvédelem
settings-about-terms = Feltételek

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = A személy névjegykártyáján lévő fotó a névjegyei között. Ezen a { -device } olvassa be, és soha nem küldi el sehová.
settings-source-business = Céges logók
settings-source-business-detail = Egy cég saját logója, csak az igazoltan tőle érkező leveleken.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = A kép, amelyet az emberek a Gravataron beállítanak. A Gravatar megkapja a címük hash-ét, amely visszakereshető, és az Ön IP-címét.
settings-source-website = Weboldal-ikonok
settings-source-website-detail = A feladó cégének weboldalikonja. Az a weboldal látja az Ön IP-címét.
settings-source-google = Google-ikonok
settings-source-google-detail = Ugyanaz az ikon, ahogy a Google tárolja, az alkalmazásokat elutasító weboldalakhoz. A Google látja a feladó domainjét és az Ön IP-címét.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Kép
settings-signature-image-alt = Kép: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Fiók szerkesztése
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Név
settings-account-nickname-detail = A címe helyett ez látszik az oldalsávon. Soha nem kerül elküldésre.
settings-account-color = Szín
settings-account-color-detail = Ezzel a színnel jelöli a kijelölést az oldalsávon, amíg ez a fiók látható.
settings-account-avatar-color = Avatar színe
settings-account-avatar-color-detail = A monogramod mögött mindenhol, ahol nincs fénykép, a saját leveleiden is.
settings-mailbox-behaviors = Postafiók viselkedése
settings-mailbox-behavior = Postafiók viselkedése
settings-mailbox-archive = Archívum
settings-mailbox-trash = Kuka
settings-mailbox-spam = Spam
settings-mailbox-sent = Elküldött
settings-mailbox-drafts = Piszkozatok
settings-mailbox-server = Szerver alapértelmezése
settings-mailbox-default = { $name } (alapértelmezett)
settings-mailbox-all-mail = Összes levél
settings-mailbox-gmail-detail = Az archiválás címkét is hozzáadhat. A Gmail megtartja a saját Kukáját, Spamjét, Elküldöttjeit és Piszkozatait.
settings-mailbox-missing = A kiválasztott mappa már nincs a szerveren, ezért az alapértelmezett használatos.
settings-mailbox-emptied = Az ürítés véglegesen töröl mindent ebben a mappában.
settings-mailbox-trash-title = Kukaként használja ezt: „{ $folder }”?
settings-mailbox-spam-title = Spamként használja ezt: „{ $folder }”?
settings-mailbox-use-trash = Használat Kukaként
settings-mailbox-use-spam = Használat Spamként
# The group title above signing in again.
settings-account-sign-in = Bejelentkezés
settings-account-change-servers = Szerverek módosítása
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Bejövő { $incoming }, kimenő { $outgoing }. Módosítsa őket vagy a jelszót: a Nimbra mentés előtt ellenőrzi őket.
settings-account-token-detail = Fastmail API-tokennel jelentkezik be. Hozzon létre újat, ha a régi már nem működik.
settings-account-password-detail = A jelszavával vagy API-kulccsal jelentkezik be.
settings-account-sign-in-microsoft = Microsofttal jelentkezik be, a böngészőben.
settings-account-sign-in-google = Google-lel jelentkezik be, a böngészőben.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Megosztott postafiókok
settings-account-shared-detail = Postafiókok, amelyekhez teljes hozzáférése van a Microsoft 365-ben, például support@. Az oldalsávon a Megosztott részben jelennek meg.
settings-account-shared-add = Hozzáadás
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Ellenőrzés…
settings-account-shared-remove = Megosztott postafiók eltávolítása
# The group title above the account's mail on this device.
settings-account-storage = Tárhely
settings-account-storage-here = Ezen a { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, { $date } óta tárolva
settings-account-storage-nothing = Még nincs tárolva semmi
settings-account-clear = A fiók leveleinek törlése
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Körülbelül { $size } helyet szabadít fel. A levelei a szerveren maradnak, és szükség szerint újra letöltődnek. A fiók bejelentkezve marad.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Betöltés…
settings-assistants-on = Az asszisztensek használhatják a Nimbrát
settings-assistants-on-detail = A Claude, a Cursor és más, MCP-t ismerő alkalmazások elérhetik az alább engedélyezett fiókokat. Semmi sincs megosztva, amíg ki nem választja egy fiók szintjét.
settings-assistants-accounts = Fiókok
settings-assistants-live = Most használják a Nimbrát
settings-assistants-off = Ki
settings-assistants-read = Olvasás
settings-assistants-triage = Rendszerezés
settings-assistants-drafts = Piszkozatok
settings-assistants-send = Küldés
settings-assistants-off-detail = Az asszisztensek nem látják ezt a fiókot.
settings-assistants-read-detail = Az asszisztensek kereshetnek a fiók leveleiben és mellékleteiben, és elolvashatják őket.
settings-assistants-triage-detail = Emellett archiválhatják, a kukába helyezhetik, csillagozhatják, címkézhetik, és olvasottnak vagy olvasatlannak jelölhetik a leveleket.
settings-assistants-drafts-detail = Emellett piszkozatokat írhatnak. Ezek csak a Piszkozatok közé kerülnek.
settings-assistants-send-detail = Emellett kérhetik egy piszkozat elküldését. A Nimbra minden üzenetet megmutat Önnek, és csak az Ön igenjére küldi el.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Fájlok ezen a { -device }
settings-assistants-files-label = Csatolás piszkozatokhoz
settings-assistants-files-none = Semmi
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Mappa kiválasztása…
settings-assistants-files-any = Bármely fájl
settings-assistants-files-none-detail = Az asszisztensek csak a leveleidből származó fájlokat és az általuk írt szöveges fájlokat csatolhatják.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = A(z) { $folder } mappa és a benne lévő mappák fájljai.
settings-assistants-files-any-detail = Bármely fájl, amelyet megnyithatsz, kivéve a rejtett fájlokat és azt, amit a rendszer és az alkalmazások maguknak tartanak.
settings-assistants-files-any-warning = Egy asszisztens bármelyik fájlodat csatolhatja egy piszkozathoz, akkor is, ha egy e-mail erre utasítja. Küldés előtt nézz meg minden fájlt.
# The button of the system's folder picker.
settings-assistants-files-choose = Engedélyezés
settings-assistants-connect-title = Asszisztens csatlakoztatása
settings-assistants-claude-code = Futtassa ezt egyszer egy terminálban, hogy hozzáadja a Nimbrát a Claude Code-hoz.
settings-assistants-copy = Másolás
settings-assistants-copied = Kimásolva. Illessze be oda, ahol az asszisztens kéri.
settings-assistants-connect = Csatlakoztatás
settings-assistants-disconnect = Leválasztás
settings-assistants-connected = { $name } csatlakoztatva van a Nimbrához.
settings-assistants-not-connected = Hozzáadja a Nimbrát ennek a beállításaihoz: { $name }.
settings-assistants-not-installed = { $name } még nincs beállítva ezen a számítógépen.
settings-assistants-restart-app = Csatlakoztatva. Indítsa újra az alkalmazást, hogy megjelenjen benne a Nimbra.
settings-assistants-removed = Leválasztva.
settings-assistants-status-connected = Csatlakoztatva
settings-assistants-status-ready = Nincs csatlakoztatva
settings-assistants-status-missing = Nincs telepítve
settings-assistants-other = Másik alkalmazás
settings-assistants-other-detail = Bármely alkalmazásnak, amely helyi MCP-szervert futtat, adja meg ezt a parancsot.
settings-assistants-clients = Asszisztensek, amelyeknek már válaszolt
settings-assistants-allowed = Engedélyezve
settings-assistants-refused = Nincs engedélyezve
settings-assistants-forget = Elfelejtés
settings-assistants-activity = Legutóbbi tevékenység
settings-assistants-activity-all = Minden tevékenység
settings-assistants-clear = Tevékenység törlése
settings-assistants-clear-detail = Törli a nyilvántartást arról, mit tettek az asszisztensek. Semmit sem von vissza abból, amit tettek.
settings-assistants-clear-button = Törlés
settings-assistants-clear-armed = Kattintson újra a törléshez
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } megnézte a fiókjait
settings-assistants-did-mailboxes = { $name } listázta a postafiókokat
settings-assistants-did-list = { $name } listázta a beszélgetéseket
settings-assistants-did-search = { $name } keresett a leveleiben
settings-assistants-did-read = { $name } elolvasott egy beszélgetést
settings-assistants-did-open = { $name } megnézte, mi van megnyitva
settings-assistants-did-attachments = { $name } megnézte a mellékleteket
settings-assistants-did-change = { $name } rendszerezte a beszélgetéseket
settings-assistants-did-draft = { $name } írt egy piszkozatot
settings-assistants-did-edit-draft = { $name } szerkesztett egy piszkozatot
settings-assistants-did-delete-draft = { $name } törölt egy piszkozatot
settings-assistants-did-send = { $name } egy piszkozat elküldését kérte
settings-assistants-no-activity = Még semmi.
settings-assistants-was-refused = Elutasítva
settings-assistants-failed = Sikertelen
settings-assistants-facts = Adatvédelem és biztonság
settings-assistants-fact-provider-title = A levelei az asszisztens szolgáltatójához kerülnek
settings-assistants-fact-provider = Az asszisztens által olvasott leveleket az adott szolgáltató feltételei szerint kezelik. A Nimbra soha nem tanít modellt az Ön leveleivel.
settings-assistants-fact-send-title = Minden üzenetet Ön hagy jóvá
settings-assistants-fact-send = Az Ön igenje nélkül a Nimbra semmit sem küld el, és utána még néhány másodpercig visszavonhatja.
settings-assistants-fact-never-title = Néhány dolog mindig tiltott
settings-assistants-fact-never = Az asszisztensek soha nem törölhetnek véglegesen levelet, nem módosíthatnak szűrőket vagy beállításokat, és nem láthatják a bejelentkezési adatait.
settings-assistants-fact-injection-title = A levelek utasításokat hordozhatnak
settings-assistants-fact-injection = Egy e-mail megpróbálhat utasításokat adni egy asszisztensnek. Minden fióknak csak akkora szintet adjon, amekkorára szüksége van.
settings-sidebar = Oldalsáv
settings-sidebar-inbox-stays = Egy fióknál ez az út a bejövő levelekhez, ezért marad.
settings-sidebar-hidden-row = Sor a rejtett postafiókoknak
settings-sidebar-hidden-row-detail = A szakasz végén „4 rejtett” sort mutat, hogy egy időre megjelenítsd őket. Kikapcsolva itt kapcsolhatod vissza őket.
settings-smime = S/MIME
settings-smime-certificate = Tanúsítvány
settings-smime-certificate-detail = Írja alá a leveleit, és olvassa el az Önnek titkosított leveleket. Importálja a tanúsítványát .p12 vagy .pfx fájlként.
settings-smime-import = Importálás…
settings-smime-import-prompt = Importálás
settings-smime-import-button = Importálás
settings-smime-cancel = Mégsem
settings-smime-password = Jelszó ehhez: { $file }
settings-smime-password-detail = A jelszó, amellyel a fájlt exportálták. A Nimbra a tanúsítványt { $os ->
        [macos] a kulcskarikában
        [windows] a Windows Hitelesítőadat-kezelőben
       *[linux] a bejelentkezési kulcstartóban
    } tárolja, a fájlt és a jelszavát soha.
settings-smime-password-placeholder = Jelszó
settings-smime-issued = Kiállító: { $issuer }, érvényes eddig: { $date }
settings-smime-remove = Eltávolítás
settings-smime-remove-ask = Eltávolítja ennek a címnek a tanúsítványát: { $address }?
settings-smime-remove-detail = Az ehhez titkosított levelek nem nyílnak meg ezen a { -device }, amíg újra nem importálja.
settings-smime-sign = Új üzenetek aláírása
settings-smime-sign-detail = A címzettek láthatják, hogy az üzenet Öntől származik, és nem változott.
settings-smime-encrypt = Új üzenetek titkosítása
settings-smime-encrypt-detail = Csak a tanúsítvánnyal rendelkező címzettek olvashatják el őket. A Nimbra akkor kapja meg egy címzett tanúsítványát, amikor az aláírt levelet küld Önnek.
settings-smime-unreadable = A fájlt nem sikerült beolvasni.
settings-smime-wrong-password = Ez a jelszó nem nyitja meg a fájlt.
settings-smime-no-key = A fájlban van tanúsítvány, de nincs privát kulcs. Exportálja újra a kulccsal együtt.
settings-smime-not-for-mail = Ez a tanúsítvány nem levelek aláírására vagy titkosítására szolgál.
settings-smime-not-for-address = Ez a tanúsítvány nem ennek a fióknak a címéhez tartozik.
settings-smime-expired = Ez a tanúsítvány lejárt.
settings-smime-keychain = A tanúsítványt nem sikerült menteni { $os ->
        [macos] a kulcskarikában
        [windows] a Windows Hitelesítőadat-kezelőben
       *[linux] a bejelentkezési kulcstartóban
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Kulcs
settings-openpgp-key-detail = Írja alá a leveleit, és olvassa el az Önnek titkosított leveleket. Hozzon létre egy kulcsot, vagy importálja a sajátját .asc, .gpg vagy .key fájlként.
settings-openpgp-create = Kulcs létrehozása
settings-openpgp-creating = Létrehozás…
settings-openpgp-import = Importálás…
settings-openpgp-import-prompt = Importálás
settings-openpgp-import-button = Importálás
settings-openpgp-cancel = Mégsem
settings-openpgp-passphrase = Jelmondat ehhez: { $file }
settings-openpgp-passphrase-detail = Ezt a kulcsot jelmondat védi. A Nimbra egyszer kéri el, és a kulcsot { $os ->
        [macos] a kulcskarikában
        [windows] a Windows Hitelesítőadat-kezelőben
       *[linux] a bejelentkezési kulcstartóban
    } tárolja, a fájlt és a jelmondatát soha.
settings-openpgp-passphrase-placeholder = Jelmondat
settings-openpgp-fingerprint = Ujjlenyomat: { $fingerprint }
settings-openpgp-details = { $algorithm }, létrehozva: { $created }
settings-openpgp-details-expires = { $algorithm }, létrehozva: { $created }, lejár: { $expires }
settings-openpgp-public = Nyilvános kulcs
settings-openpgp-public-detail = Ossza meg, hogy mások titkosított levelet küldhessenek Önnek, és ellenőrizhessék az aláírását.
settings-openpgp-export = Exportálás…
settings-openpgp-backup = Titkos kulcs biztonsági mentése
settings-openpgp-backup-detail = Aki hozzáfér ehhez a fájlhoz, elolvashatja az Önnek titkosított leveleket, és aláírhat az Ön nevében. Tartsa biztonságos helyen.
settings-openpgp-backup-button = Biztonsági mentés…
settings-openpgp-backup-passphrase = Jelmondat a biztonsági mentéshez
settings-openpgp-backup-passphrase-detail = Védi a fájlt. Szüksége lesz rá, amikor újra importálja a kulcsot. Hagyja üresen, ha jelmondat nélkül szeretné menteni a kulcsot.
settings-openpgp-backup-file = titkos
settings-openpgp-save = Mentés…
settings-openpgp-saved = Mentve: { $name }.
settings-openpgp-not-saved = A fájlt nem sikerült menteni: { $error }
settings-openpgp-remove = Eltávolítás
settings-openpgp-remove-ask = Eltávolítja ennek a címnek az OpenPGP-kulcsát: { $address }?
settings-openpgp-remove-detail = Az ehhez titkosított levelek nem nyílnak meg ezen a { -device }, amíg újra nem importálja. Ha ez az egyetlen példánya, előbb készítsen róla biztonsági mentést.
settings-openpgp-scheme = Új üzenetekhez
settings-openpgp-scheme-detail = Ennek a fióknak S/MIME-tanúsítványa és OpenPGP-kulcsa is van. Válassza ki, melyikkel legyenek aláírva és titkosítva az új üzenetek.
settings-openpgp-sign = Új üzenetek aláírása OpenPGP-vel
settings-openpgp-sign-detail = A címzettek láthatják, hogy az üzenet Öntől származik, és nem változott.
settings-openpgp-encrypt = Új üzenetek titkosítása OpenPGP-vel
settings-openpgp-encrypt-detail = Csak azok a címzettek olvashatják el őket, akiknek az OpenPGP-kulcsa megvan a Nimbrában.
settings-openpgp-unreadable = Ez a fájl nem OpenPGP-kulcs.
settings-openpgp-wrong-passphrase = Ez a jelmondat nem oldja fel a kulcsot.
settings-openpgp-no-secret = Ez egy nyilvános kulcs. Importálja a titkos kulcsot az aláíráshoz és a titkosított levelek olvasásához.
settings-openpgp-not-for-address = Ez a kulcs nem ennek a fióknak a címéhez tartozik.
settings-openpgp-unusable = Ez a kulcs lejárt, visszavonták, vagy nem használható.
settings-openpgp-keychain = A kulcsot nem sikerült menteni { $os ->
        [macos] a kulcskarikában
        [windows] a Windows Hitelesítőadat-kezelőben
       *[linux] a bejelentkezési kulcstartóban
    }.
settings-openpgp-not-created = A kulcsot nem sikerült létrehozni: { $error }
settings-openpgp-people = Mások OpenPGP-kulcsai
settings-openpgp-people-detail = A kulcsok, amelyekkel a Nimbra titkosítja a másoknak küldött leveleket, és ellenőrzi az aláírásaikat.
settings-openpgp-people-import-title = Nyilvános kulcs importálása
settings-openpgp-people-empty = Még nincsenek kulcsok
settings-openpgp-people-empty-detail = A Nimbra akkor ad hozzá egyet, amikor Ön importálja, írás közben megtalálja, vagy egy üzenetből hozzáadja.
settings-openpgp-people-added =
    { $count ->
        [one] { $count } kulcs hozzáadva.
       *[other] { $count } kulcs hozzáadva.
    }
settings-openpgp-origin-imported = Importálva
settings-openpgp-origin-autocrypt = A leveleikből
settings-openpgp-origin-wkd = A domainjükről
settings-openpgp-origin-keyserver = A keys.openpgp.org oldalról
settings-openpgp-origin-attached = Üzenethez csatolva
settings-openpgp-origin-manual = Ön adta hozzá
settings-openpgp-trust-unverified = Nincs ellenőrizve
settings-openpgp-trust-verified = Ellenőrizve
settings-openpgp-trust-changed = Megváltozott
settings-openpgp-verify = Ellenőrzés…
settings-openpgp-verify-ask = Vesse össze ezt az ujjlenyomatot vele: { $address }
settings-openpgp-verify-detail = Kérje meg, hogy olvassa fel Önnek a sajátját, személyesen vagy hívásban. Csak akkor jelölje ellenőrzöttnek, ha minden csoport egyezik.
settings-openpgp-mark-verified = Megjelölés ellenőrzöttként
settings-openpgp-remove-key-ask = Eltávolítja ennek a címnek a kulcsát: { $address }?
settings-openpgp-remove-key-detail = Nem lehet titkosítani a leveleket ide: { $address }, amíg a Nimbrának nem lesz újra kulcsa ehhez a címhez.
settings-attachment-reminder = Csatolmány-emlékeztető
settings-attachment-reminder-detail = Küldés előtt rákérdez, ha az üzenet csatolmányt említ, de nincs benne.
settings-compose-in-window = Új üzenetek és válaszok megnyitása új ablakban
