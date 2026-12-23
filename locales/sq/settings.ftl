# Settings › General

settings-language = Gjuha
settings-language-detail = Menytë, preferencat dhe njoftimet. Sistemi përdor gjuhën e caktuar në këtë { -device }.
settings-language-system = Sistemi

# The sections, in the sidebar and as each page's title.
settings-tab-general = Të përgjithshme
settings-tab-accounts = Llogaritë
settings-tab-appearance = Pamja
settings-tab-reading = Leximi
settings-tab-composing = Shkrimi
settings-tab-notifications = Njoftimet
settings-tab-privacy = Privatësia dhe siguria
settings-tab-assistants = Asistentët MCP
settings-tab-shortcuts = Shkurtoret
settings-tab-about = Rreth Nimbra-s
settings-tab-diagnostics = Diagnostikimi
settings-sections-a11y = Seksionet e preferencave

settings-cancel = Anulo

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Pa titull
settings-address-name-placeholder = Arben Hoxha
settings-always-bcc-placeholder = arkiva@example.com
settings-alias-name-placeholder = Emri
settings-search = Kërkoni preferencat
settings-shortcuts-search = Kërkoni shkurtore

# Settings search results.
settings-search-empty = Asnjë preferencë që përputhet

# Settings › Diagnostics

settings-diagnostics-detail = Një raport se si po ecën Nimbra, për të ndihmuar me një problem, si një llogari që nuk përfundon së ngarkuari. Krijohet në këtë kompjuter dhe nuk shkon askund derisa ta dërgoni ose ta kopjoni. Adresat, fjalëkalimet dhe hyrjet fshihen, dhe asnjë nga postat tuaja nuk është në të.
settings-diagnostics-making = Po krijohet raporti…
settings-diagnostics-email = Dërgo te mbështetja
# { $address } is support's email address.
settings-diagnostics-emailed = Një mesazh për { $address } është i hapur në dritaren kryesore, me raportin bashkëngjitur. Shtoni çfarë ndodhi, pastaj dërgojeni.
settings-diagnostics-copy = Kopjo
settings-diagnostics-copied = U kopjua. Ngjiteni në një mesazh për { $address } ose në një raport në GitHub.
settings-diagnostics-log = Shfaq skedarin e regjistrit
settings-diagnostics-refresh = Rifresko
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Një raport se si po ecën Nimbra, për të ndihmuar me një problem, si një llogari që nuk përfundon së ngarkuari. Krijohet në këtë kompjuter dhe nuk shkon askund derisa ta dërgoni ose ta kopjoni.
settings-diagnostics-private = Adresat, fjalëkalimet dhe hyrjet fshihen, dhe asnjë nga postat tuaja nuk është në të.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Raporti u krijua
settings-diagnostics-mailbox = Kutia e shfaqur
settings-diagnostics-state-sample = Postë shembull
settings-diagnostics-state-signed-out = I shkëputur
settings-diagnostics-state-signing-in = Po hyn
settings-diagnostics-state-loading = Po ngarkohet
settings-diagnostics-state-loaded = E ngarkuar
settings-diagnostics-state-failed = Dështoi
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Në pritje të serverit, 1 provë
       *[other] Në pritje të serverit, { $count } prova
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Ende asnjë llogari
settings-diagnostics-shown = E shfaqur
settings-diagnostics-all-kept = Të gjitha të ruajtura
settings-diagnostics-downloading = Po shkarkohet
settings-diagnostics-paused = Në pauzë
settings-diagnostics-stopped = E ndalur
settings-diagnostics-not-started = Pa nisur
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } bisedë
       *[other] { $count } biseda
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = deri në { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Gabimi i fundit: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Në pritje për t’u dërguar
settings-diagnostics-changes =
    { $n ->
        [one] { $count } ndryshim
       *[other] { $count } ndryshime
    }
settings-diagnostics-stuck =
    { $n ->
        [one] U ndal një herë
       *[other] U ndal { $count } herë rresht
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Prova e fundit: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Regjistri
settings-diagnostics-lines =
    { $n ->
        [one] { $count } rresht
       *[other] { $count } rreshta
    }
settings-diagnostics-no-log = Në këtë sistem nuk ka regjistër.
settings-diagnostics-log-empty = Regjistri është bosh.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Mbështill rreshtat
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Pastro regjistrin
settings-diagnostics-clear-title = Të pastrohet regjistri?
settings-diagnostics-clear-detail = Regjistri i Nimbra në këtë kompjuter zbrazet dhe rreshtat e rinj nisin që tani. Kjo nuk mund të zhbëhet.
settings-diagnostics-clear-confirm = Pastro
settings-diagnostics-clear-failed = Regjistri nuk u pastrua dot.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Dërguesit e bllokuar
settings-blocked-what = Posta e tyre shkon drejt e te etiketa Të bllokuarat, shënohet si e lexuar dhe nuk njofton kurrë.
settings-blocked-how = Për të bllokuar dikë, hapni mesazhin e tij dhe zgjidhni Blloko te menyja ⋯ e atij mesazhi.
settings-blocked-none = Askush nuk është i bllokuar
settings-blocked-unblock = Zhblloko
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Asnjë

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS nuk e bëri Nimbra aplikacionin e parazgjedhur të postës. Provoni përsëri pas pak.
        [windows] Windows nuk e bëri Nimbra aplikacionin e parazgjedhur të postës. Provoni përsëri pas pak.
       *[linux] Sistemi juaj nuk e bëri Nimbra aplikacionin e parazgjedhur të postës. Provoni përsëri pas pak.
    }

# The dialog before removing an account.
settings-sign-out = Dil
# { $email } is the account's address.
settings-sign-out-title = Të dilet nga { $email }?
settings-sign-out-detail = Nimbra del nga llogaria dhe fshin postën e saj nga ky { -device }. Posta e saj në server dhe llogaritë e tjera tuajat mbeten siç janë.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Çaktivizo llogarinë
settings-account-turn-on = Aktivizo llogarinë
# The switch's tip when the account is the only one on.
settings-account-last-on = Të paktën një llogari mbetet e aktivizuar

# Settings › General

settings-login = Hap Nimbra-n në hyrje
settings-check-every = Kontrollo për postë të re
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Ruaj bashkëngjitjet në
settings-save-downloads = { $os ->
        [macos] Downloads
       *[other] Shkarkimet
    }
# The choice that picks a folder (before one is picked).
settings-save-other = Tjetër…
settings-save-ask = Pyet çdo herë
# The button of the system's folder picker.
settings-save-choose = Zgjidh
# { $folder } is the folder's name.
settings-save-ask-detail = Pyet për çdo skedar, duke nisur te { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Shfaq Nimbra-n në shiritin e menyve
       *[other] Mbaje Nimbra-n në zonën e njoftimeve
    }
settings-tray-detail =
    { $os ->
        [macos] Hapni Nimbra-n, kontrolloni postën ose dilni prej saj nga ikona në shiritin e menyve.
       *[other] Kur mbyllni dritaren, Nimbra vazhdon të punojë në zonën e njoftimeve, kontrollon postën dhe ju njofton. Dilni prej saj nga menyja e ikonës.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Desktopi juaj nuk ka zonë njoftimesh ku të mbetet Nimbra, ndaj mbyllja e dritares e mbyll Nimbra-n.
settings-auto-update = Përditëso automatikisht
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Kontrollon nimbra.me për version të ri çdo disa orë, e shkarkon në sfond dhe ju kërkon ta rinisni. Kontrolli nuk dërgon asgjë përveç kërkesës.
        [windows] Kontrollon botimet e Nimbra-s në GitHub për version të ri çdo disa orë, e shkarkon në sfond dhe ju kërkon ta rinisni. Kontrolli nuk dërgon asgjë përveç kërkesës.
       *[linux] Kontrollon nimbra.me për version të ri çdo disa orë dhe jua ofron. Sistemi juaj e instalon nga burimi i paketave të Nimbra-s, pastaj ju e rinisni. Kontrolli nuk dërgon asgjë përveç kërkesës.
    }
settings-mail-app = Aplikacioni i parazgjedhur i postës
settings-mail-app-make-default = Bëje të parazgjedhur
settings-mail-app-windows = Hap Cilësimet e Windows, ku zgjidhni Nimbra-n për email.

# Settings › Accounts

settings-account-add = Shto llogari
settings-no-account = Ende asnjë llogari
settings-drag-to-reorder = Tërhiqni për ta rirenditur
# Tooltips of an account's photo.
settings-account-choose-picture = Zgjidh një foto
settings-account-remove-picture = Hiq foton
settings-account-sign-in-again = Hyr përsëri
settings-account-sign-in-again-tip = Hyni me një fjalëkalim ose çelës API të ri
# A Fastmail account's button, for a new API token.
settings-account-new-token = Token i ri
settings-account-new-token-tip = Hyni me një token API të ri
settings-account-photo-sign-in-tip = Për të shfaqur foton tuaj të Microsoft
settings-account-photo-microsoft = Shfaq foton tuaj të Microsoft
settings-account-photo-microsoft-detail = Klikoni Hyr përsëri më lart që Microsoft ta ndajë. Deri atëherë, mund të zgjidhni një foto tuajën.
settings-account-photo-google = Shfaq foton tuaj të Google
settings-account-photo-google-detail = Lejoni profilin tuaj bazë një herë në shfletues, me po këtë llogari.
settings-account-photo-allow = Lejo
settings-account-photo-letter = Një shkronjë në vend të fotos suaj?
settings-account-photo-letter-detail = Google ua jep këtë foto të gjitha aplikacioneve. Fotoja juaj kërkon që People API të jetë aktive në projektin Google Cloud të Nimbra-s.
settings-account-photo-check-again = Kontrollo përsëri
settings-account-photo-none = Google nuk ka foto për këtë llogari
settings-account-photo-none-detail = Nëse keni vendosur një, administratori i Workspace mund t’ua fshehë aplikacioneve.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = Sistemi
settings-theme-light = E çelët
settings-theme-dark = E errët
settings-colors = Ngjyrat
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Të personalizuara
settings-custom-start = Fillo nga
settings-custom-start-detail = Kopjon ngjyrat e çelura dhe të errëta të një grupi, për t’i ndryshuar më pas
settings-custom-start-pick = Zgjidh…
settings-custom-editing = Po redakton
settings-custom-editing-detail = Tema e çelur dhe ajo e errët kanë secila ngjyrat e veta
settings-custom-background = Sfondi
settings-custom-text = Teksti
settings-custom-sidebar = Shiriti anësor
settings-custom-sidebar-text = Teksti i shiritit anësor
settings-custom-icons = Ikonat e shiritit anësor
settings-custom-icons-detail = Dosjet dhe etiketat secila me ngjyrën e vet, ose të gjitha me ngjyrën e tekstit të shiritit anësor
settings-custom-icons-color = Shumëngjyrëshe
settings-custom-icons-plain = Një ngjyrë
settings-custom-accent = Theksi
settings-custom-gradient-end = Fundi i gradientit
settings-custom-alert = Fshirje dhe sinjalizime
settings-custom-star = Yje dhe kujtesa
settings-custom-done = U krye
settings-custom-hex-detail = Një ngjyrë hex, ose një nga këto
settings-custom-low-contrast = Disa tekste mund të lexohen me vështirësi mbi sfondin e tyre
settings-custom-send = Dërgo
settings-interface-size = Madhësia e ndërfaqes
settings-interface-size-detail = Gjithçka në dritaret e Nimbra-s ({ -alt }{ -mod }+ dhe { -alt }{ -mod }−)
settings-follow-text-size = Ndiq madhësinë e tekstit të sistemit
settings-follow-text-size-detail = Madhësia e ndërfaqes rritet me madhësinë e tekstit të zgjedhur te cilësimet e aksesueshmërisë së sistemit
settings-text-size = Madhësia e tekstit të postës
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Teksti i mesazheve tuaja: { $size } ({ -mod }+ dhe { -mod }−)
settings-contrast = Kontrasti
settings-contrast-detail = I shtuar e vizaton tekstin dhe skajet më fort. Sistemi ndjek cilësimet e aksesueshmërisë së sistemit.
settings-contrast-system = Sistemi
settings-contrast-increased = I shtuar
settings-scrollbars = Shfaq shiritat e lëvizjes
settings-scrollbars-detail = Një shirit pranë çdo liste dhe mesazhi që lëviz, për të parë ku je dhe për ta tërhequr.
settings-app-icon = Ikona e aplikacionit
settings-inbox-type = Lloji i kutisë hyrëse
settings-inbox-default = E parazgjedhur
settings-inbox-starred-first = Të preferuarat në krye
settings-reading-pane = Paneli i leximit
settings-pane-right = Djathtas listës
settings-pane-no-split = Pa ndarje
settings-density = Dendësia
settings-density-default = E parazgjedhur
settings-density-comfortable = E rehatshme
settings-density-compact = Kompakte
settings-separation = Mes mesazheve
settings-separation-none = Asgjë
settings-separation-lines = Vija
settings-separation-stripes = Shirita
settings-subject-own-line = Subjekti në rresht më vete
settings-subject-own-line-detail = Në listën e mesazheve, fillimi i mesazhit shkon nën subjekt.
settings-two-line-preview = Parapamje në dy rreshta
settings-two-line-preview-detail = Nën subjekt, fillimi i mesazhit zë dy rreshta, në lartësinë e një rreshti.
settings-unread-stand-out = Bëji të dallohen mesazhet e palexuara
settings-unread-stand-out-detail = Mesazhet e palexuara me shkronja të trasha, të lexuarat më të qeta.
settings-account-colors = Ngjyrat e llogarive
settings-account-colors-detail = Në një listë me disa llogari, si Të gjitha kutitë hyrëse, një shirit i hollë në të majtë të çdo mesazhi tregon ngjyrën e llogarisë së tij.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Dielli dhe hëna
settings-inbox-zero-classic = Klasik
settings-row-buttons = Butonat te një bisedë, deri në katër
settings-row-button-done = Shëno si të kryer
settings-row-button-snooze = Shtyje
settings-row-button-remind = Më kujto nëse nuk ka përgjigje
settings-row-button-read = Shëno si të lexuar ose të palexuar
settings-row-button-star = Me yll
settings-row-button-trash = Zhvendose te koshi
settings-row-button-spam = Raporto si të padëshiruar
settings-newest-first = Mesazhi më i ri i pari
settings-newest-first-detail = Bisedat hapen me mesazhin më të fundit në krye.
settings-conversations = Grupo mesazhet në biseda
settings-conversations-detail = Përgjigjet qëndrojnë bashkë në një rresht. Kur është çaktivizuar, lista tregon çdo mesazh më vete.
settings-pictures = Fotot e profilit

# The mail text size's names, in Settings and over each message.
settings-text-size-small = E vogël
settings-text-size-default = E parazgjedhur
settings-text-size-medium = Mesatare
settings-text-size-large = E madhe
settings-text-size-extra-large = Shumë e madhe
settings-text-size-huge = E stërmadhe
settings-text-size-largest = Më e madhja
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Madhësia e tekstit: { $size }
settings-text-size-back-to-default = Kthe te e parazgjedhura

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatike
settings-app-icon-nimbra-light = Nimbra e çelët
settings-app-icon-nimbra-dark = Nimbra e errët
settings-app-icon-daybreak = Agimi
settings-app-icon-borealis = Borealis
settings-app-icon-ember = Prushi
settings-app-icon-tide = Batica
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Letër
settings-app-icon-full-moon = Hëna e plotë
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektri
settings-app-icon-luxe = Luks
settings-app-icon-blue-moon = Hëna blu
settings-app-icon-lunar-tide = Batica e hënës
settings-app-icon-starlight = Drita e yjeve
settings-app-icon-detail = Shfaqet te { -dock }, edhe kur Nimbra është e mbyllur.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontaktet
settings-apple-contacts = Apple Contacts
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Provo përsëri
settings-contacts-allow = Lejo qasjen
settings-contacts-open-settings = Hap preferencat e sistemit
settings-encrypted-dns = DNS e enkriptuar
settings-encrypted-dns-detail = Kërkimet e fotove shkojnë te 1.1.1.1 përmes HTTPS.

# Settings › Reading

settings-mark-read = Shëno si të lexuar
settings-mark-read-opened = Kur hapet
settings-mark-read-after =
    { $n ->
        [one] Pas { $n } sekonde
       *[other] Pas { $n } sekondash
    }
settings-mark-read-manually = Me dorë
settings-space-next-unread = Hapësira hap të palexuarin tjetër
settings-space-next-unread-detail = Në fund të një mesazhi, hapësira kalon te biseda e palexuar tjetër.
settings-original = Shfaq formatimin origjinal
settings-original-detail = Shtypni ⇧V për ta ndërruar në një mesazh.
settings-images = Ngarko imazhet në distancë
settings-images-detail = Imazhet mund t’u tregojnë dërguesve që e hapët postën e tyre.
settings-images-from = Ngarko gjithmonë imazhet nga
settings-images-from-what = Imazhet e tyre në distancë ngarkohen edhe kur imazhet janë të çaktivizuara, kur email-i provon se vjen prej tyre.
settings-images-from-how = Për të shtuar një dërgues ose një domen, zgjidhni “Gjithmonë nga” poshtë “Ngarko imazhet” në një nga email-et e tyre.
settings-images-from-none = Askush ende
settings-images-from-remove = Hiqe
settings-reader-images = Shfaq imazhet në pamjen e leximit
settings-reader-images-detail = Çaktivizojeni për lexim pa shpërqendrime. Imazhet e një mesazhi mund të shfaqen përsëri.
settings-dark-emails = Errëso mesazhet në temën e errët
settings-dark-emails-detail = Fotot i mbajnë ngjyrat e tyre.

# Settings › Composing

settings-undo-send = Zhbëj dërgimin
settings-undo-send-off = Joaktiv
settings-quote = Përfshi origjinalin në përgjigje
settings-done-after-answer = Shëno si të kryer pas përgjigjes ose përcjelljes
settings-done-after-answer-detail = Pasi të dërgohet, biseda del nga kutia hyrëse, si me Kryer.
settings-send-from = Dërgo mesazhet e reja nga
settings-send-from-detail = Përdoret te Të gjitha kutitë hyrëse dhe për lidhjet nga aplikacione të tjera. Në një llogari të vetme, përdoret adresa e saj.

# Settings › Composing › Addresses

settings-addresses = Adresat
settings-addresses-no-account = Shtoni një llogari për të dërguar nga adresat e saj të tjera.
settings-addresses-account = Llogaria
settings-addresses-account-gmail = Adresat nga të cilat kjo llogari mund të dërgojë, siç i liston Gmail.
settings-addresses-account-jmap = Adresat nga të cilat kjo llogari mund të dërgojë, siç i liston serveri i saj, dhe çdo adresë që shtoni.
settings-addresses-account-other = Adresa të tjera nga të cilat dërgon kjo llogari. Një përgjigje dërgohet nga adresa ku u dërgua mesazhi i saj.
settings-addresses-name = Emri juaj
settings-addresses-name-detail = Posta nga kjo adresë dërgohet me të, si te “Arben Hoxha <arben@hoxha.com>”. Lëreni bosh për të dërguar vetëm adresën.
settings-always-bcc = Gjithmonë Bcc
settings-always-bcc-detail = Çdo mesazh që dërgon kjo llogari, edhe përgjigjet dhe përcjelljet, shkon te këto adresa si Bcc. Ndajini me presje. Hiqeni një nga një mesazh te fusha e tij Bcc.
# { $address } is where replies go.
settings-addresses-reply-to = Përgjigjet shkojnë te { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Nga Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Përmes { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Nga { $server }
settings-addresses-gmail-default = Mesazhet e reja nisin prej saj, si në Gmail.
settings-addresses-remove = Hiq adresën
settings-addresses-unaligned = Gmail e dërgon nga serverat e vet, ndaj disa marrës mund ta trajtojnë si spam. Në Gmail, dërgojeni përmes serverit të vet SMTP, ose shtoni Gmail te SPF dhe DKIM e domenit të saj.
settings-addresses-add-gmail = Shto një adresë
settings-addresses-add-gmail-detail = Gmail kontrollon fillimisht që është e juaja. Nimbra e merr kur të jetë gati.
settings-addresses-open-gmail = Hap preferencat e Gmail
settings-addresses-add = Shto
# Under the card of addresses.
settings-addresses-caption-gmail = Këto vijnë nga Dërgo postë si në Gmail dhe qëndrojnë në përputhje me të. Gmail dërgon nga një adresë vetëm pasi të jetë konfirmuar atje.
settings-addresses-caption-jmap = Fillimisht shtojeni adresën si identitet në preferencat e ofruesit tuaj. Nimbra e merr kur të jetë gati dhe dërgon nga një adresë e shtypur vetëm kur e mbulon një identitet.
settings-addresses-caption-other = Fillimisht konfigurojeni adresën te ofruesi juaj i postës. Nimbra dërgon prej saj përmes serverit të kësaj llogarie, dhe një server që nuk e njeh mund ta refuzojë mesazhin ose ta dërgojë nga adresa juaj.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Kjo nuk është adresë emaili.
settings-addresses-own-address = Kjo është vetë adresa e llogarisë.
settings-addresses-already-there = Kjo adresë është tashmë aty.

# Settings › Composing › Signatures

settings-signatures = Nënshkrimet
settings-signatures-by-address = Nënshkrimet sipas adresës
settings-signature-gmail-own = Gmail ka një nënshkrim për këtë adresë. Përdoreni si të parazgjedhurin e llogarisë.
settings-signature-use-gmail = Përdor atë të Gmail
settings-signature-use-gmail-tip = Shton nënshkrimin që Gmail ka për këtë adresë
settings-signature-account-default = I parazgjedhuri i llogarisë
settings-signature-none = Pa nënshkrim
settings-signatures-no-account = Shtoni një llogari për t’i dhënë nënshkrime.
settings-signatures-account = Çdo llogari ka nënshkrimet e veta, dhe ato të përbashkëta për të gjitha.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Një llogari mund të ketë { $n } nënshkrime.
settings-signature-new = Nënshkrim i ri
settings-signature-sent-with = Dërguar me Nimbra
# Beside the default signature, and its badge.
settings-signature-default = I parazgjedhur
settings-signature-make-default = Bëje të parazgjedhur
settings-signature-none-detail-empty = Mesazhet nga kjo llogari nuk kanë nënshkrim. Krijoni një me Nënshkrim i ri.
settings-signature-none-detail = Mesazhet nga kjo llogari nisin pa nënshkrim. Zgjidhni një në hartuesin e mesazhit sa herë që doni.
settings-signature-shared = Përdore në çdo llogari
settings-signature-shared-detail = I njëjti nënshkrim në të gjitha llogaritë tuaja. Një ndryshim këtu shfaqet në secilën.
# Over the signature's name field (shown in capitals).
settings-signature-name = Emri
settings-signature-delete = Fshi nënshkrimin
# The editor's three forms.
settings-signature-text = Tekst
settings-signature-html = HTML
settings-signature-preview = Pamje paraprake
settings-signature-mode-a11y = Formati i nënshkrimit
settings-signature-text-hint = I formatuar si mesazh: { -mod }B, { -mod }I, { -mod }U dhe { -mod }K për lidhjet.
settings-signature-html-hint = Skriptet, formularët dhe lidhjet e pasigurta hiqen kur ruhet.
settings-signature-preview-hint = Imazhet mbahen në këtë { -device }.
settings-signature-refresh-images = Rifresko imazhet
settings-signature-ai-tip = Krijoje me ndihmën në shkrim
settings-signature-ai-placeholder = Përshkruaj nënshkrimin: emri, titulli, telefoni, lidhjet…
settings-signature-ai-change = Kërko një ndryshim: më i vogël, një lidhje, dy kolona…
settings-signature-ai-hint = Thuaj çfarë duhet të ketë: emrin, titullin, kompaninë, telefonin, faqen e internetit dhe ngjyrat. Për një logo, jep adresën e tij https://. Çdo përgjigje e zëvendëson nënshkrimin, dhe Zhbëj e kthen atë të mëparshmin.
settings-signature-ai-go = Krijo
settings-signature-ai-stop = Ndalo
settings-signature-ai-writing = Po shkruhet nënshkrimi…
settings-signature-ai-notice = Kjo dërgon atë që kërkon, dhe nënshkrimin që ke, te { $provider }, sipas kushteve të tij. Do të pyetesh vetëm një herë.
settings-signature-ai-undo = Zhbëj
settings-signature-ai-undo-tip = Kthehu te nënshkrimi para se ta ndryshonte ndihma në shkrim
settings-signature-html-only = Ky nënshkrim ka HTML që redaktuesi i tekstit nuk e ruan dot. Redaktojeni në HTML.
settings-signature-edit-html = Redakto në HTML
settings-signature-empty = Ky nënshkrim është bosh.
settings-signature-placeholder = Shkruani nënshkrimin tuaj…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Figura
settings-signature-picture-detail = Një logo ose foto: PNG, JPEG, GIF ose WebP. Vendoset brenda çdo mesazhi, jo si bashkëngjitje. Vendoset te kursori: tërhiqeni për ta lëvizur dhe klikojeni për t’i ndryshuar madhësinë.
settings-signature-picture-add = Shto figurë…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Po shtohet…
# The Open dialog's button.
settings-signature-picture-prompt = Zgjidh
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Skedari nuk u lexua dot.
settings-signature-picture-too-large = Ky skedar është mbi 10 MB. Zgjidhni një më të vogël.
settings-signature-picture-not-picture = Nimbra nuk mund ta përdorë këtë skedar. Zgjidhni një figurë PNG, JPEG, GIF ose WebP.
settings-signature-picture-too-detailed = Kjo figurë ka shumë detaje për një nënshkrim. Një logo më e thjeshtë funksionon më mirë.
settings-signature-picture-not-saved = Figura nuk u ruajt dot në këtë { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Të fshihet “{ $name }”?
settings-signature-delete-shared = Është i përbashkët, ndaj e humbet çdo llogari. Mesazhet e dërguara dhe skicat e mbajnë siç është.
settings-signature-delete-detail = Mesazhet e reja nuk mund ta përdorin më. Mesazhet e dërguara dhe skicat e mbajnë siç është.
settings-signature-delete-confirm = Fshi

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Tastet si te
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Një e ndryshuar nga { $preset }
       *[other] { $n } të ndryshuara nga { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Të rivendosen të gjitha shkurtoret?
settings-shortcuts-reset-confirm = Rivendos
settings-shortcuts-reset-own =
    { $n ->
        [one] Shkurtorja që ndryshuat kthehet te tastet e veta.
       *[other] { $n } shkurtoret që ndryshuat kthehen te tastet e veta.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Shkurtorja që ndryshuat kthehet te tastet e { $preset }.
       *[other] { $n } shkurtoret që ndryshuat kthehen te tastet e { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Të përdoren shkurtoret e { $preset }?
settings-shortcuts-preset-confirm = Përdor ato të { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Edhe shkurtorja që ndryshuat merr tastet e { $preset }.
       *[other] Edhe { $n } shkurtoret që ndryshuat marrin tastet e { $preset }.
    }

# Settings › Notifications

settings-notify = Më njofto për postë të re
settings-mute-new-mail = Hesht njoftimet për mesazhet e reja
settings-mute-spaces = Hesht hapësirat
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Çaktivizuar për Nimbra te { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Dërgo provë
settings-notification-testing = Në pritje të sistemit…
settings-notification-failed = Njoftimi nuk u dërgua dot. Kontrollo cilësimet e sistemit.
settings-guide-ask = Lejo njoftimet për postë të re
settings-guide-ask-detail = { -device } do të pyesë nëse Nimbra mund të të dërgojë njoftime.
settings-guide-allow = Kërko leje
settings-guide-prompt = Në pritje të lejes
settings-guide-prompt-detail = Zgjidh “Allow” në kërkesën e { -os }.
settings-guide-checking = Po kontrollohen cilësimet e njoftimeve…
settings-guide-bundle = Hap Nimbra.app për të rregulluar njoftimet.
settings-guide-unavailable = Cilësimet e njoftimeve nuk u hapën dot
settings-guide-manual = Hap System Settings › Notifications › Nimbra, pastaj kthehu këtu.
settings-guide-blocked = Njoftimet për Nimbra janë të çaktivizuara në këtë { -device }
settings-guide-still-blocked = Njoftimet janë ende të çaktivizuara në System Settings
settings-guide-still-quiet = Banerat janë ende të çaktivizuar në System Settings
settings-guide-allow-detail = Te System Settings › Notifications › Nimbra, aktivizo “Allow Notifications”. Kthehu këtu për provë.
settings-guide-quiet = Banerat janë të çaktivizuar
settings-guide-banner-detail = Te System Settings › Notifications › Nimbra, zgjidh “Banners” ose “Alerts”. Kthehu këtu për provë.
settings-guide-open = Hap preferencat e sistemit
settings-guide-check = Kontrollo përsëri
settings-guide-ready = Njoftimet lejohen
settings-guide-sample = Ky është një njoftim prove nga Nimbra.
settings-guide-test-detail = Dërgo një baner prove pa përdorur postën tënde.
settings-guide-confirm = E pe banerin e provës?
settings-guide-seen = Po, e pashë
settings-guide-not-seen = Jo
settings-guide-done = Njoftimet funksionojnë
settings-guide-missing = Kontrollo Focus dhe banerat
settings-guide-focus = Te Control Center, kontrollo nëse Focus po e hesht Nimbra-n. Te System Settings › Notifications › Nimbra, zgjidh “Banners” ose “Alerts”. Pastaj provo përsëri.
settings-notify-about = Njofto për
settings-notify-inbox = Kutia hyrëse
settings-notify-all-folders = Të gjitha dosjet
settings-notify-all-folders-detail = Edhe dosjet dhe etiketat tuaja. Asnjëherë Spam, Koshi ose Të dërguarat.
settings-sound = Luaj një tingull
settings-sound-hear = Dëgjoje
settings-notification-pictures = Shfaq fotot e dërguesve
settings-notification-buttons = Butonat e njoftimeve
settings-badge = Numëruesi në ikonën e aplikacionit
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Shfaq numrin e të palexuarave në shiritin e menyve
settings-menu-bar-count-off = Aktivizo Shfaq Nimbra-n në shiritin e menyve, te Të përgjithshme, për ta përdorur.
settings-badge-counts = Çfarë numërohet
settings-badge-spaces = Hapësirat në numërues

# Settings › Privacy & Security

settings-mail-here = Posta në këtë { -device }
settings-keep-mail = Mbaj postën në këtë { -device } për
settings-keep-mail-every = Për çdo llogari. Një llogari mund të ketë zgjedhjen e vet në faqen e saj, te Llogaritë.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } javë
       *[other] { $n } javë
    }
settings-keep-months =
    { $n ->
        [one] { $n } muaj
       *[other] { $n } muaj
    }
settings-keep-years =
    { $n ->
        [one] { $n } vit
       *[other] { $n } vjet
    }
settings-keep-everything = Gjithçka
settings-clear = Pastro postën e mbajtur në këtë { -device }
settings-clear-detail = Posta juaj mbetet në server dhe shkarkohet përsëri kur duhet.
settings-clear-detail-contacts = Posta juaj mbetet në server dhe shkarkohet përsëri kur duhet. Edhe ato që Nimbra mban nga Apple Contacts fshihen, dhe Apple Contacts çaktivizohet.
settings-clear-button = Pastro
# Privacy's Clear: every account's mail.
settings-clear-all-button = Pastroji të gjitha
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Klikoni përsëri për të pastruar
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = E përdorur në këtë { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } në 1 llogari
       *[other] { $messages } në { $accounts } llogari
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } mesazh
       *[other] { $count } mesazhe
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Kjo llogari · { $size }
settings-storage-other-accounts = Llogaritë e tjera · { $size }
settings-storage-other-apps = Aplikacionet e tjera · { $size }
settings-storage-free = E lirë · { $free } nga { $total }
settings-usage-counts = Numërime anonime përdorimi
settings-usage-counts-detail = Çdo nisje dërgon një numërim me versionet e aplikacionit dhe të { -os }: asnjë ID, asnjë adresë, asgjë për postën tuaj. Na tregon sa njerëz e përdorin Nimbra-n.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = E enkriptuar në disk
settings-fact-encrypted-detail =
    { $os ->
        [macos] Posta në këtë { -device } kyçet me një çelës që mbahet vetëm në Keychain tuaj.
        [windows] Posta në këtë { -device } kyçet me një çelës që mbahet vetëm te Menaxheri i kredencialeve të Windows.
       *[linux] Posta në këtë { -device } kyçet me një çelës që mbahet vetëm në unazën tuaj të çelësave të hyrjes.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Hyrjet në Keychain
        [windows] Hyrjet te Menaxheri i kredencialeve
       *[linux] Hyrjet në unazën e çelësave
    }
settings-fact-sign-ins-detail = Fjalëkalimet dhe hyrjet nuk shkruhen kurrë në një skedar.
settings-fact-scopes = Vetëm sa i duhet
settings-fact-scopes-detail = Nimbra kërkon leje për të lexuar, organizuar dhe dërguar. Fshirja përgjithmonë kërkohet një herë.
settings-fact-safe = Posta shfaqet në mënyrë të sigurt
settings-fact-safe-detail = Skriptet nuk ekzekutohen kurrë dhe lidhjet hapen në shfletuesin tuaj. Imazhet në distancë, që mund t’u tregojnë dërguesve që e hapët postën e tyre, i zgjidhni te Preferencat › Leximi.
settings-shortcuts-how = Klikoni një shkurtore për ta ndryshuar. Esc anulon.
settings-shortcuts-search-clear = Pastro
settings-shortcuts-no-match = Asnjë shkurtore që përputhet
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Asgjë nuk quhet “{ $query }”. Provoni një fjalë tjetër.
settings-shortcuts-reset-all = Rivendos të gjitha shkurtoret
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Shtypni një shkurtore
settings-shortcuts-no-key = Pa tast
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Rivendos
settings-shortcuts-replace = Zëvendëso
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } dhe { $two }
settings-shortcuts-more = { $one }, { $two } dhe { $n } të tjera
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Tastet e saj ({ $key }) tani përdoren nga { $names }. T’i merrni prapa?
settings-shortcuts-replace-question = { $key } përdoret nga { $names }. Ta zëvendësoni?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Përdorni këtu një tast me ⌘ ose ⌃, që të mos shkruajë kurrë në mesazhin tuaj.
       *[other] Përdorni këtu një tast me Ctrl, që të mos shkruajë kurrë në mesazhin tuaj.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } është { $name }, që nuk mund të ndryshohet.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versioni { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versioni { $version } · { $status }
settings-about-restart = Rinis për ta përditësuar
settings-about-update-now = Përditëso tani
settings-about-updating = Po përditësohet…
settings-about-check = Kontrollo për përditësime
settings-about-checking = Po kontrollohet…
settings-about-website = Vizito faqen
# Opens the newsletter question again.
settings-about-news = Merr lajme nga Nimbra
settings-about-privacy = Privatësia
settings-about-terms = Kushtet

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Fotoja në kartën e një personi te kontaktet tuaja. Lexohet në këtë { -device } dhe nuk dërgohet askund.
settings-source-business = Logot e bizneseve
settings-source-business-detail = Logoja e vetë një kompanie, vetëm në postën që provohet se vjen prej saj.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Fotoja që njerëzit vendosin në Gravatar. Gravatar merr një hash të adresës së tyre, që mund të lidhet me të, dhe adresën tuaj IP.
settings-source-website = Ikonat e faqeve
settings-source-website-detail = Ikona e faqes së kompanisë së dërguesit. Ajo faqe sheh adresën tuaj IP.
settings-source-google = Ikonat e Google
settings-source-google-detail = E njëjta ikonë siç e mban Google, për faqet që i largojnë aplikacionet. Google sheh domenin e dërguesit dhe adresën tuaj IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Imazh
settings-signature-image-alt = Imazh: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Ndrysho llogarinë
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Emri
settings-account-nickname-detail = Shfaqet në shiritin anësor në vend të adresës. Nuk dërgohet kurrë.
settings-account-color = Ngjyra
settings-account-color-detail = Ngjyros përzgjedhjen në shiritin anësor sa kohë shfaqet kjo llogari.
settings-account-avatar-color = Ngjyra e avatarit
settings-account-avatar-color-detail = Pas inicialeve tuaja kudo ku nuk ka foto, edhe në postën tuaj.
settings-mailbox-behaviors = Sjellja e kutive
settings-mailbox-behavior = Sjellja e kutisë
settings-mailbox-archive = Arkivi
settings-mailbox-trash = Koshi
settings-mailbox-spam = Spam
settings-mailbox-sent = Të dërguarat
settings-mailbox-drafts = Skicat
settings-mailbox-server = Parazgjedhja e serverit
settings-mailbox-default = { $name } (parazgjedhje)
settings-mailbox-all-mail = E gjithë posta
settings-mailbox-gmail-detail = Arkivimi mund të shtojë edhe një etiketë. Gmail mban Koshin, Të padëshiruarat, Të dërguarat dhe Draftet e veta.
settings-mailbox-missing = Dosja e zgjedhur nuk është më në server, ndaj përdoret parazgjedhja.
settings-mailbox-emptied = Zbrazja fshin përgjithmonë gjithçka në këtë dosje.
settings-mailbox-trash-title = Të përdoret “{ $folder }” si Koshi?
settings-mailbox-spam-title = Të përdoret “{ $folder }” si Spam?
settings-mailbox-use-trash = Përdore si Koshi
settings-mailbox-use-spam = Përdore si Spam
# The group title above signing in again.
settings-account-sign-in = Hyrja
settings-account-change-servers = Ndrysho serverat
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Hyrës { $incoming }, dalës { $outgoing }. Ndryshojini ose ndryshoni fjalëkalimin: Nimbra i kontrollon para se t’i ruajë.
settings-account-token-detail = Hyn me një token API nga Fastmail. Krijoni një të ri nëse i vjetri nuk punon më.
settings-account-password-detail = Hyn me fjalëkalimin e saj ose një çelës API.
settings-account-sign-in-microsoft = Hyn me Microsoft, në shfletuesin tuaj.
settings-account-sign-in-google = Hyn me Google, në shfletuesin tuaj.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Kuti postare të përbashkëta
settings-account-shared-detail = Kutitë postare ku keni Qasje të Plotë në Microsoft 365, si support@. Shfaqen te Të përbashkëtat në shiritin anësor.
settings-account-shared-add = Shto
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Po kontrollohet…
settings-account-shared-remove = Hiq kutinë postare të përbashkët
# The group title above the account's mail on this device.
settings-account-storage = Hapësira
settings-account-storage-here = Në këtë { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, të mbajtura që nga { $date }
settings-account-storage-nothing = Ende asgjë e mbajtur
settings-account-clear = Pastro postën e kësaj llogarie
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Liron rreth { $size }. Posta e saj mbetet në server dhe shkarkohet përsëri kur duhet. Llogaria mbetet e lidhur.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Po ngarkohet…
settings-assistants-on = Lejoji asistentët të përdorin Nimbra-n
settings-assistants-on-detail = Claude, Cursor dhe aplikacione të tjera që flasin MCP mund të arrijnë llogaritë që lejoni më poshtë. Asgjë nuk ndahet derisa të zgjidhni nivelin e një llogarie.
settings-assistants-accounts = Llogaritë
settings-assistants-live = Po e përdorin Nimbra-n tani
settings-assistants-off = Joaktiv
settings-assistants-read = Lexim
settings-assistants-triage = Renditje
settings-assistants-drafts = Skica
settings-assistants-send = Dërgim
settings-assistants-off-detail = Asistentët nuk e shohin këtë llogari.
settings-assistants-read-detail = Asistentët mund të kërkojnë dhe të lexojnë postën dhe bashkëngjitjet e saj.
settings-assistants-triage-detail = Edhe të arkivojnë, të hedhin në kosh, të vendosin yll ose etiketë dhe të shënojnë postën si të lexuar ose të palexuar.
settings-assistants-drafts-detail = Edhe të shkruajnë skica. Ato ruhen vetëm te Skicat.
settings-assistants-send-detail = Edhe të kërkojnë të dërgojnë një skicë. Nimbra jua tregon çdo mesazh dhe vetëm “po”-ja juaj e dërgon.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Skedarë në këtë { -device }
settings-assistants-files-label = Bashkëngjit te skicat
settings-assistants-files-none = Asgjë
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Zgjidh dosjen…
settings-assistants-files-any = Çdo skedar
settings-assistants-files-none-detail = Asistentët mund të bashkëngjitin vetëm skedarë nga posta jote dhe skedarë teksti që shkruajnë vetë.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Skedarët në { $folder } dhe në dosjet brenda saj.
settings-assistants-files-any-detail = Çdo skedar që mund të hapësh, përveç skedarëve të fshehur dhe asaj që sistemi dhe aplikacionet mbajnë për vete.
settings-assistants-files-any-warning = Një asistent mund t’i bashkëngjitë një skice cilindo nga skedarët e tu, edhe kur një email i kërkon ta bëjë. Shiko çdo skedar para se ta dërgosh.
# The button of the system's folder picker.
settings-assistants-files-choose = Lejo
settings-assistants-connect-title = Lidhni një asistent
settings-assistants-claude-code = Ekzekutojeni këtë një herë në një terminal për të shtuar Nimbra-n te Claude Code.
settings-assistants-copy = Kopjo
settings-assistants-copied = U kopjua. Ngjiteni aty ku e kërkon asistenti.
settings-assistants-connect = Lidh
settings-assistants-disconnect = Shkëput
settings-assistants-connected = { $name } është i lidhur me Nimbra-n.
settings-assistants-not-connected = Shton Nimbra-n te cilësimet e { $name }.
settings-assistants-not-installed = { $name } ende nuk është konfiguruar në këtë kompjuter.
settings-assistants-restart-app = U lidh. Rinisni aplikacionin për ta parë Nimbra-n në të.
settings-assistants-removed = U shkëput.
settings-assistants-status-connected = I lidhur
settings-assistants-status-ready = I palidhur
settings-assistants-status-missing = I painstaluar
settings-assistants-other = Një aplikacion tjetër
settings-assistants-other-detail = Për çdo aplikacion që ekzekuton një server lokal MCP, jepini këtë komandë.
settings-assistants-clients = Asistentët të cilëve u jeni përgjigjur
settings-assistants-allowed = I lejuar
settings-assistants-refused = I palejuar
settings-assistants-forget = Harro
settings-assistants-activity = Veprimtaria e fundit
settings-assistants-activity-all = E gjithë veprimtaria
settings-assistants-clear = Pastro veprimtarinë
settings-assistants-clear-detail = Heq regjistrin e asaj që bënë asistentët. Nuk zhbën asgjë nga ato që bënë.
settings-assistants-clear-button = Pastro
settings-assistants-clear-armed = Klikoni përsëri për të pastruar
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } pa llogaritë tuaja
settings-assistants-did-mailboxes = { $name } listoi kutitë postare
settings-assistants-did-list = { $name } listoi bisedat
settings-assistants-did-search = { $name } kërkoi në postën tuaj
settings-assistants-did-read = { $name } lexoi një bisedë
settings-assistants-did-open = { $name } pa çfarë keni hapur
settings-assistants-did-attachments = { $name } pa bashkëngjitjet
settings-assistants-did-change = { $name } organizoi bisedat
settings-assistants-did-draft = { $name } shkroi një skicë
settings-assistants-did-edit-draft = { $name } redaktoi një skicë
settings-assistants-did-delete-draft = { $name } fshiu një skicë
settings-assistants-did-send = { $name } kërkoi të dërgojë një skicë
settings-assistants-no-activity = Ende asgjë.
settings-assistants-was-refused = U refuzua
settings-assistants-failed = Dështoi
settings-assistants-facts = Privatësia dhe siguria
settings-assistants-fact-provider-title = Posta juaj shkon te ofruesi i asistentit
settings-assistants-fact-provider = Posta që lexon një asistent trajtohet sipas kushteve të atij ofruesi. Nimbra nuk trajnon kurrë mbi postën tuaj.
settings-assistants-fact-send-title = Ju miratoni çdo mesazh
settings-assistants-fact-send = Asgjë nuk dërgohet pa “po”-në tuaj në Nimbra, dhe mund ta zhbëni edhe për disa sekonda pas dërgimit.
settings-assistants-fact-never-title = Disa gjëra mbeten të ndaluara
settings-assistants-fact-never = Asistentët nuk mund të fshijnë kurrë postë përgjithmonë, të ndryshojnë filtrat ose preferencat, apo të shohin kredencialet tuaja të hyrjes.
settings-assistants-fact-injection-title = Posta mund të mbartë udhëzime
settings-assistants-fact-injection = Një email mund të përpiqet t’i japë udhëzime një asistenti. Jepini çdo llogarie vetëm nivelin që i duhet.
settings-sidebar = Shiriti anësor
settings-sidebar-inbox-stays = Me një llogari, kjo është rruga për te kutia hyrëse, ndaj mbetet.
settings-sidebar-hidden-row = Shfaq një rresht për kutitë e fshehura
settings-sidebar-hidden-row-detail = Mbyll një seksion me “4 të fshehura”, për t’i shfaqur për pak. Kur është çaktivizuar, aktivizoji përsëri këtu.
settings-smime = S/MIME
settings-smime-certificate = Certifikata
settings-smime-certificate-detail = Nënshkruani postën tuaj dhe lexoni postën e enkriptuar për ju. Importoni certifikatën tuaj si skedar .p12 ose .pfx.
settings-smime-import = Importo…
settings-smime-import-prompt = Importo
settings-smime-import-button = Importo
settings-smime-cancel = Anulo
settings-smime-password = Fjalëkalimi për { $file }
settings-smime-password-detail = Fjalëkalimi me të cilin u eksportua skedari. Nimbra e ruan certifikatën te { -secrets }, kurrë skedarin ose fjalëkalimin e tij.
settings-smime-password-placeholder = Fjalëkalimi
settings-smime-issued = Lëshuar nga { $issuer }, e vlefshme deri më { $date }
settings-smime-remove = Hiqe
settings-smime-remove-ask = Të hiqet certifikata për { $address }?
settings-smime-remove-detail = Posta e enkriptuar për të nuk do të hapet në këtë { -device } derisa ta importoni përsëri.
settings-smime-sign = Nënshkruaji mesazhet e reja
settings-smime-sign-detail = Marrësit mund të shohin që mesazhi është nga ju dhe nuk ka ndryshuar.
settings-smime-encrypt = Enkriptoji mesazhet e reja
settings-smime-encrypt-detail = Vetëm marrësit me certifikatë mund t’i lexojnë. Nimbra e ka certifikatën e një marrësi sapo ai t’ju dërgojë postë të nënshkruar.
settings-smime-unreadable = Ai skedar nuk mund të lexohej.
settings-smime-wrong-password = Ai fjalëkalim nuk e hap skedarin.
settings-smime-no-key = Skedari ka një certifikatë, por jo çelës privat. Eksportojeni përsëri bashkë me çelësin.
settings-smime-not-for-mail = Kjo certifikatë nuk është për nënshkrimin ose enkriptimin e postës.
settings-smime-not-for-address = Kjo certifikatë është për një adresë tjetër nga ajo e kësaj llogarie.
settings-smime-expired = Kjo certifikatë ka skaduar.
settings-smime-keychain = Certifikata nuk mund të ruhej te { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Çelësi
settings-openpgp-key-detail = Nënshkruani postën tuaj dhe lexoni postën e enkriptuar për ju. Krijoni një çelës, ose importoni tuajin si skedar .asc, .gpg ose .key.
settings-openpgp-create = Krijo çelës
settings-openpgp-creating = Po krijohet…
settings-openpgp-import = Importo…
settings-openpgp-import-prompt = Importo
settings-openpgp-import-button = Importo
settings-openpgp-cancel = Anulo
settings-openpgp-passphrase = Frazëkalimi për { $file }
settings-openpgp-passphrase-detail = Ky çelës mbrohet me një frazëkalim. Nimbra e kërkon një herë dhe e ruan çelësin te { -secrets }, kurrë skedarin ose frazëkalimin e tij.
settings-openpgp-passphrase-placeholder = Frazëkalimi
settings-openpgp-fingerprint = Shenja e gishtit { $fingerprint }
settings-openpgp-details = { $algorithm }, krijuar më { $created }
settings-openpgp-details-expires = { $algorithm }, krijuar më { $created }, skadon më { $expires }
settings-openpgp-public = Çelësi publik
settings-openpgp-public-detail = Ndajeni që të tjerët të mund t’ju dërgojnë postë të enkriptuar dhe të kontrollojnë nënshkrimin tuaj.
settings-openpgp-export = Eksporto…
settings-openpgp-backup = Ruaj një kopje të çelësit sekret
settings-openpgp-backup-detail = Kushdo që ka këtë skedar mund të lexojë postën e enkriptuar për ju dhe të nënshkruajë në emrin tuaj. Mbajeni diku të sigurt.
settings-openpgp-backup-button = Ruaj kopjen…
settings-openpgp-backup-passphrase = Frazëkalimi për kopjen
settings-openpgp-backup-passphrase-detail = Mbron skedarin. Do t’ju duhet për ta importuar çelësin përsëri. Lëreni bosh për ta ruajtur çelësin pa frazëkalim.
settings-openpgp-backup-file = sekret
settings-openpgp-save = Ruaj…
settings-openpgp-saved = U ruajt “{ $name }”.
settings-openpgp-not-saved = Skedari nuk mund të ruhej: { $error }
settings-openpgp-remove = Hiqe
settings-openpgp-remove-ask = Të hiqet çelësi OpenPGP për { $address }?
settings-openpgp-remove-detail = Posta e enkriptuar për të nuk do të hapet në këtë { -device } derisa ta importoni përsëri. Nëse kjo është kopja e tij e vetme, ruani më parë një kopje.
settings-openpgp-scheme = Posta e re përdor
settings-openpgp-scheme-detail = Kjo llogari ka një certifikatë S/MIME dhe një çelës OpenPGP. Zgjidhni me cilin nënshkruhen dhe enkriptohen mesazhet e reja.
settings-openpgp-sign = Nënshkruaji mesazhet e reja me OpenPGP
settings-openpgp-sign-detail = Marrësit mund të shohin që mesazhi është nga ju dhe nuk ka ndryshuar.
settings-openpgp-encrypt = Enkriptoji mesazhet e reja me OpenPGP
settings-openpgp-encrypt-detail = Vetëm marrësit, çelësin OpenPGP të të cilëve e ka Nimbra, mund t’i lexojnë.
settings-openpgp-unreadable = Ai skedar nuk është çelës OpenPGP.
settings-openpgp-wrong-passphrase = Ai frazëkalim nuk e shkyç çelësin.
settings-openpgp-no-secret = Ky është një çelës publik. Importoni çelësin sekret për të nënshkruar dhe për të lexuar postë të enkriptuar.
settings-openpgp-not-for-address = Ky çelës është për një adresë tjetër nga ajo e kësaj llogarie.
settings-openpgp-unusable = Ky çelës ka skaduar, është revokuar ose nuk mund të përdoret.
settings-openpgp-keychain = Çelësi nuk mund të ruhej te { -secrets }.
settings-openpgp-not-created = Çelësi nuk mund të krijohej: { $error }
settings-openpgp-people = Çelësat OpenPGP të njerëzve
settings-openpgp-people-detail = Çelësat me të cilët Nimbra u enkripton postë njerëzve dhe u kontrollon nënshkrimet.
settings-openpgp-people-import-title = Importoni një çelës publik
settings-openpgp-people-empty = Ende pa çelësa
settings-openpgp-people-empty-detail = Nimbra shton një kur e importoni, e gjeni gjatë shkrimit, ose e shtoni nga një mesazh.
settings-openpgp-people-added =
    { $count ->
        [one] U shtua { $count } çelës.
       *[other] U shtuan { $count } çelësa.
    }
settings-openpgp-origin-imported = I importuar
settings-openpgp-origin-autocrypt = Nga posta e tyre
settings-openpgp-origin-wkd = Nga domeni i tyre
settings-openpgp-origin-keyserver = Nga keys.openpgp.org
settings-openpgp-origin-attached = I bashkëngjitur në një mesazh
settings-openpgp-origin-manual = I shtuar nga ju
settings-openpgp-trust-unverified = I paverifikuar
settings-openpgp-trust-verified = I verifikuar
settings-openpgp-trust-changed = I ndryshuar
settings-openpgp-verify = Verifiko…
settings-openpgp-verify-ask = Krahasojeni këtë shenjë gishti me { $address }
settings-openpgp-verify-detail = Kërkojini t’jua lexojë të vetën, ballë për ballë ose në telefonatë. Shënojeni si të verifikuar vetëm nëse përputhet çdo grup.
settings-openpgp-mark-verified = Shëno si të verifikuar
settings-openpgp-remove-key-ask = Të hiqet çelësi për { $address }?
settings-openpgp-remove-key-detail = Posta për { $address } nuk mund të enkriptohet derisa Nimbra të ketë sërish një çelës për të.
settings-attachment-reminder = Kujtues për bashkëngjitje
settings-attachment-reminder-detail = Para dërgimit, pyet kur mesazhi përmend një bashkëngjitje, por nuk ka asnjë.
settings-compose-in-window = Hapi mesazhet e reja dhe përgjigjet në një dritare të re
