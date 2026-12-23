# Settings › General

settings-language = Jazyk
settings-language-detail = Nabídky, nastavení a oznámení. Systém použije jazyk nastavený { $os ->
        [macos] na tvém Macu
        [windows] na tvém PC
       *[linux] na tvém počítači
    }.
settings-language-system = Systém

# The sections, in the sidebar and as each page's title.
settings-tab-general = Obecné
settings-tab-accounts = Účty
settings-tab-appearance = Vzhled
settings-tab-reading = Čtení
settings-tab-composing = Psaní
settings-tab-notifications = Oznámení
settings-tab-privacy = Soukromí a zabezpečení
settings-tab-assistants = Asistenti MCP
settings-tab-shortcuts = Zkratky
settings-tab-about = O aplikaci
settings-tab-diagnostics = Diagnostika
settings-sections-a11y = Sekce nastavení

settings-cancel = Zrušit

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Bez názvu
settings-address-name-placeholder = Jan Novák
settings-always-bcc-placeholder = archiv@example.com
settings-alias-name-placeholder = Jméno
settings-search = Hledat v nastavení
settings-shortcuts-search = Hledat zkratky

# Settings search results.
settings-search-empty = Žádná nastavení nenalezena

# Settings › Diagnostics

settings-diagnostics-detail = Zpráva o tom, jak se Nimbře daří, která pomůže s problémem, jako je účet, který se nedokončí načítat. Vytvoří se na tomto počítači a nikam neodejde, dokud ji neodešleš nebo nezkopíruješ. Adresy, hesla a přihlášení jsou skryté a není v ní žádná tvá pošta.
settings-diagnostics-making = Vytváření zprávy…
settings-diagnostics-email = Poslat e-mailem podpoře
# { $address } is support's email address.
settings-diagnostics-emailed = V hlavním okně je otevřená zpráva pro { $address } s přiloženou diagnostikou. Doplň, co se stalo, a odešli ji.
settings-diagnostics-copy = Kopírovat
settings-diagnostics-copied = Zkopírováno. Vlož to do zprávy pro { $address } nebo do hlášení na GitHubu.
settings-diagnostics-log = Zobrazit soubor protokolu
settings-diagnostics-refresh = Obnovit
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Zpráva o tom, jak se Nimbře daří, která pomůže s problémem, jako je účet, který se nedokončí načítat. Vytvoří se na tomto počítači a nikam neodejde, dokud ji neodešleš nebo nezkopíruješ.
settings-diagnostics-private = Adresy, hesla a přihlášení jsou skryté a není v ní žádná tvá pošta.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Zpráva vytvořena
settings-diagnostics-mailbox = Zobrazená schránka
settings-diagnostics-state-sample = Ukázková pošta
settings-diagnostics-state-signed-out = Odhlášeno
settings-diagnostics-state-signing-in = Přihlašování
settings-diagnostics-state-loading = Načítání
settings-diagnostics-state-loaded = Načteno
settings-diagnostics-state-failed = Selhalo
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Čeká na server, { $count } pokus
        [few] Čeká na server, { $count } pokusy
        [many] Čeká na server, { $count } pokusu
       *[other] Čeká na server, { $count } pokusů
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Zatím žádné účty
settings-diagnostics-shown = Zobrazený
settings-diagnostics-all-kept = Vše uloženo
settings-diagnostics-downloading = Stahování
settings-diagnostics-paused = Pozastaveno
settings-diagnostics-stopped = Zastaveno
settings-diagnostics-not-started = Nezahájeno
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } konverzace
        [few] { $count } konverzace
        [many] { $count } konverzace
       *[other] { $count } konverzací
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = až do: { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Poslední chyba: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Čeká na odeslání
settings-diagnostics-changes =
    { $n ->
        [one] { $count } změna
        [few] { $count } změny
        [many] { $count } změny
       *[other] { $count } změn
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Zastaveno jednou
        [few] Zastaveno { $count }krát po sobě
        [many] Zastaveno { $count }krát po sobě
       *[other] Zastaveno { $count }krát po sobě
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Poslední pokus: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Protokol
settings-diagnostics-lines =
    { $n ->
        [one] { $count } řádek
        [few] { $count } řádky
        [many] { $count } řádku
       *[other] { $count } řádků
    }
settings-diagnostics-no-log = Na tomto systému není žádný protokol.
settings-diagnostics-log-empty = Protokol je prázdný.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Zalamovat řádky
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Vymazat protokol
settings-diagnostics-clear-title = Vymazat protokol?
settings-diagnostics-clear-detail = Protokol Nimbry na tomto počítači se vyprázdní a nové řádky začnou od teď. Tuto akci nelze vrátit.
settings-diagnostics-clear-confirm = Vymazat
settings-diagnostics-clear-failed = Protokol se nepodařilo vymazat.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Blokovaní odesílatelé
settings-blocked-what = Jejich pošta jde rovnou pod štítek Blokované, označená jako přečtená, a nikdy neupozorní.
settings-blocked-how = Chceš-li někoho zablokovat, otevři jeho zprávu a v nabídce ⋯ u této zprávy vyber Blokovat.
settings-blocked-none = Nikdo není blokovaný
settings-blocked-unblock = Odblokovat
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Žádní

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS nenastavil Nimbru jako výchozí poštovní aplikaci. Zkus to za chvíli znovu.
        [windows] Windows nenastavil Nimbru jako výchozí poštovní aplikaci. Zkus to za chvíli znovu.
       *[linux] Tvůj systém nenastavil Nimbru jako výchozí poštovní aplikaci. Zkus to za chvíli znovu.
    }

# The dialog before removing an account.
settings-sign-out = Odhlásit se
# { $email } is the account's address.
settings-sign-out-title = Odhlásit se z účtu { $email }?
settings-sign-out-detail = Nimbra se z něj odhlásí a smaže jeho poštu z { $os ->
        [macos] tohoto Macu
        [windows] tohoto PC
       *[linux] tohoto počítače
    }. Jeho pošta na serveru a tvé ostatní účty zůstanou, jak jsou.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Vypnout účet
settings-account-turn-on = Zapnout účet
# The switch's tip when the account is the only one on.
settings-account-last-on = Aspoň jeden účet zůstane zapnutý

# Settings › General

settings-login = Otevírat Nimbru při přihlášení
settings-check-every = Kontrolovat novou poštu
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Ukládat přílohy do
settings-save-downloads = Stažené soubory
# The choice that picks a folder (before one is picked).
settings-save-other = Jiné…
settings-save-ask = Pokaždé se zeptat
# The button of the system's folder picker.
settings-save-choose = Vybrat
# { $folder } is the folder's name.
settings-save-ask-detail = Zeptá se u každého souboru, počínaje složkou { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Zobrazovat Nimbru v řádku nabídek
       *[other] Nechávat Nimbru v oznamovací oblasti
    }
settings-tray-detail =
    { $os ->
        [macos] Z ikony v řádku nabídek otevřeš Nimbru, zkontroluješ poštu nebo ji ukončíš.
       *[other] Po zavření okna Nimbra dál běží v oznamovací oblasti, kontroluje poštu a upozorní tě. Ukončit ji můžeš z nabídky její ikony.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Tvoje prostředí nemá oznamovací oblast, kde by Nimbra mohla zůstat, takže zavřením okna se Nimbra ukončí.
settings-auto-update = Aktualizovat automaticky
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Každých pár hodin hledá novou verzi na nimbra.me, stáhne ji na pozadí a požádá tě o restart. Kontrola neposílá nic kromě samotného dotazu.
        [windows] Každých pár hodin hledá novou verzi ve vydáních Nimbry na GitHubu, stáhne ji na pozadí a požádá tě o restart. Kontrola neposílá nic kromě samotného dotazu.
       *[linux] Každých pár hodin hledá novou verzi na nimbra.me a nabídne ji. Tvůj systém ji nainstaluje ze zdroje balíčků Nimbry a pak restartuješ. Kontrola neposílá nic kromě samotného dotazu.
    }
settings-mail-app = Výchozí poštovní aplikace
settings-mail-app-make-default = Nastavit jako výchozí
settings-mail-app-windows = Otevře Nastavení Windows, kde vybereš Nimbru pro e-mail.

# Settings › Accounts

settings-account-add = Přidat účet
settings-no-account = Zatím žádný účet
settings-drag-to-reorder = Přetažením změníš pořadí
# Tooltips of an account's photo.
settings-account-choose-picture = Vybrat obrázek
settings-account-remove-picture = Odstranit obrázek
settings-account-sign-in-again = Přihlásit se znovu
settings-account-sign-in-again-tip = Přihlásit se novým heslem nebo klíčem API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nový token
settings-account-new-token-tip = Přihlásit se novým tokenem API
settings-account-photo-sign-in-tip = Pro zobrazení tvé fotky z Microsoftu
settings-account-photo-microsoft = Zobrazit tvou fotku z Microsoftu
settings-account-photo-microsoft-detail = Klikni výše na Přihlásit se znovu, aby ji Microsoft sdílel. Do té doby si můžeš vybrat vlastní obrázek.
settings-account-photo-google = Zobrazit tvou fotku z Googlu
settings-account-photo-google-detail = Jednou povol v prohlížeči základní profil, se stejným účtem.
settings-account-photo-allow = Povolit
settings-account-photo-letter = Písmeno místo tvé fotky?
settings-account-photo-letter-detail = Google dává tento obrázek každé aplikaci. Tvá vlastní fotka vyžaduje zapnuté People API v projektu Google Cloud Nimbry.
settings-account-photo-check-again = Zkontrolovat znovu
settings-account-photo-none = Google pro tento účet nemá žádnou fotku
settings-account-photo-none-detail = Pokud fotku máš nastavenou, možná ji správce tvého Workspace aplikacím skrývá.

# Settings › Appearance

settings-theme = Motiv
settings-theme-system = Systém
settings-theme-light = Světlý
settings-theme-dark = Tmavý
settings-colors = Barvy
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Vlastní
settings-custom-start = Začít od
settings-custom-start-detail = Zkopíruje světlé a tmavé barvy sady, abyste je mohli upravit
settings-custom-start-pick = Vybrat…
settings-custom-editing = Úpravy
settings-custom-editing-detail = Světlý a tmavý motiv mají každý své barvy
settings-custom-background = Pozadí
settings-custom-text = Text
settings-custom-sidebar = Postranní panel
settings-custom-sidebar-text = Text postranního panelu
settings-custom-icons = Ikony postranního panelu
settings-custom-icons-detail = Složky a štítky každý ve své barvě, nebo všechny v barvě textu postranního panelu
settings-custom-icons-color = Barevné
settings-custom-icons-plain = Jedna barva
settings-custom-accent = Akcent
settings-custom-gradient-end = Konec přechodu
settings-custom-alert = Mazání a upozornění
settings-custom-star = Hvězdičky a připomínky
settings-custom-done = Hotovo
settings-custom-hex-detail = Barva v hex, nebo jedna z těchto
settings-custom-low-contrast = Některý text může být na svém pozadí špatně čitelný
settings-custom-send = Odeslat
settings-interface-size = Velikost rozhraní
settings-interface-size-detail = Vše v oknech Nimbry ({ -alt }{ -mod }+ a { -alt }{ -mod }−)
settings-follow-text-size = Řídit se velikostí textu systému
settings-follow-text-size-detail = Velikost rozhraní roste s velikostí textu nastavenou v systémových předvolbách zpřístupnění
settings-text-size = Velikost textu pošty
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Text tvých e-mailů: { $size } ({ -mod }+ a { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Zvýšený kreslí text a okraje výrazněji. Systém se řídí systémovými předvolbami zpřístupnění.
settings-contrast-system = Systém
settings-contrast-increased = Zvýšený
settings-scrollbars = Zobrazit posuvníky
settings-scrollbars-detail = Pruh vedle každého seznamu a e-mailu, který se posouvá: ukáže, kde jsi, a tažením se posuneš.
settings-app-icon = Ikona aplikace
settings-inbox-type = Typ doručené pošty
settings-inbox-default = Výchozí
settings-inbox-starred-first = Nejdřív s hvězdičkou
settings-reading-pane = Panel čtení
settings-pane-right = Vpravo od seznamu
settings-pane-no-split = Bez rozdělení
settings-density = Hustota
settings-density-default = Výchozí
settings-density-comfortable = Volná
settings-density-compact = Kompaktní
settings-separation = Mezi zprávami
settings-separation-none = Nic
settings-separation-lines = Linky
settings-separation-stripes = Pruhy
settings-subject-own-line = Předmět na samostatném řádku
settings-subject-own-line-detail = V seznamu zpráv se začátek e-mailu zobrazí pod předmětem.
settings-two-line-preview = Náhled na dvou řádcích
settings-two-line-preview-detail = Pod předmětem zabírá začátek e-mailu dva řádky, ve výšce jednoho.
settings-unread-stand-out = Zvýraznit nepřečtené e-maily
settings-unread-stand-out-detail = Nepřečtené e-maily tučně, přečtené tlumeněji.
settings-account-colors = Barvy účtů
settings-account-colors-detail = V seznamu více účtů, například Všechny doručené, ukazuje úzký pruh vlevo od každého e-mailu barvu jeho účtu.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Slunce a měsíc
settings-inbox-zero-classic = Klasický
settings-row-buttons = Tlačítka u konverzace, nejvýše čtyři
settings-row-button-done = Označit jako hotové
settings-row-button-snooze = Odložit
settings-row-button-remind = Připomenout, pokud nikdo neodpoví
settings-row-button-read = Označit jako přečtené nebo nepřečtené
settings-row-button-star = Označit hvězdičkou
settings-row-button-trash = Přesunout do koše
settings-row-button-spam = Nahlásit spam
settings-newest-first = Nejnovější zpráva nahoře
settings-newest-first-detail = Konverzace se otevírají s nejnovější zprávou nahoře.
settings-conversations = Seskupovat zprávy do konverzací
settings-conversations-detail = Odpovědi jsou spolu v jednom řádku. Když je vypnuto, seznam ukazuje každý e-mail zvlášť.
settings-pictures = Profilové obrázky

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Malá
settings-text-size-default = Výchozí
settings-text-size-medium = Střední
settings-text-size-large = Velká
settings-text-size-extra-large = Extra velká
settings-text-size-huge = Obrovská
settings-text-size-largest = Největší
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Velikost textu: { $size }
settings-text-size-back-to-default = Zpět na výchozí

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatická
settings-app-icon-nimbra-light = Nimbra světlá
settings-app-icon-nimbra-dark = Nimbra tmavá
settings-app-icon-daybreak = Úsvit
settings-app-icon-borealis = Polární záře
settings-app-icon-ember = Žhavé uhlíky
settings-app-icon-tide = Příliv
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Papír
settings-app-icon-full-moon = Úplněk
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Modrý měsíc
settings-app-icon-lunar-tide = Měsíční příliv
settings-app-icon-starlight = Svit hvězd
settings-app-icon-detail = Zobrazuje se { -dock }, i když je Nimbra zavřená.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakty
settings-apple-contacts = Kontakty Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Zkusit znovu
settings-contacts-allow = Povolit přístup
settings-contacts-open-settings = Otevřít Nastavení systému
settings-encrypted-dns = Šifrované DNS
settings-encrypted-dns-detail = Dotazy na obrázky jdou na 1.1.1.1 přes HTTPS.

# Settings › Reading

settings-mark-read = Označit jako přečtené
settings-mark-read-opened = Po otevření
settings-mark-read-after =
    { $n ->
        [one] Po { $n } sekundě
        [few] Po { $n } sekundách
        [many] Po { $n } sekundy
       *[other] Po { $n } sekundách
    }
settings-mark-read-manually = Ručně
settings-space-next-unread = Mezerník otevře další nepřečtené
settings-space-next-unread-detail = Na konci zprávy mezerník přejde na další nepřečtenou konverzaci.
settings-original = Zobrazit původní formátování
settings-original-detail = Klávesou ⇧V přepneš jednu zprávu.
settings-images = Načítat vzdálené obrázky
settings-images-detail = Obrázky mohou odesílatelům prozradit, že byla jejich pošta otevřena.
settings-images-from = Vždy načítat obrázky od
settings-images-from-what = Jejich vzdálené obrázky se načtou i při vypnutých obrázcích, pokud zpráva prokáže, že je od nich.
settings-images-from-how = Odesílatele nebo doménu přidáte volbou „Vždy od“ pod „Načíst obrázky“ v některé z jejich zpráv.
settings-images-from-none = Zatím nikdo
settings-images-from-remove = Odebrat
settings-reader-images = Zobrazit obrázky v zobrazení čtečky
settings-reader-images-detail = Vypni pro nerušené čtení. E-mail s obrázky je i tak může zobrazit.
settings-dark-emails = Ztmavit e-maily v tmavém motivu
settings-dark-emails-detail = Obrázky si zachovají barvy.

# Settings › Composing

settings-undo-send = Vrátit odeslání
settings-undo-send-off = Vypnuto
settings-quote = Vkládat původní zprávu do odpovědí
settings-done-after-answer = Po odpovědi nebo přeposlání označit jako hotové
settings-done-after-answer-detail = Po odeslání konverzace opustí doručenou poštu, stejně jako s Hotovo.
settings-send-from = Odesílat nové zprávy z
settings-send-from-detail = Použije se ve Všech doručených a pro odkazy z jiných aplikací. U jednotlivého účtu se použije jeho vlastní adresa.

# Settings › Composing › Addresses

settings-addresses = Adresy
settings-addresses-no-account = Přidej účet a odesílej z jeho dalších adres.
settings-addresses-account = Účet
settings-addresses-account-gmail = Adresy, ze kterých tento účet může odesílat, jak je uvádí Gmail.
settings-addresses-account-jmap = Adresy, ze kterých tento účet může odesílat, jak je uvádí jeho server, a všechny, které přidáš.
settings-addresses-account-other = Další adresy, ze kterých tento účet odesílá. Odpověď odchází z té, na kterou byla původní zpráva poslána.
settings-addresses-name = Tvé jméno
settings-addresses-name-detail = Pošta z této adresy odchází s ním, například „Jan Novák <jan@novak.cz>“. Nech prázdné, chceš-li posílat jen adresu.
settings-always-bcc = Vždy skrytá kopie
settings-always-bcc-detail = Každá zpráva, kterou tento účet odešle, i odpovědi a přeposlání, jde na tyto adresy jako skrytá kopie. Oddělte je čárkami. Ze zprávy ji odeberete v poli Skrytá kopie.
# { $address } is where replies go.
settings-addresses-reply-to = Odpovědi jdou na { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Z Gmailu
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Přes { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Zdroj: { $server }
settings-addresses-gmail-default = Nové zprávy začínají s ní, stejně jako v Gmailu.
settings-addresses-remove = Odstranit adresu
settings-addresses-unaligned = Gmail ji odesílá ze svých serverů, takže ji někteří příjemci mohou považovat za spam. V Gmailu ji odesílej přes vlastní server SMTP, nebo přidej Gmail do záznamů SPF a DKIM její domény.
settings-addresses-add-gmail = Přidat adresu
settings-addresses-add-gmail-detail = Gmail nejdřív ověří, že je tvoje. Nimbra si ji převezme, až bude připravená.
settings-addresses-open-gmail = Otevřít nastavení Gmailu
settings-addresses-add = Přidat
# Under the card of addresses.
settings-addresses-caption-gmail = Tyto adresy pocházejí z nastavení Odesílat poštu jako v Gmailu a zůstávají s ním v souladu. Gmail z adresy odesílá, až když je tam potvrzená.
settings-addresses-caption-jmap = Nejdřív přidej adresu jako identitu v nastavení svého poskytovatele. Nimbra si ji převezme, až bude připravená, a z ručně zadané adresy odesílá, jen pokud ji nějaká identita pokrývá.
settings-addresses-caption-other = Nejdřív adresu nastav u svého poskytovatele pošty. Nimbra z ní odesílá přes server tohoto účtu a server, který ji nezná, může zprávu odmítnout nebo ji odeslat z tvé vlastní adresy.
# Why an address typed in could not be added.
settings-addresses-not-an-address = To není e-mailová adresa.
settings-addresses-own-address = To je vlastní adresa účtu.
settings-addresses-already-there = Tato adresa už tu je.

# Settings › Composing › Signatures

settings-signatures = Podpisy
settings-signatures-by-address = Podpisy podle adresy
settings-signature-gmail-own = Gmail má pro tuto adresu podpis. Použij ho jako výchozí pro účet.
settings-signature-use-gmail = Použít z Gmailu
settings-signature-use-gmail-tip = Přidá podpis, který má Gmail pro tuto adresu
settings-signature-account-default = Výchozí pro účet
settings-signature-none = Bez podpisu
settings-signatures-no-account = Přidej účet a dej mu podpisy.
settings-signatures-account = Každý účet má své podpisy a k tomu podpisy sdílené všemi.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = { $n ->
        [one] Účet může mít { $n } podpis.
        [few] Účet může mít { $n } podpisy.
        [many] Účet může mít { $n } podpisu.
       *[other] Účet může mít { $n } podpisů.
    }
settings-signature-new = Nový podpis
settings-signature-sent-with = Odesláno z aplikace Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Výchozí
settings-signature-make-default = Nastavit jako výchozí
settings-signature-none-detail-empty = Zprávy z tohoto účtu nemají podpis. Vytvoř ho tlačítkem Nový podpis.
settings-signature-none-detail = Zprávy z tohoto účtu začínají bez podpisu. Kdykoli si ho vyber v okně psaní.
settings-signature-shared = Použít ve všech účtech
settings-signature-shared-detail = Stejný podpis ve všech tvých účtech. Změna tady se projeví ve všech.
# Over the signature's name field (shown in capitals).
settings-signature-name = Název
settings-signature-delete = Smazat podpis
# The editor's three forms.
settings-signature-text = Text
settings-signature-html = HTML
settings-signature-preview = Náhled
settings-signature-mode-a11y = Formát podpisu
settings-signature-text-hint = Formátování jako ve zprávě: { -mod }B, { -mod }I, { -mod }U a { -mod }K pro odkazy.
settings-signature-html-hint = Skripty, formuláře a nebezpečné odkazy se při uložení odstraní.
settings-signature-preview-hint = Obrázky se ukládají na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    }.
settings-signature-refresh-images = Obnovit obrázky
settings-signature-ai-tip = Vytvořit s pomocí s psaním
settings-signature-ai-placeholder = Popište svůj podpis: jméno, pozice, telefon, odkazy…
settings-signature-ai-change = Požádejte o změnu: menší, odkaz, dva sloupce…
settings-signature-ai-hint = Řekněte, co má obsahovat: jméno, pozici, firmu, telefon, web a barvy. U loga uveďte jeho adresu https://. Každá odpověď podpis nahradí a Zpět vrátí ten předchozí.
settings-signature-ai-go = Vytvořit
settings-signature-ai-stop = Zastavit
settings-signature-ai-writing = Píšu váš podpis…
settings-signature-ai-notice = Tím se odešle, o co žádáte, a váš současný podpis do { $provider } podle jeho podmínek. Zeptáme se jen jednou.
settings-signature-ai-undo = Zpět
settings-signature-ai-undo-tip = Zpět k podpisu před změnou od pomoci s psaním
settings-signature-html-only = Tento podpis obsahuje HTML, které textový editor nedokáže zachovat. Uprav ho v HTML.
settings-signature-edit-html = Upravit v HTML
settings-signature-empty = Tento podpis je prázdný.
settings-signature-placeholder = Napiš svůj podpis…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Obrázek
settings-signature-picture-detail = Logo nebo fotka: PNG, JPEG, GIF nebo WebP. Je přímo v každé zprávě, ne jako příloha. Vloží se na místo kurzoru: přetažením ho přesunete, kliknutím změníte velikost.
settings-signature-picture-add = Přidat obrázek…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Přidávám…
# The Open dialog's button.
settings-signature-picture-prompt = Vybrat
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Soubor se nepodařilo přečíst.
settings-signature-picture-too-large = Ten soubor má víc než 10 MB. Vyberte menší.
settings-signature-picture-not-picture = Nimbra tento soubor nemůže použít. Vyberte obrázek PNG, JPEG, GIF nebo WebP.
settings-signature-picture-too-detailed = Obrázek je na podpis příliš detailní. Nejlépe poslouží jednodušší logo.
settings-signature-picture-not-saved = Obrázek se na tomto zařízení ({ -device }) nepodařilo uložit.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Smazat „{ $name }“?
settings-signature-delete-shared = Je sdílený, takže o něj přijdou všechny účty. Už odeslané zprávy a koncepty si ho ponechají, jak je.
settings-signature-delete-detail = Nové zprávy ho už nemohou použít. Už odeslané zprávy a koncepty si ho ponechají, jak je.
settings-signature-delete-confirm = Smazat

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Klávesy podle
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Jedna změněná oproti předvolbě { $preset }
        [few] { $n } změněné oproti předvolbě { $preset }
        [many] { $n } změněné oproti předvolbě { $preset }
       *[other] { $n } změněných oproti předvolbě { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Obnovit všechny zkratky?
settings-shortcuts-reset-confirm = Obnovit
settings-shortcuts-reset-own =
    { $n ->
        [one] Jediná změněná zkratka se vrátí ke svým původním klávesám.
        [few] { $n } změněné zkratky se vrátí ke svým původním klávesám.
        [many] { $n } změněné zkratky se vrátí ke svým původním klávesám.
       *[other] { $n } změněných zkratek se vrátí ke svým původním klávesám.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Jediná změněná zkratka se vrátí ke klávesám předvolby { $preset }.
        [few] { $n } změněné zkratky se vrátí ke klávesám předvolby { $preset }.
        [many] { $n } změněné zkratky se vrátí ke klávesám předvolby { $preset }.
       *[other] { $n } změněných zkratek se vrátí ke klávesám předvolby { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Použít zkratky předvolby { $preset }?
settings-shortcuts-preset-confirm = Použít { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] I jediná změněná zkratka převezme klávesy předvolby { $preset }.
        [few] I { $n } změněné zkratky převezmou klávesy předvolby { $preset }.
        [many] I { $n } změněné zkratky převezme klávesy předvolby { $preset }.
       *[other] I { $n } změněných zkratek převezme klávesy předvolby { $preset }.
    }

# Settings › Notifications

settings-notify = Upozorňovat na novou poštu
settings-mute-new-mail = Ztlumit oznámení o nové poště
settings-mute-spaces = Ztlumit prostory
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Pro Nimbru vypnuto v: { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Poslat test
settings-notification-testing = Čekám na systém…
settings-notification-failed = Oznámení se nepodařilo odeslat. Zkontrolujte nastavení systému.
settings-guide-ask = Povolit oznámení o nové poště
settings-guide-ask-detail = Váš { -device } se zeptá, jestli vám Nimbra smí posílat oznámení.
settings-guide-allow = Požádat o povolení
settings-guide-prompt = Čekám na povolení
settings-guide-prompt-detail = V žádosti systému { -os } zvolte „Povolit“.
settings-guide-checking = Kontroluji nastavení oznámení…
settings-guide-bundle = Pro nastavení oznámení otevřete Nimbra.app.
settings-guide-unavailable = K nastavení oznámení nelze získat přístup
settings-guide-manual = Otevřete Nastavení systému › Oznámení › Nimbra a pak se sem vraťte.
settings-guide-blocked = Oznámení jsou pro Nimbru na tomto zařízení ({ -device }) vypnutá
settings-guide-still-blocked = Oznámení jsou v Nastavení systému stále vypnutá
settings-guide-still-quiet = Bannery jsou v Nastavení systému stále vypnuté
settings-guide-allow-detail = V Nastavení systému › Oznámení › Nimbra zapněte „Povolit oznámení“. Pro test se sem vraťte.
settings-guide-quiet = Bannery jsou vypnuté
settings-guide-banner-detail = V Nastavení systému › Oznámení › Nimbra vyberte „Bannery“ nebo „Upozornění“. Pro test se sem vraťte.
settings-guide-open = Otevřít Nastavení systému
settings-guide-check = Zkontrolovat znovu
settings-guide-ready = Oznámení jsou povolena
settings-guide-sample = Toto je testovací oznámení od Nimbry.
settings-guide-test-detail = Pošlete testovací banner bez použití vaší pošty.
settings-guide-confirm = Viděli jste testovací banner?
settings-guide-seen = Ano, viděl(a)
settings-guide-not-seen = Ne
settings-guide-done = Oznámení fungují
settings-guide-missing = Zkontrolujte Soustředění a bannery
settings-guide-focus = V Ovládacím centru zkontrolujte, jestli režim soustředění neztlumuje Nimbru. V Nastavení systému › Oznámení › Nimbra vyberte „Bannery“ nebo „Upozornění“. Pak to zkuste znovu.
settings-notify-about = Upozorňovat na
settings-notify-inbox = Doručená pošta
settings-notify-all-folders = Všechny složky
settings-notify-all-folders-detail = I tvé vlastní složky a štítky. Nikdy spam, koš ani odeslané.
settings-sound = Přehrát zvuk
settings-sound-hear = Poslechnout
settings-notification-pictures = Zobrazovat obrázky odesílatelů
settings-notification-buttons = Tlačítka oznámení
settings-badge = Odznak na ikoně aplikace
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Zobrazovat počet nepřečtených v řádku nabídek
settings-menu-bar-count-off = Pro použití zapni Zobrazovat Nimbru v řádku nabídek v části Obecné.
settings-badge-counts = Počty v odznaku
settings-badge-spaces = Prostory v odznaku

# Settings › Privacy & Security

settings-mail-here = Pošta { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }
settings-keep-mail = Uchovávat poštu { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }
settings-keep-mail-every = Pro všechny účty. Účet může mít vlastní volbu na své stránce v části Účty.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } týden
        [few] { $n } týdny
        [many] { $n } týdne
       *[other] { $n } týdnů
    }
settings-keep-months =
    { $n ->
        [one] { $n } měsíc
        [few] { $n } měsíce
        [many] { $n } měsíce
       *[other] { $n } měsíců
    }
settings-keep-years =
    { $n ->
        [one] { $n } rok
        [few] { $n } roky
        [many] { $n } roku
       *[other] { $n } let
    }
settings-keep-everything = Vše
settings-clear = Vymazat poštu uloženou { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }
settings-clear-detail = Tvá pošta zůstane na serveru a podle potřeby se stáhne znovu.
settings-clear-detail-contacts = Tvá pošta zůstane na serveru a podle potřeby se stáhne znovu. Smaže se i to, co si Nimbra uložila z Kontaktů Apple, a Kontakty Apple se vypnou.
settings-clear-button = Vymazat
# Privacy's Clear: every account's mail.
settings-clear-all-button = Vymazat vše
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Klikni znovu pro vymazání
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Využito { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } v 1 účtu
        [few] { $messages } ve { $accounts } účtech
        [many] { $messages } v { $accounts } účtu
       *[other] { $messages } v { $accounts } účtech
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } zpráva
        [few] { $count } zprávy
        [many] { $count } zprávy
       *[other] { $count } zpráv
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Tento účet · { $size }
settings-storage-other-accounts = Ostatní účty · { $size }
settings-storage-other-apps = Ostatní aplikace · { $size }
settings-storage-free = Volné · { $free } z { $total }
settings-usage-counts = Anonymní počty použití
settings-usage-counts-detail = Každé spuštění odešle jeden záznam s verzí aplikace a systému { -os }: žádné ID, žádnou adresu, nic o tvé poště. Díky tomu víme, kolik lidí Nimbru používá.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Šifrováno na disku
settings-fact-encrypted-detail =
    { $os ->
        [macos] Pošta na tomto Macu je zamčená klíčem, který je uložený jen v tvé Klíčence.
        [windows] Pošta na tomto PC je zamčená klíčem, který je uložený jen ve Správci pověření Windows.
       *[linux] Pošta na tomto počítači je zamčená klíčem, který je uložený jen v tvé přihlašovací klíčence.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Přihlášení v Klíčence
        [windows] Přihlášení ve Správci pověření
       *[linux] Přihlášení v klíčence
    }
settings-fact-sign-ins-detail = Hesla a přihlášení se nikdy nezapisují do souboru.
settings-fact-scopes = Jen to, co potřebuje
settings-fact-scopes-detail = Nimbra žádá o čtení, organizaci a odesílání. O trvalé mazání požádá jednou.
settings-fact-safe = Pošta se zobrazuje bezpečně
settings-fact-safe-detail = Skripty se nikdy nespouštějí a odkazy se otevírají v prohlížeči. O vzdálených obrázcích, které mohou odesílatelům prozradit, že byla jejich pošta otevřena, rozhoduješ v Nastavení › Čtení.
settings-shortcuts-how = Klikni na zkratku a změň ji. Esc ruší.
settings-shortcuts-search-clear = Vymazat
settings-shortcuts-no-match = Žádné odpovídající zkratky
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nic se nejmenuje „{ $query }“. Zkus jiné slovo.
settings-shortcuts-reset-all = Obnovit všechny zkratky
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Zadej zkratku
settings-shortcuts-no-key = Bez klávesy
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Obnovit
settings-shortcuts-replace = Nahradit
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } a { $two }
settings-shortcuts-more = { $n ->
        [one] { $one }, { $two } a { $n } další
        [few] { $one }, { $two } a { $n } další
        [many] { $one }, { $two } a { $n } další
       *[other] { $one }, { $two } a { $n } dalších
    }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Její klávesy ({ $key }) teď používá: { $names }. Vzít je zpět?
settings-shortcuts-replace-question = { $key } používá: { $names }. Nahradit?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Použij tu klávesu s ⌘ nebo ⌃, aby se nikdy nepsala do zprávy.
       *[other] Použij tu klávesu s Ctrl, aby se nikdy nepsala do zprávy.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } je { $name } a nelze ji změnit.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Verze { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Verze { $version } · { $status }
settings-about-restart = Restartovat a aktualizovat
settings-about-update-now = Aktualizovat hned
settings-about-updating = Aktualizace…
settings-about-check = Vyhledat aktualizace
settings-about-checking = Ověřování…
settings-about-website = Navštívit web
# Opens the newsletter question again.
settings-about-news = Odebírat novinky Nimbry
settings-about-privacy = Soukromí
settings-about-terms = Podmínky

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Fotka na kartě osoby v tvých kontaktech. Čte se { $os ->
        [macos] na tomto Macu
        [windows] na tomto PC
       *[linux] na tomto počítači
    } a nikam se neposílá.
settings-source-business = Firemní loga
settings-source-business-detail = Vlastní logo firmy, jen u pošty, která od ní prokazatelně pochází.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Obrázek, který si lidé nastavili na Gravataru. Gravatar dostane hash jejich adresy, který s ní lze spárovat, a tvou IP adresu.
settings-source-website = Ikony webů
settings-source-website-detail = Ikona webu firmy odesílatele. Tento web uvidí tvou IP adresu.
settings-source-google = Ikony Google
settings-source-google-detail = Stejná ikona, jakou si ukládá Google, pro weby, které aplikace odmítají. Google uvidí doménu odesílatele a tvou IP adresu.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Obrázek
settings-signature-image-alt = Obrázek: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Upravit účet
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Název
settings-account-nickname-detail = Zobrazuje se v postranním panelu místo adresy. Nikdy se neodesílá.
settings-account-color = Barva
settings-account-color-detail = Obarví výběr v postranním panelu, když je zobrazen tento účet.
settings-account-avatar-color = Barva avataru
settings-account-avatar-color-detail = Za vašimi iniciálami všude, kde chybí fotka, i u vaší pošty.
settings-mailbox-behaviors = Chování schránek
settings-mailbox-behavior = Chování schránky
settings-mailbox-archive = Archiv
settings-mailbox-trash = Koš
settings-mailbox-spam = Spam
settings-mailbox-sent = Odeslané
settings-mailbox-drafts = Koncepty
settings-mailbox-server = Výchozí serveru
settings-mailbox-default = { $name } (výchozí)
settings-mailbox-all-mail = Všechny zprávy
settings-mailbox-gmail-detail = Archivace může přidat i štítek. Gmail si ponechává vlastní Koš, Spam, Odeslané a Koncepty.
settings-mailbox-missing = Vybraná složka už na serveru není, proto se použije výchozí.
settings-mailbox-emptied = Vysypáním se vše v této složce trvale smaže.
settings-mailbox-trash-title = Použít „{ $folder }“ jako Koš?
settings-mailbox-spam-title = Použít „{ $folder }“ jako Spam?
settings-mailbox-use-trash = Použít jako Koš
settings-mailbox-use-spam = Použít jako Spam
# The group title above signing in again.
settings-account-sign-in = Přihlášení
settings-account-change-servers = Změnit servery
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Příchozí { $incoming }, odchozí { $outgoing }. Změň je nebo heslo: Nimbra je před uložením ověří.
settings-account-token-detail = Přihlašuje se tokenem API z Fastmailu. Vytvoř nový, pokud starý přestal fungovat.
settings-account-password-detail = Přihlašuje se svým heslem nebo klíčem API.
settings-account-sign-in-microsoft = Přihlašuje se přes Microsoft v prohlížeči.
settings-account-sign-in-google = Přihlašuje se přes Google v prohlížeči.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Sdílené schránky
settings-account-shared-detail = Schránky, ke kterým máš v Microsoft 365 úplný přístup, třeba support@. Zobrazují se v postranním panelu pod Sdílené.
settings-account-shared-add = Přidat
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Ověřování…
settings-account-shared-remove = Odstranit sdílenou schránku
# The group title above the account's mail on this device.
settings-account-storage = Úložiště
settings-account-storage-here = { $os ->
        [macos] Na tomto Macu
        [windows] Na tomto PC
       *[linux] Na tomto počítači
    }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, nejstarší: { $date }
settings-account-storage-nothing = Zatím nic uloženo
settings-account-clear = Vymazat poštu tohoto účtu
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Uvolní asi { $size }. Pošta zůstane na serveru a podle potřeby se stáhne znovu. Účet zůstane přihlášený.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Načítání…
settings-assistants-on = Povolit asistentům používat Nimbru
settings-assistants-on-detail = Claude, Cursor a další aplikace, které umí MCP, mají přístup k účtům, které níže povolíš. Nic se nesdílí, dokud účtu nezvolíš úroveň.
settings-assistants-accounts = Účty
settings-assistants-live = Právě používají Nimbru
settings-assistants-off = Vypnuto
settings-assistants-read = Čtení
settings-assistants-triage = Třídění
settings-assistants-drafts = Koncepty
settings-assistants-send = Odesílání
settings-assistants-off-detail = Asistenti tento účet nevidí.
settings-assistants-read-detail = Asistenti mohou vyhledávat a číst jeho poštu a přílohy.
settings-assistants-triage-detail = Navíc archivovat, přesouvat do koše, označovat hvězdičkou či štítkem a označovat poštu jako přečtenou či nepřečtenou.
settings-assistants-drafts-detail = Navíc psát koncepty. Ty se jen uloží do Konceptů.
settings-assistants-send-detail = Navíc žádat o odeslání konceptu. Nimbra ti každou zprávu ukáže a odešle ji jen po tvém „ano“.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = { $os ->
        [macos] Soubory na tomto Macu
        [windows] Soubory na tomto PC
       *[linux] Soubory na tomto počítači
    }
settings-assistants-files-label = Přikládat ke konceptům
settings-assistants-files-none = Nic
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Vybrat složku…
settings-assistants-files-any = Jakýkoli soubor
settings-assistants-files-none-detail = Asistenti mohou přikládat jen soubory z tvé pošty a textové soubory, které sami napíší.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Soubory ve složce { $folder } a ve složkách v ní.
settings-assistants-files-any-detail = Jakýkoli soubor, který můžeš otevřít, kromě skrytých souborů a toho, co si systém a aplikace nechávají pro sebe.
settings-assistants-files-any-warning = Asistent může ke konceptu přiložit jakýkoli tvůj soubor, i když mu to e-mail přikáže. Před odesláním si každý soubor prohlédni.
# The button of the system's folder picker.
settings-assistants-files-choose = Povolit
settings-assistants-connect-title = Připojit asistenta
settings-assistants-claude-code = Spusť tohle jednou v terminálu a přidáš Nimbru do Claude Code.
settings-assistants-copy = Kopírovat
settings-assistants-copied = Zkopírováno. Vlož to tam, kde o to asistent žádá.
settings-assistants-connect = Připojit
settings-assistants-disconnect = Odpojit
settings-assistants-connected = Aplikace { $name } je připojená k Nimbře.
settings-assistants-not-connected = Přidá Nimbru do nastavení aplikace { $name }.
settings-assistants-not-installed = Aplikace { $name } zatím na tomto počítači není nastavená.
settings-assistants-restart-app = Připojeno. Restartuj aplikaci, aby se v ní Nimbra objevila.
settings-assistants-removed = Odpojeno.
settings-assistants-status-connected = Připojeno
settings-assistants-status-ready = Nepřipojeno
settings-assistants-status-missing = Nenainstalováno
settings-assistants-other = Jiná aplikace
settings-assistants-other-detail = Každé aplikaci, která spouští místní server MCP, zadej tento příkaz.
settings-assistants-clients = Asistenti s tvou odpovědí
settings-assistants-allowed = Povoleno
settings-assistants-refused = Nepovoleno
settings-assistants-forget = Zapomenout
settings-assistants-activity = Nedávná aktivita
settings-assistants-activity-all = Veškerá aktivita
settings-assistants-clear = Vymazat aktivitu
settings-assistants-clear-detail = Odstraní záznam o tom, co asistenti dělali. Nic z toho, co udělali, nevrátí zpět.
settings-assistants-clear-button = Vymazat
settings-assistants-clear-armed = Klikni znovu pro vymazání
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }: prohlédnuty tvé účty
settings-assistants-did-mailboxes = { $name }: vypsány schránky
settings-assistants-did-list = { $name }: vypsány konverzace
settings-assistants-did-search = { $name }: prohledána tvá pošta
settings-assistants-did-read = { $name }: přečtena konverzace
settings-assistants-did-open = { $name }: zjištěno, co máte otevřené
settings-assistants-did-attachments = { $name }: prohlédnuty přílohy
settings-assistants-did-change = { $name }: uspořádány konverzace
settings-assistants-did-draft = { $name }: napsán koncept
settings-assistants-did-edit-draft = { $name }: upraven koncept
settings-assistants-did-delete-draft = { $name }: smazán koncept
settings-assistants-did-send = { $name }: žádost o odeslání konceptu
settings-assistants-no-activity = Zatím nic.
settings-assistants-was-refused = Odmítnuto
settings-assistants-failed = Selhalo
settings-assistants-facts = Soukromí a bezpečnost
settings-assistants-fact-provider-title = Tvá pošta jde k poskytovateli asistenta
settings-assistants-fact-provider = S poštou, kterou asistent čte, se zachází podle podmínek daného poskytovatele. Nimbra tvou poštu nikdy nepoužívá k trénování.
settings-assistants-fact-send-title = Každou zprávu schvaluješ ty
settings-assistants-fact-send = Bez tvého „ano“ v Nimbře se nic neodešle a ještě pár sekund potom to můžeš vrátit zpět.
settings-assistants-fact-never-title = Něco zůstává mimo dosah
settings-assistants-fact-never = Asistenti nikdy nemohou smazat poštu natrvalo, měnit filtry či nastavení ani vidět tvé přihlašovací údaje.
settings-assistants-fact-injection-title = Pošta může nést pokyny
settings-assistants-fact-injection = E-mail se může pokusit dát asistentovi pokyny. Dej každému účtu jen takovou úroveň, jakou potřebuje.
settings-sidebar = Postranní panel
settings-sidebar-inbox-stays = S jedním účtem je to cesta k doručené poště, proto zůstává.
settings-sidebar-hidden-row = Zobrazit řádek se skrytými schránkami
settings-sidebar-hidden-row-detail = Na konci sekce ukáže „Skryté: 4“, abyste je mohli dočasně zobrazit. Když je to vypnuté, zapnete je znovu zde.
settings-smime = S/MIME
settings-smime-certificate = Certifikát
settings-smime-certificate-detail = Podepisuj svou poštu a čti poštu zašifrovanou pro tebe. Importuj svůj certifikát jako soubor .p12 nebo .pfx.
settings-smime-import = Importovat…
settings-smime-import-prompt = Importovat
settings-smime-import-button = Importovat
settings-smime-cancel = Zrušit
settings-smime-password = Heslo k souboru { $file }
settings-smime-password-detail = Heslo, se kterým byl soubor exportován. Nimbra uchovává certifikát { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }, nikdy soubor ani jeho heslo.
settings-smime-password-placeholder = Heslo
settings-smime-issued = Vydal { $issuer }, platí do { $date }
settings-smime-remove = Odebrat
settings-smime-remove-ask = Odebrat certifikát pro { $address }?
settings-smime-remove-detail = Pošta pro něj zašifrovaná se na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    } neotevře, dokud ho znovu neimportuješ.
settings-smime-sign = Podepisovat nové zprávy
settings-smime-sign-detail = Příjemci uvidí, že zpráva je od tebe a nezměnila se.
settings-smime-encrypt = Šifrovat nové zprávy
settings-smime-encrypt-detail = Číst je mohou jen příjemci s certifikátem. Nimbra má certifikát příjemce, jakmile ti pošle podepsanou poštu.
settings-smime-unreadable = Ten soubor nešel přečíst.
settings-smime-wrong-password = Tímto heslem soubor nejde otevřít.
settings-smime-no-key = Soubor obsahuje certifikát, ale ne soukromý klíč. Exportuj ho znovu i s klíčem.
settings-smime-not-for-mail = Tento certifikát není určen k podepisování ani šifrování pošty.
settings-smime-not-for-address = Tento certifikát patří k jiné adrese, než je adresa tohoto účtu.
settings-smime-expired = Platnost tohoto certifikátu vypršela.
settings-smime-keychain = Certifikát se nepodařilo uložit { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Klíč
settings-openpgp-key-detail = Podepisuj svou poštu a čti poštu zašifrovanou pro tebe. Vytvoř klíč, nebo importuj svůj jako soubor .asc, .gpg nebo .key.
settings-openpgp-create = Vytvořit klíč
settings-openpgp-creating = Vytváření…
settings-openpgp-import = Importovat…
settings-openpgp-import-prompt = Importovat
settings-openpgp-import-button = Importovat
settings-openpgp-cancel = Zrušit
settings-openpgp-passphrase = Heslo k souboru { $file }
settings-openpgp-passphrase-detail = Tento klíč je chráněný heslem. Nimbra se na něj zeptá jednou a uchovává klíč { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }, nikdy soubor ani jeho heslo.
settings-openpgp-passphrase-placeholder = Heslo
settings-openpgp-fingerprint = Otisk { $fingerprint }
settings-openpgp-details = { $algorithm }, vytvořen { $created }
settings-openpgp-details-expires = { $algorithm }, vytvořen { $created }, vyprší { $expires }
settings-openpgp-public = Veřejný klíč
settings-openpgp-public-detail = Sdílej ho, aby ti ostatní mohli posílat šifrovanou poštu a ověřit tvůj podpis.
settings-openpgp-export = Exportovat…
settings-openpgp-backup = Zálohovat tajný klíč
settings-openpgp-backup-detail = Kdokoli s tímto souborem může číst poštu zašifrovanou pro tebe a podepisovat se jako ty. Uchovej ho na bezpečném místě.
settings-openpgp-backup-button = Zálohovat…
settings-openpgp-backup-passphrase = Heslo k záloze
settings-openpgp-backup-passphrase-detail = Chrání soubor. Budeš ho potřebovat k opětovnému importu klíče. Nech ho prázdné a klíč se uloží bez hesla.
settings-openpgp-backup-file = tajný
settings-openpgp-save = Uložit…
settings-openpgp-saved = Uloženo: { $name }.
settings-openpgp-not-saved = Soubor se nepodařilo uložit: { $error }
settings-openpgp-remove = Odebrat
settings-openpgp-remove-ask = Odebrat klíč OpenPGP pro { $address }?
settings-openpgp-remove-detail = Pošta pro něj zašifrovaná se na { $os ->
        [macos] tomto Macu
        [windows] tomto PC
       *[linux] tomto počítači
    } neotevře, dokud ho znovu neimportuješ. Pokud je to jeho jediná kopie, nejdřív ho zálohuj.
settings-openpgp-scheme = Nové zprávy používají
settings-openpgp-scheme-detail = Tento účet má certifikát S/MIME i klíč OpenPGP. Vyber, čím se nové zprávy podepisují a šifrují.
settings-openpgp-sign = Podepisovat nové zprávy přes OpenPGP
settings-openpgp-sign-detail = Příjemci uvidí, že zpráva je od tebe a nezměnila se.
settings-openpgp-encrypt = Šifrovat nové zprávy přes OpenPGP
settings-openpgp-encrypt-detail = Číst je mohou jen příjemci, jejichž klíč OpenPGP Nimbra má.
settings-openpgp-unreadable = Ten soubor není klíč OpenPGP.
settings-openpgp-wrong-passphrase = Tímto heslem klíč nejde odemknout.
settings-openpgp-no-secret = To je veřejný klíč. Importuj tajný klíč, pak půjde podepisovat a číst šifrovanou poštu.
settings-openpgp-not-for-address = Tento klíč patří k jiné adrese, než je adresa tohoto účtu.
settings-openpgp-unusable = Platnost tohoto klíče vypršela, klíč byl odvolán, nebo ho nejde použít.
settings-openpgp-keychain = Klíč se nepodařilo uložit { $os ->
        [macos] v Klíčence
        [windows] ve Správci pověření Windows
       *[linux] v přihlašovací klíčence
    }.
settings-openpgp-not-created = Klíč se nepodařilo vytvořit: { $error }
settings-openpgp-people = Klíče OpenPGP ostatních
settings-openpgp-people-detail = Klíče, kterými Nimbra šifruje poštu pro ostatní a ověřuje jejich podpisy.
settings-openpgp-people-import-title = Importovat veřejný klíč
settings-openpgp-people-empty = Zatím žádné klíče
settings-openpgp-people-empty-detail = Nimbra klíč přidá, když ho importuješ, najdeš při psaní nebo přidáš ze zprávy.
settings-openpgp-people-added =
    { $count ->
        [one] Přidán { $count } klíč.
        [few] Přidány { $count } klíče.
        [many] Přidáno { $count } klíče.
       *[other] Přidáno { $count } klíčů.
    }
settings-openpgp-origin-imported = Importováno
settings-openpgp-origin-autocrypt = Z jejich pošty
settings-openpgp-origin-wkd = Z jejich domény
settings-openpgp-origin-keyserver = Z keys.openpgp.org
settings-openpgp-origin-attached = Přiloženo ke zprávě
settings-openpgp-origin-manual = Přidáno tebou
settings-openpgp-trust-unverified = Neověřeno
settings-openpgp-trust-verified = Ověřeno
settings-openpgp-trust-changed = Změněno
settings-openpgp-verify = Ověřit…
settings-openpgp-verify-ask = Porovnej tento otisk s { $address }
settings-openpgp-verify-detail = Popros majitele, ať ti přečte svůj, osobně nebo při hovoru. Jako ověřený ho označ, jen pokud se shoduje každá skupina.
settings-openpgp-mark-verified = Označit jako ověřený
settings-openpgp-remove-key-ask = Odebrat klíč pro { $address }?
settings-openpgp-remove-key-detail = Poštu pro { $address } nepůjde šifrovat, dokud Nimbra nebude mít pro tuto adresu znovu klíč.
settings-attachment-reminder = Připomínka přílohy
settings-attachment-reminder-detail = Před odesláním se zeptá, když zpráva zmiňuje přílohu, ale žádnou nemá.
settings-compose-in-window = Otevírat nové zprávy a odpovědi v novém okně
