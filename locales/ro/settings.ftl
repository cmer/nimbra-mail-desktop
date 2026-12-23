# Settings › General

settings-language = Limbă
settings-language-detail = Meniuri, setări și notificări. Sistem folosește limba setată pe { -device }.
settings-language-system = Sistem

# The sections, in the sidebar and as each page's title.
settings-tab-general = General
settings-tab-accounts = Conturi
settings-tab-appearance = Aspect
settings-tab-reading = Citire
settings-tab-composing = Compunere
settings-tab-notifications = Notificări
settings-tab-privacy = Confidențialitate și securitate
settings-tab-assistants = Asistenți MCP
settings-tab-shortcuts = Scurtături
settings-tab-about = Despre
settings-tab-diagnostics = Diagnosticare
settings-sections-a11y = Secțiunile setărilor

settings-cancel = Anulează

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Fără titlu
settings-address-name-placeholder = Ion Popescu
settings-always-bcc-placeholder = arhiva@example.com
settings-alias-name-placeholder = Nume
settings-search = Caută setări
settings-shortcuts-search = Caută scurtături

# Settings search results.
settings-search-empty = Nicio setare găsită

# Settings › Diagnostics

settings-diagnostics-detail = Un raport despre funcționarea Nimbra, util pentru o problemă precum un cont care nu termină de încărcat. Este creat pe acest computer și nu pleacă nicăieri până nu îl trimiteți sau copiați. Adresele, parolele și datele de conectare sunt ascunse și nu conține niciun e-mail.
settings-diagnostics-making = Se creează raportul…
settings-diagnostics-email = Trimite la asistență
# { $address } is support's email address.
settings-diagnostics-emailed = Un mesaj către { $address } este deschis în fereastra principală, cu raportul atașat. Adăugați ce s-a întâmplat, apoi trimiteți-l.
settings-diagnostics-copy = Copiază
settings-diagnostics-copied = Copiat. Lipiți-l într-un mesaj către { $address } sau într-un raport pe GitHub.
settings-diagnostics-log = Afișează fișierul jurnal
settings-diagnostics-refresh = Reîmprospătează
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Un raport despre funcționarea Nimbra, util pentru o problemă precum un cont care nu termină de încărcat. Este creat pe acest computer și nu pleacă nicăieri până nu îl trimiteți sau copiați.
settings-diagnostics-private = Adresele, parolele și datele de conectare sunt ascunse și nu conține niciun e-mail.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Raport creat
settings-diagnostics-mailbox = Căsuța afișată
settings-diagnostics-state-sample = E-mailuri exemplu
settings-diagnostics-state-signed-out = Deconectat
settings-diagnostics-state-signing-in = Se conectează
settings-diagnostics-state-loading = Se încarcă
settings-diagnostics-state-loaded = Încărcată
settings-diagnostics-state-failed = Eșuat
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Se așteaptă serverul, { $count } încercare
        [few] Se așteaptă serverul, { $count } încercări
       *[other] Se așteaptă serverul, { $count } de încercări
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Încă niciun cont
settings-diagnostics-shown = Afișat
settings-diagnostics-all-kept = Toate păstrate
settings-diagnostics-downloading = Se descarcă
settings-diagnostics-paused = Întrerupt
settings-diagnostics-stopped = Oprit
settings-diagnostics-not-started = Neînceput
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } conversație
        [few] { $count } conversații
       *[other] { $count } de conversații
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = până în { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Ultima eroare: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Așteaptă să fie trimise
settings-diagnostics-changes =
    { $n ->
        [one] { $count } modificare
        [few] { $count } modificări
       *[other] { $count } de modificări
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Oprit o dată
        [few] Oprit de { $count } ori la rând
       *[other] Oprit de { $count } de ori la rând
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Ultima încercare: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Jurnal
settings-diagnostics-lines =
    { $n ->
        [one] { $count } rând
        [few] { $count } rânduri
       *[other] { $count } de rânduri
    }
settings-diagnostics-no-log = Pe acest sistem nu există jurnal.
settings-diagnostics-log-empty = Jurnalul este gol.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Încadrează rândurile
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Golește jurnalul
settings-diagnostics-clear-title = Goliți jurnalul?
settings-diagnostics-clear-detail = Jurnalul Nimbra de pe acest computer este golit, iar rândurile noi încep de acum. Acțiunea nu poate fi anulată.
settings-diagnostics-clear-confirm = Golește
settings-diagnostics-clear-failed = Jurnalul nu a putut fi golit.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Expeditori blocați
settings-blocked-what = Mesajele lor merg direct la eticheta Blocați, marcate ca citite, fără notificări.
settings-blocked-how = Pentru a bloca pe cineva, deschideți un mesaj de la acea persoană și alegeți Blochează din meniul ⋯ al mesajului.
settings-blocked-none = Nimeni nu este blocat
settings-blocked-unblock = Deblochează
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Niciunul

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS nu a setat Nimbra ca aplicație de e-mail implicită. Încercați din nou peste câteva momente.
        [windows] Windows nu a setat Nimbra ca aplicație de e-mail implicită. Încercați din nou peste câteva momente.
       *[linux] Sistemul nu a setat Nimbra ca aplicație de e-mail implicită. Încercați din nou peste câteva momente.
    }

# The dialog before removing an account.
settings-sign-out = Deconectează
# { $email } is the account's address.
settings-sign-out-title = Vă deconectați de la { $email }?
settings-sign-out-detail = Nimbra se deconectează de la cont și îi șterge mesajele de pe acest { -device }. Mesajele de pe server și celelalte conturi rămân neschimbate.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Dezactivați contul
settings-account-turn-on = Activați contul
# The switch's tip when the account is the only one on.
settings-account-last-on = Cel puțin un cont rămâne activat

# Settings › General

settings-login = Deschide Nimbra la autentificare
settings-check-every = Verifică mesajele noi
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Salvează atașamentele în
settings-save-downloads = Descărcări
# The choice that picks a folder (before one is picked).
settings-save-other = Altul…
settings-save-ask = Întreabă de fiecare dată
# The button of the system's folder picker.
settings-save-choose = Alege
# { $folder } is the folder's name.
settings-save-ask-detail = Întreabă pentru fiecare fișier, pornind din { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Afișează Nimbra în bara de meniuri
       *[other] Păstrează Nimbra în zona de notificare
    }
settings-tray-detail =
    { $os ->
        [macos] Deschideți Nimbra, verificați mesajele noi sau ieșiți din pictograma sa din bara de meniuri.
       *[other] La închiderea ferestrei, Nimbra rămâne pornită în zona de notificare, verifică mesajele noi și vă anunță. Ieșiți din meniul pictogramei.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Desktopul nu are o zonă de notificare în care să rămână Nimbra, așa că închiderea ferestrei închide Nimbra.
settings-auto-update = Actualizează automat
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Caută o versiune nouă pe nimbra.me la câteva ore, o descarcă în fundal și vă cere să reporniți. Verificarea nu trimite nimic în afară de cerere.
        [windows] Caută o versiune nouă printre lansările Nimbra de pe GitHub la câteva ore, o descarcă în fundal și vă cere să reporniți. Verificarea nu trimite nimic în afară de cerere.
       *[linux] Caută o versiune nouă pe nimbra.me la câteva ore și v-o oferă. Sistemul o instalează din sursa de pachete Nimbra, apoi reporniți. Verificarea nu trimite nimic în afară de cerere.
    }
settings-mail-app = Aplicație de e-mail implicită
settings-mail-app-make-default = Setează ca implicită
settings-mail-app-windows = Deschide Setările Windows, unde alegeți Nimbra pentru e-mail.

# Settings › Accounts

settings-account-add = Adaugă un cont
settings-no-account = Încă niciun cont
settings-drag-to-reorder = Trageți pentru a reordona
# Tooltips of an account's photo.
settings-account-choose-picture = Alegeți o poză
settings-account-remove-picture = Elimină poza
settings-account-sign-in-again = Conectați-vă din nou
settings-account-sign-in-again-tip = Conectați-vă cu o parolă sau o cheie API nouă
# A Fastmail account's button, for a new API token.
settings-account-new-token = Token nou
settings-account-new-token-tip = Conectați-vă cu un token API nou
settings-account-photo-sign-in-tip = Pentru a afișa poza Microsoft
settings-account-photo-microsoft = Afișați poza Microsoft
settings-account-photo-microsoft-detail = Faceți clic mai sus pe Conectați-vă din nou, ca Microsoft să o partajeze. Până atunci, puteți alege o poză proprie.
settings-account-photo-google = Afișați poza Google
settings-account-photo-google-detail = Permiteți o dată accesul la profilul de bază în browser, cu același cont.
settings-account-photo-allow = Permite
settings-account-photo-letter = O literă în loc de poză?
settings-account-photo-letter-detail = Google oferă această imagine oricărei aplicații. Poza dvs. necesită People API activat în proiectul Google Cloud al Nimbra.
settings-account-photo-check-again = Verifică din nou
settings-account-photo-none = Google nu are o poză pentru acest cont
settings-account-photo-none-detail = Dacă ați setat una, administratorul Workspace poate să o ascundă de aplicații.

# Settings › Appearance

settings-theme = Temă
settings-theme-system = Sistem
settings-theme-light = Luminoasă
settings-theme-dark = Întunecată
settings-colors = Culori
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Personalizat
settings-custom-start = Pornește de la
settings-custom-start-detail = Copiază culorile deschise și închise ale unui set, ca să le schimbi de acolo
settings-custom-start-pick = Alege…
settings-custom-editing = Editezi
settings-custom-editing-detail = Tema deschisă și cea închisă au fiecare culorile lor
settings-custom-background = Fundal
settings-custom-text = Text
settings-custom-sidebar = Bară laterală
settings-custom-sidebar-text = Textul barei laterale
settings-custom-icons = Pictogramele barei laterale
settings-custom-icons-detail = Dosare și etichete fiecare în culoarea sa, sau toate în culoarea textului barei laterale
settings-custom-icons-color = Multicolor
settings-custom-icons-plain = O culoare
settings-custom-accent = Accent
settings-custom-gradient-end = Sfârșitul degradeului
settings-custom-alert = Ștergere și alerte
settings-custom-star = Stele și mementouri
settings-custom-done = Gata
settings-custom-hex-detail = O culoare hex, sau una dintre acestea
settings-custom-low-contrast = Unele texte pot fi greu de citit pe fundalul lor
settings-custom-send = Trimite
settings-interface-size = Mărimea interfeței
settings-interface-size-detail = Tot ce este în ferestrele Nimbra ({ -alt }{ -mod }+ și { -alt }{ -mod }−)
settings-follow-text-size = Urmează mărimea textului din sistem
settings-follow-text-size-detail = Mărimea interfeței crește odată cu mărimea textului aleasă în setările de accesibilitate ale sistemului
settings-text-size = Mărimea textului din e-mailuri
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Textul e-mailurilor: { $size } ({ -mod }+ și { -mod }−)
settings-contrast = Contrast
settings-contrast-detail = Mărit desenează textul și marginile mai puternic. Sistem urmează setările de accesibilitate ale sistemului.
settings-contrast-system = Sistem
settings-contrast-increased = Mărit
settings-scrollbars = Afișează barele de derulare
settings-scrollbars-detail = O bară lângă fiecare listă și e-mail care se derulează, ca să vezi unde ești și s-o tragi.
settings-app-icon = Pictograma aplicației
settings-inbox-type = Tip de inbox
settings-inbox-default = Implicit
settings-inbox-starred-first = Întâi cele cu stea
settings-reading-pane = Panou de citire
settings-pane-right = În dreapta listei
settings-pane-no-split = Fără împărțire
settings-density = Densitate
settings-density-default = Implicită
settings-density-comfortable = Aerisită
settings-density-compact = Compactă
settings-separation = Între mesaje
settings-separation-none = Nimic
settings-separation-lines = Linii
settings-separation-stripes = Dungi
settings-subject-own-line = Subiectul pe un rând separat
settings-subject-own-line-detail = În lista de mesaje, începutul e-mailului apare sub subiect.
settings-two-line-preview = Previzualizare pe două rânduri
settings-two-line-preview-detail = Sub subiect, începutul e-mailului ocupă două rânduri, în înălțimea unuia.
settings-unread-stand-out = Evidențiază e-mailurile necitite
settings-unread-stand-out-detail = E-mailurile necitite îngroșate, cele citite mai discrete.
settings-account-colors = Culorile conturilor
settings-account-colors-detail = Într-o listă cu mai multe conturi, precum Toate inboxurile, o bară subțire în stânga fiecărui e-mail arată culoarea contului său.
settings-inbox-zero = Inbox zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Soare și lună
settings-inbox-zero-classic = Clasic
settings-row-buttons = Butoane pe o conversație, până la patru
settings-row-button-done = Marchează ca terminat
settings-row-button-snooze = Amână
settings-row-button-remind = Amintește-mi dacă nu primesc răspuns
settings-row-button-read = Marchează ca citit sau necitit
settings-row-button-star = Marchează cu stea
settings-row-button-trash = Mută în coșul de gunoi
settings-row-button-spam = Raportează spam
settings-newest-first = Cel mai nou mesaj primul
settings-newest-first-detail = Conversațiile se deschid cu ultimul mesaj sus.
settings-conversations = Grupează mesajele în conversații
settings-conversations-detail = Răspunsurile stau împreună pe un rând. Dezactivat, lista arată fiecare e-mail separat.
settings-pictures = Poze de profil

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Mic
settings-text-size-default = Implicit
settings-text-size-medium = Mediu
settings-text-size-large = Mare
settings-text-size-extra-large = Foarte mare
settings-text-size-huge = Uriaș
settings-text-size-largest = Maxim
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Mărimea textului: { $size }
settings-text-size-back-to-default = Înapoi la implicit

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automată
settings-app-icon-nimbra-light = Nimbra luminoasă
settings-app-icon-nimbra-dark = Nimbra întunecată
settings-app-icon-daybreak = Zori
settings-app-icon-borealis = Aurora
settings-app-icon-ember = Jar
settings-app-icon-tide = Maree
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Hârtie
settings-app-icon-full-moon = Lună plină
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spectru
settings-app-icon-luxe = Lux
settings-app-icon-blue-moon = Lună albastră
settings-app-icon-lunar-tide = Maree lunară
settings-app-icon-starlight = Lumina stelelor
settings-app-icon-detail = Afișată în { -dock }, chiar și când Nimbra este închisă.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Contacte
settings-apple-contacts = Contacte Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Încearcă din nou
settings-contacts-allow = Permite accesul
settings-contacts-open-settings = Deschide Configurări sistem
settings-encrypted-dns = DNS criptat
settings-encrypted-dns-detail = Căutările de poze merg la 1.1.1.1 prin HTTPS.

# Settings › Reading

settings-mark-read = Marchează ca citit
settings-mark-read-opened = La deschidere
settings-mark-read-after =
    { $n ->
        [one] După { $n } secundă
        [few] După { $n } secunde
       *[other] După { $n } de secunde
    }
settings-mark-read-manually = Manual
settings-space-next-unread = Spațiul deschide următorul necitit
settings-space-next-unread-detail = La sfârșitul unui mesaj, tasta spațiu trece la următoarea conversație necitită.
settings-original = Afișează formatarea originală
settings-original-detail = Apăsați ⇧V pentru a comuta un singur mesaj.
settings-images = Încarcă imaginile externe
settings-images-detail = Imaginile le pot spune expeditorilor că le-ați deschis mesajul.
settings-images-from = Încarcă mereu imaginile de la
settings-images-from-what = Imaginile lor externe se încarcă chiar și când imaginile sunt dezactivate, dacă mesajul dovedește că vine de la ei.
settings-images-from-how = Pentru a adăuga un expeditor sau un domeniu, alegeți „Mereu de la” sub „Încarcă imaginile” într-unul dintre mesajele lor.
settings-images-from-none = Nimeni încă
settings-images-from-remove = Elimină
settings-reader-images = Afișează imaginile în vizualizarea cititor
settings-reader-images-detail = Dezactivați pentru o lectură fără distrageri. Puteți afișa în continuare imaginile unui e-mail.
settings-dark-emails = Întunecă e-mailurile în tema întunecată
settings-dark-emails-detail = Imaginile își păstrează culorile.

# Settings › Composing

settings-undo-send = Anulare trimitere
settings-undo-send-off = Dezactivat
settings-quote = Include originalul în răspunsuri
settings-done-after-answer = Marchează ca finalizat după răspuns sau redirecționare
settings-done-after-answer-detail = După trimitere, conversația iese din Inbox, ca la Finalizat.
settings-send-from = Trimite mesajele noi de la
settings-send-from-detail = Folosit în Toate inboxurile și pentru linkurile din alte aplicații. Într-un singur cont se folosește adresa acestuia.

# Settings › Composing › Addresses

settings-addresses = Adrese
settings-addresses-no-account = Adăugați un cont pentru a trimite de la celelalte adrese ale lui.
settings-addresses-account = Cont
settings-addresses-account-gmail = Adresele de la care poate trimite acest cont, așa cum le listează Gmail.
settings-addresses-account-jmap = Adresele de la care poate trimite acest cont, așa cum le listează serverul lui, plus cele adăugate de dvs.
settings-addresses-account-other = Alte adrese de la care trimite acest cont. Un răspuns pleacă de la adresa la care a fost trimis mesajul.
settings-addresses-name = Numele dvs.
settings-addresses-name-detail = E-mailurile de la această adresă pleacă cu el, ca în „Ion Popescu <ion@popescu.ro>”. Lăsați câmpul gol pentru a trimite doar adresa.
settings-always-bcc = Întotdeauna Bcc
settings-always-bcc-detail = Fiecare mesaj trimis de acest cont, inclusiv răspunsurile și redirecționările, merge și la aceste adrese ca Bcc. Despărțiți-le prin virgule. Scoateți una dintr-un mesaj din câmpul Bcc.
# { $address } is where replies go.
settings-addresses-reply-to = Răspunsurile merg la { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Din Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Prin { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Din { $server }
settings-addresses-gmail-default = Mesajele noi pornesc de la ea, ca în Gmail.
settings-addresses-remove = Elimină adresa
settings-addresses-unaligned = Gmail o trimite de pe propriile servere, așa că unii destinatari o pot trata ca spam. În Gmail, trimiteți-o prin serverul ei SMTP sau adăugați Gmail în SPF și DKIM pentru domeniul ei.
settings-addresses-add-gmail = Adaugă o adresă
settings-addresses-add-gmail-detail = Gmail verifică mai întâi că este a dvs. Nimbra o preia când este gata.
settings-addresses-open-gmail = Deschide setările Gmail
settings-addresses-add = Adaugă
# Under the card of addresses.
settings-addresses-caption-gmail = Acestea vin din Trimiteți e-mailul ca din Gmail și rămân sincronizate. Gmail trimite de la o adresă doar după ce a fost confirmată acolo.
settings-addresses-caption-jmap = Adăugați mai întâi adresa ca identitate în setările furnizorului. Nimbra o preia când este gata și trimite de la o adresă scrisă de mână doar dacă o acoperă o identitate.
settings-addresses-caption-other = Configurați mai întâi adresa la furnizorul de e-mail. Nimbra trimite de la ea prin serverul acestui cont, iar un server care nu o cunoaște poate refuza mesajul sau îl poate trimite de la adresa dvs.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Aceasta nu este o adresă de e-mail.
settings-addresses-own-address = Aceasta este chiar adresa contului.
settings-addresses-already-there = Adresa există deja.

# Settings › Composing › Signatures

settings-signatures = Semnături
settings-signatures-by-address = Semnături după adresă
settings-signature-gmail-own = Gmail are o semnătură pentru această adresă. Folosiți-o ca implicită pentru cont.
settings-signature-use-gmail = Folosește-o pe cea din Gmail
settings-signature-use-gmail-tip = Adaugă semnătura pe care o are Gmail pentru această adresă
settings-signature-account-default = Implicită pentru cont
settings-signature-none = Fără semnătură
settings-signatures-no-account = Adăugați un cont pentru a-i da semnături.
settings-signatures-account = Fiecare cont are semnăturile lui, plus cele comune tuturor.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Un cont poate avea { $n } semnături.
settings-signature-new = Semnătură nouă
settings-signature-sent-with = Trimis cu Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Implicită
settings-signature-make-default = Setează ca implicită
settings-signature-none-detail-empty = Mesajele din acest cont nu au semnătură. Creați una cu Semnătură nouă.
settings-signature-none-detail = Mesajele din acest cont încep fără semnătură. Alegeți una în fereastra de compunere oricând doriți.
settings-signature-shared = Folosește în toate conturile
settings-signature-shared-detail = Aceeași semnătură în toate conturile. O modificare aici apare în fiecare.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nume
settings-signature-delete = Șterge semnătura
# The editor's three forms.
settings-signature-text = Text
settings-signature-html = HTML
settings-signature-preview = Previzualizare
settings-signature-mode-a11y = Formatul semnăturii
settings-signature-text-hint = Formatată ca un mesaj: { -mod }B, { -mod }I, { -mod }U și { -mod }K pentru linkuri.
settings-signature-html-hint = Scripturile, formularele și linkurile nesigure sunt eliminate la salvare.
settings-signature-preview-hint = Imaginile sunt păstrate pe acest { -device }.
settings-signature-refresh-images = Reîmprospătează imaginile
settings-signature-ai-tip = Creează cu ajutorul la scriere
settings-signature-ai-placeholder = Descrie-ți semnătura: nume, funcție, telefon, linkuri…
settings-signature-ai-change = Cere o schimbare: mai mică, un link, două coloane…
settings-signature-ai-hint = Spune ce trebuie să conțină: numele, funcția, compania, telefonul, site-ul și culorile. Pentru un logo, dă-i adresa https://. Fiecare răspuns înlocuiește semnătura, iar Anulează o readuce pe cea de dinainte.
settings-signature-ai-go = Creează
settings-signature-ai-stop = Oprește
settings-signature-ai-writing = Se scrie semnătura…
settings-signature-ai-notice = Aceasta trimite ce ceri, și semnătura pe care o ai, către { $provider }, conform termenilor săi. Vei fi întrebat o singură dată.
settings-signature-ai-undo = Anulează
settings-signature-ai-undo-tip = Înapoi la semnătura de dinainte ca ajutorul la scriere să o schimbe
settings-signature-html-only = Această semnătură conține HTML pe care editorul de text nu îl poate păstra. Editați-o în HTML.
settings-signature-edit-html = Editează în HTML
settings-signature-empty = Această semnătură este goală.
settings-signature-placeholder = Scrieți semnătura…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Imagine
settings-signature-picture-detail = Un logo sau o fotografie: PNG, JPEG, GIF sau WebP. Este inclusă în fiecare mesaj, nu ca atașament. Se inserează la cursor: trageți-o pentru a o muta și faceți clic pe ea pentru a-i schimba dimensiunea.
settings-signature-picture-add = Adaugă imagine…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Se adaugă…
# The Open dialog's button.
settings-signature-picture-prompt = Alege
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Fișierul nu a putut fi citit.
settings-signature-picture-too-large = Fișierul depășește 10 MB. Alegeți unul mai mic.
settings-signature-picture-not-picture = Nimbra nu poate folosi acest fișier. Alegeți o imagine PNG, JPEG, GIF sau WebP.
settings-signature-picture-too-detailed = Imaginea are prea multe detalii pentru o semnătură. Un logo mai simplu funcționează cel mai bine.
settings-signature-picture-not-saved = Imaginea nu a putut fi salvată pe acest { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Ștergeți „{ $name }”?
settings-signature-delete-shared = Este comună, deci toate conturile o pierd. Mesajele deja trimise și ciornele o păstrează așa cum este.
settings-signature-delete-detail = Mesajele noi nu o mai pot folosi. Mesajele deja trimise și ciornele o păstrează așa cum este.
settings-signature-delete-confirm = Șterge

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Taste ca în
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] O scurtătură modificată față de { $preset }
        [few] { $n } scurtături modificate față de { $preset }
       *[other] { $n } de scurtături modificate față de { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Resetați toate scurtăturile?
settings-shortcuts-reset-confirm = Resetează
settings-shortcuts-reset-own =
    { $n ->
        [one] Singura scurtătură modificată revine la tastele ei.
        [few] Cele { $n } scurtături modificate revin la tastele lor.
       *[other] Cele { $n } de scurtături modificate revin la tastele lor.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Singura scurtătură modificată revine la tastele din { $preset }.
        [few] Cele { $n } scurtături modificate revin la tastele din { $preset }.
       *[other] Cele { $n } de scurtături modificate revin la tastele din { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Folosiți scurtăturile din { $preset }?
settings-shortcuts-preset-confirm = Folosește { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Și singura scurtătură modificată primește tastele din { $preset }.
        [few] Și cele { $n } scurtături modificate primesc tastele din { $preset }.
       *[other] Și cele { $n } de scurtături modificate primesc tastele din { $preset }.
    }

# Settings › Notifications

settings-notify = Notifică-mă despre mesajele noi
settings-mute-new-mail = Dezactivează notificările pentru mesaje noi
settings-mute-spaces = Spații fără sunet
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Dezactivat pentru Nimbra în { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Trimite test
settings-notification-testing = Se așteaptă sistemul…
settings-notification-failed = Nu s-a putut trimite o notificare. Verifică configurările sistemului.
settings-guide-ask = Permite alertele pentru mesaje noi
settings-guide-ask-detail = { -device } te va întreba dacă Nimbra îți poate trimite notificări.
settings-guide-allow = Cere permisiunea
settings-guide-prompt = Se așteaptă permisiunea
settings-guide-prompt-detail = Alege „Permite” în solicitarea { -os }.
settings-guide-checking = Se verifică configurările notificărilor…
settings-guide-bundle = Deschide Nimbra.app pentru a configura notificările.
settings-guide-unavailable = Nu s-a putut accesa configurarea notificărilor
settings-guide-manual = Deschide Configurări sistem › Notificări › Nimbra, apoi revino aici.
settings-guide-blocked = Notificările Nimbra sunt dezactivate pe acest { -device }
settings-guide-still-blocked = Notificările sunt încă dezactivate în Configurări sistem
settings-guide-still-quiet = Bannerele sunt încă dezactivate în Configurări sistem
settings-guide-allow-detail = În Configurări sistem › Notificări › Nimbra, activează „Permite notificările”. Revino aici pentru test.
settings-guide-quiet = Bannerele sunt dezactivate
settings-guide-banner-detail = În Configurări sistem › Notificări › Nimbra, alege „Bannere” sau „Alerte”. Revino aici pentru test.
settings-guide-open = Deschide Configurări sistem
settings-guide-check = Verifică din nou
settings-guide-ready = Notificările sunt permise
settings-guide-sample = Aceasta este o notificare de test de la Nimbra.
settings-guide-test-detail = Trimite un banner de test fără să folosești mesajele tale.
settings-guide-confirm = Ai văzut bannerul de test?
settings-guide-seen = Da, l-am văzut
settings-guide-not-seen = Nu
settings-guide-done = Notificările funcționează
settings-guide-missing = Verifică Concentrarea și bannerele
settings-guide-focus = În Centrul de control, verifică dacă o concentrare reduce la tăcere Nimbra. În Configurări sistem › Notificări › Nimbra, alege „Bannere” sau „Alerte”. Apoi încearcă din nou.
settings-notify-about = Notifică pentru
settings-notify-inbox = Inbox
settings-notify-all-folders = Toate dosarele
settings-notify-all-folders-detail = Inclusiv dosarele și etichetele proprii. Niciodată Spam, Coș de gunoi sau Trimise.
settings-sound = Redă un sunet
settings-sound-hear = Ascultă
settings-notification-pictures = Afișează pozele expeditorilor
settings-notification-buttons = Butoanele notificărilor
settings-badge = Insignă pe pictograma aplicației
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Afișează numărul necitite în bara de meniuri
settings-menu-bar-count-off = Activează Afișează Nimbra în bara de meniuri, în General, ca să-l folosești.
settings-badge-counts = Numărul din insignă
settings-badge-spaces = Spații în insignă

# Settings › Privacy & Security

settings-mail-here = E-mailuri pe acest { -device }
settings-keep-mail = Păstrează e-mailurile pe acest { -device } timp de
settings-keep-mail-every = Pentru toate conturile. Un cont poate avea propria alegere pe pagina sa, în Conturi.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } săptămână
        [few] { $n } săptămâni
       *[other] { $n } de săptămâni
    }
settings-keep-months =
    { $n ->
        [one] { $n } lună
        [few] { $n } luni
       *[other] { $n } de luni
    }
settings-keep-years =
    { $n ->
        [one] { $n } an
        [few] { $n } ani
       *[other] { $n } de ani
    }
settings-keep-everything = Tot
settings-clear = Șterge e-mailurile păstrate pe acest { -device }
settings-clear-detail = E-mailurile rămân pe server și se descarcă din nou la nevoie.
settings-clear-detail-contacts = E-mailurile rămân pe server și se descarcă din nou la nevoie. Ce păstrează Nimbra din Contacte Apple se șterge și el, iar Contacte Apple se dezactivează.
settings-clear-button = Șterge
# Privacy's Clear: every account's mail.
settings-clear-all-button = Șterge tot
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Clic din nou pentru ștergere
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Folosit pe acest { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } într-un cont
        [few] { $messages } în { $accounts } conturi
       *[other] { $messages } în { $accounts } de conturi
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } mesaj
        [few] { $count } mesaje
       *[other] { $count } de mesaje
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Acest cont · { $size }
settings-storage-other-accounts = Alte conturi · { $size }
settings-storage-other-apps = Alte aplicații · { $size }
settings-storage-free = Liber · { $free } din { $total }
settings-usage-counts = Statistici anonime de utilizare
settings-usage-counts-detail = Fiecare pornire trimite o singură numărare, cu versiunile aplicației și { -os }: fără ID, fără adresă, nimic despre e-mailuri. Ne spune câte persoane folosesc Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Criptate pe disc
settings-fact-encrypted-detail =
    { $os ->
        [macos] E-mailurile de pe acest { -device } sunt blocate cu o cheie păstrată doar în portchei.
        [windows] E-mailurile de pe acest { -device } sunt blocate cu o cheie păstrată doar în Managerul de acreditări Windows.
       *[linux] E-mailurile de pe acest { -device } sunt blocate cu o cheie păstrată doar în inelul de chei de autentificare.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Conectări în portchei
        [windows] Conectări în Managerul de acreditări
       *[linux] Conectări în inelul de chei
    }
settings-fact-sign-ins-detail = Parolele și datele de conectare nu sunt scrise niciodată într-un fișier.
settings-fact-scopes = Doar ce are nevoie
settings-fact-scopes-detail = Nimbra cere să citească, să organizeze și să trimită. Ștergerea definitivă se cere o dată.
settings-fact-safe = E-mailuri afișate în siguranță
settings-fact-safe-detail = Scripturile nu rulează niciodată, iar linkurile se deschid în browser. Imaginile externe, care le pot spune expeditorilor că le-ați deschis mesajul, sunt la alegerea dvs. în Setări › Citire.
settings-shortcuts-how = Faceți clic pe o scurtătură pentru a o schimba. Esc anulează.
settings-shortcuts-search-clear = Șterge
settings-shortcuts-no-match = Nicio scurtătură găsită
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nimic nu se numește „{ $query }”. Încercați alt cuvânt.
settings-shortcuts-reset-all = Resetează toate scurtăturile
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Apăsați o scurtătură
settings-shortcuts-no-key = Nicio tastă
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Resetează
settings-shortcuts-replace = Înlocuiește
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } și { $two }
settings-shortcuts-more = { $one }, { $two } și încă { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Tastele ei ({ $key }) sunt folosite acum de { $names }. Le luați înapoi?
settings-shortcuts-replace-question = { $key } este folosit de { $names }. Îl înlocuiți?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Folosiți aici o tastă cu ⌘ sau ⌃, ca să nu scrie niciodată în mesaj.
       *[other] Folosiți aici o tastă cu Ctrl, ca să nu scrie niciodată în mesaj.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } este { $name } și nu poate fi schimbat.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versiunea { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versiunea { $version } · { $status }
settings-about-restart = Repornește pentru actualizare
settings-about-update-now = Actualizează acum
settings-about-updating = Se actualizează…
settings-about-check = Caută actualizări
settings-about-checking = Se verifică…
settings-about-website = Vizitează site-ul
# Opens the newsletter question again.
settings-about-news = Primește noutăți Nimbra
settings-about-privacy = Confidențialitate
settings-about-terms = Termeni

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Poza de pe fișa unei persoane din contacte. Citită pe acest { -device } și nu este trimisă nicăieri.
settings-source-business = Logouri de companii
settings-source-business-detail = Logoul propriu al unei companii, doar pe e-mailurile care provin dovedit de la ea.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Poza setată de persoane pe Gravatar. Gravatar primește un hash al adresei lor, care poate fi asociat cu ea, și adresa dvs. IP.
settings-source-website = Pictograme de site-uri
settings-source-website-detail = Pictograma site-ului companiei expeditorului. Site-ul vede adresa dvs. IP.
settings-source-google = Pictograme Google
settings-source-google-detail = Aceeași pictogramă, așa cum o păstrează Google, pentru site-urile care refuză aplicațiile. Google vede domeniul expeditorului și adresa dvs. IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Imagine
settings-signature-image-alt = Imagine: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Editați contul
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nume
settings-account-nickname-detail = Apare în bara laterală în locul adresei. Nu este trimis niciodată.
settings-account-color = Culoare
settings-account-color-detail = Colorează selecția din bara laterală cât timp este afișat acest cont.
settings-account-avatar-color = Culoarea avatarului
settings-account-avatar-color-detail = În spatele inițialelor tale oriunde nu există o fotografie, inclusiv în e-mailurile tale.
settings-mailbox-behaviors = Comportamentul căsuțelor
settings-mailbox-behavior = Comportamentul căsuței
settings-mailbox-archive = Arhivă
settings-mailbox-trash = Coș de gunoi
settings-mailbox-spam = Spam
settings-mailbox-sent = Trimise
settings-mailbox-drafts = Ciorne
settings-mailbox-server = Implicit al serverului
settings-mailbox-default = { $name } (implicit)
settings-mailbox-all-mail = Toate mesajele
settings-mailbox-gmail-detail = Arhivarea poate adăuga și o etichetă. Gmail își păstrează propriile Coș, Spam, Trimise și Ciorne.
settings-mailbox-missing = Dosarul ales nu mai este pe server, așa că se folosește cel implicit.
settings-mailbox-emptied = Golirea șterge definitiv tot ce este în acest dosar.
settings-mailbox-trash-title = Folosiți „{ $folder }” ca Coș de gunoi?
settings-mailbox-spam-title = Folosiți „{ $folder }” ca Spam?
settings-mailbox-use-trash = Folosiți ca Coș de gunoi
settings-mailbox-use-spam = Folosiți ca Spam
# The group title above signing in again.
settings-account-sign-in = Conectare
settings-account-change-servers = Schimbați serverele
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Primire { $incoming }, trimitere { $outgoing }. Schimbați-le sau parola: Nimbra le verifică înainte de a le păstra.
settings-account-token-detail = Se conectează cu un token API de la Fastmail. Creați unul nou dacă cel vechi nu mai funcționează.
settings-account-password-detail = Se conectează cu parola sa sau cu o cheie API.
settings-account-sign-in-microsoft = Se conectează cu Microsoft, în browser.
settings-account-sign-in-google = Se conectează cu Google, în browser.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Cutii poștale partajate
settings-account-shared-detail = Cutiile poștale la care aveți Acces deplin în Microsoft 365, cum ar fi support@. Apar la Partajate în bara laterală.
settings-account-shared-add = Adaugă
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Se verifică…
settings-account-shared-remove = Elimină cutia poștală partajată
# The group title above the account's mail on this device.
settings-account-storage = Spațiu de stocare
settings-account-storage-here = Pe acest { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, începând din { $date }
settings-account-storage-nothing = Nimic păstrat încă
settings-account-clear = Șterge e-mailurile acestui cont
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Eliberează aproximativ { $size }. E-mailurile rămân pe server și se descarcă din nou la nevoie. Contul rămâne conectat.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Se încarcă…
settings-assistants-on = Permite asistenților să folosească Nimbra
settings-assistants-on-detail = Claude, Cursor și alte aplicații care vorbesc MCP pot accesa conturile pe care le permiteți mai jos. Nu se partajează nimic până nu alegeți nivelul unui cont.
settings-assistants-accounts = Conturi
settings-assistants-live = Folosesc Nimbra acum
settings-assistants-off = Dezactivat
settings-assistants-read = Citire
settings-assistants-triage = Triere
settings-assistants-drafts = Ciorne
settings-assistants-send = Trimitere
settings-assistants-off-detail = Asistenții nu pot vedea acest cont.
settings-assistants-read-detail = Asistenții pot căuta și citi e-mailurile și atașamentele lui.
settings-assistants-triage-detail = În plus, pot arhiva, muta la coș, marca cu stea sau etichetă și marca e-mailuri ca citite sau necitite.
settings-assistants-drafts-detail = În plus, pot scrie ciorne. Acestea sunt doar salvate în Ciorne.
settings-assistants-send-detail = În plus, pot cere trimiterea unei ciorne. Nimbra vă arată fiecare mesaj, care pleacă doar dacă spuneți da.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Fișiere pe acest { -device }
settings-assistants-files-label = Atașare la ciorne
settings-assistants-files-none = Nimic
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Alege dosarul…
settings-assistants-files-any = Orice fișier
settings-assistants-files-none-detail = Asistenții pot atașa doar fișiere din e-mailurile tale și fișiere text scrise de ei.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Fișierele din { $folder } și din dosarele din el.
settings-assistants-files-any-detail = Orice fișier pe care îl poți deschide, cu excepția fișierelor ascunse și a ceea ce sistemul și aplicațiile păstrează pentru ele.
settings-assistants-files-any-warning = Un asistent poate atașa la o ciornă orice fișier al tău, chiar și atunci când un e-mail îi cere asta. Verifică fiecare fișier înainte de trimitere.
# The button of the system's folder picker.
settings-assistants-files-choose = Permite
settings-assistants-connect-title = Conectați un asistent
settings-assistants-claude-code = Rulați o dată această comandă într-un terminal pentru a adăuga Nimbra în Claude Code.
settings-assistants-copy = Copiază
settings-assistants-copied = Copiat. Lipiți-l acolo unde vi-l cere asistentul.
settings-assistants-connect = Conectează
settings-assistants-disconnect = Deconectează
settings-assistants-connected = { $name } este conectat la Nimbra.
settings-assistants-not-connected = Adaugă Nimbra în setările { $name }.
settings-assistants-not-installed = { $name } nu este încă configurat pe acest computer.
settings-assistants-restart-app = Conectat. Reporniți aplicația pentru a vedea Nimbra în ea.
settings-assistants-removed = Deconectat.
settings-assistants-status-connected = Conectat
settings-assistants-status-ready = Neconectat
settings-assistants-status-missing = Neinstalat
settings-assistants-other = Altă aplicație
settings-assistants-other-detail = Pentru orice aplicație care rulează un server MCP local, dați-i această comandă.
settings-assistants-clients = Asistenți cărora le-ați răspuns
settings-assistants-allowed = Permis
settings-assistants-refused = Nepermis
settings-assistants-forget = Uită
settings-assistants-activity = Activitate recentă
settings-assistants-activity-all = Toată activitatea
settings-assistants-clear = Șterge activitatea
settings-assistants-clear-detail = Șterge evidența a ceea ce au făcut asistenții. Nu anulează nimic din ce au făcut.
settings-assistants-clear-button = Șterge
settings-assistants-clear-armed = Clic din nou pentru ștergere
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } a consultat conturile
settings-assistants-did-mailboxes = { $name } a listat căsuțele
settings-assistants-did-list = { $name } a listat conversațiile
settings-assistants-did-search = { $name } a căutat în e-mailuri
settings-assistants-did-read = { $name } a citit o conversație
settings-assistants-did-open = { $name } a văzut ce aveți deschis
settings-assistants-did-attachments = { $name } a consultat atașamentele
settings-assistants-did-change = { $name } a organizat conversații
settings-assistants-did-draft = { $name } a scris o ciornă
settings-assistants-did-edit-draft = { $name } a editat o ciornă
settings-assistants-did-delete-draft = { $name } a șters o ciornă
settings-assistants-did-send = { $name } a cerut trimiterea unei ciorne
settings-assistants-no-activity = Nimic încă.
settings-assistants-was-refused = Refuzat
settings-assistants-failed = Eșuat
settings-assistants-facts = Confidențialitate și siguranță
settings-assistants-fact-provider-title = E-mailurile ajung la furnizorul asistentului
settings-assistants-fact-provider = E-mailurile citite de un asistent sunt tratate conform termenilor acelui furnizor. Nimbra nu folosește niciodată e-mailurile dvs. pentru antrenare.
settings-assistants-fact-send-title = Aprobați fiecare mesaj
settings-assistants-fact-send = Nu se trimite nimic fără acordul dvs. în Nimbra, iar după aceea mai puteți anula câteva secunde.
settings-assistants-fact-never-title = Unele lucruri rămân interzise
settings-assistants-fact-never = Asistenții nu pot niciodată să șteargă definitiv e-mailuri, să schimbe filtre sau setări ori să vă vadă datele de conectare.
settings-assistants-fact-injection-title = E-mailurile pot conține instrucțiuni
settings-assistants-fact-injection = Un e-mail poate încerca să dea instrucțiuni unui asistent. Dați fiecărui cont doar nivelul de care are nevoie.
settings-sidebar = Bara laterală
settings-sidebar-inbox-stays = Cu un singur cont, acesta este drumul spre inbox, așa că rămâne.
settings-sidebar-hidden-row = Afișează un rând pentru căsuțele ascunse
settings-sidebar-hidden-row-detail = Încheie o secțiune cu „Ascunse: 4”, ca să le afișați pentru moment. Când este dezactivat, le reactivați de aici.
settings-smime = S/MIME
settings-smime-certificate = Certificat
settings-smime-certificate-detail = Semnați-vă mesajele și citiți mesajele criptate pentru dvs. Importați certificatul ca fișier .p12 sau .pfx.
settings-smime-import = Importă…
settings-smime-import-prompt = Importă
settings-smime-import-button = Importă
settings-smime-cancel = Anulează
settings-smime-password = Parola pentru { $file }
settings-smime-password-detail = Parola cu care a fost exportat fișierul. Nimbra păstrează certificatul în { -secrets }, niciodată fișierul sau parola lui.
settings-smime-password-placeholder = Parolă
settings-smime-issued = Emis de { $issuer }, valabil până la { $date }
settings-smime-remove = Elimină
settings-smime-remove-ask = Eliminați certificatul pentru { $address }?
settings-smime-remove-detail = Mesajele criptate pentru el nu se vor deschide pe acest { -device } până nu îl importați din nou.
settings-smime-sign = Semnează mesajele noi
settings-smime-sign-detail = Destinatarii pot vedea că mesajul este de la dvs. și nu s-a schimbat.
settings-smime-encrypt = Criptează mesajele noi
settings-smime-encrypt-detail = Doar destinatarii cu certificat le pot citi. Nimbra are certificatul unui destinatar după ce acesta vă trimite un mesaj semnat.
settings-smime-unreadable = Fișierul nu a putut fi citit.
settings-smime-wrong-password = Parola nu deschide fișierul.
settings-smime-no-key = Fișierul are un certificat, dar nu și o cheie privată. Exportați-l din nou împreună cu cheia.
settings-smime-not-for-mail = Acest certificat nu este pentru semnarea sau criptarea e-mailurilor.
settings-smime-not-for-address = Acest certificat este pentru altă adresă decât cea a acestui cont.
settings-smime-expired = Acest certificat a expirat.
settings-smime-keychain = Certificatul nu a putut fi salvat în { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Cheie
settings-openpgp-key-detail = Semnați-vă mesajele și citiți mesajele criptate pentru dvs. Creați o cheie sau importați-o pe a dvs. ca fișier .asc, .gpg sau .key.
settings-openpgp-create = Creează cheie
settings-openpgp-creating = Se creează…
settings-openpgp-import = Importă…
settings-openpgp-import-prompt = Importă
settings-openpgp-import-button = Importă
settings-openpgp-cancel = Anulează
settings-openpgp-passphrase = Fraza de acces pentru { $file }
settings-openpgp-passphrase-detail = Această cheie este protejată cu o frază de acces. Nimbra o cere o singură dată și păstrează cheia în { -secrets }, niciodată fișierul sau fraza lui de acces.
settings-openpgp-passphrase-placeholder = Frază de acces
settings-openpgp-fingerprint = Amprentă { $fingerprint }
settings-openpgp-details = { $algorithm }, creată la { $created }
settings-openpgp-details-expires = { $algorithm }, creată la { $created }, expiră la { $expires }
settings-openpgp-public = Cheie publică
settings-openpgp-public-detail = Partajați-o ca alții să vă poată trimite mesaje criptate și să vă poată verifica semnătura.
settings-openpgp-export = Exportă…
settings-openpgp-backup = Fă o copie de rezervă a cheii secrete
settings-openpgp-backup-detail = Oricine are acest fișier poate citi mesajele criptate pentru dvs. și poate semna în numele dvs. Păstrați-l într-un loc sigur.
settings-openpgp-backup-button = Copie de rezervă…
settings-openpgp-backup-passphrase = Fraza de acces pentru copia de rezervă
settings-openpgp-backup-passphrase-detail = Protejează fișierul. Veți avea nevoie de ea ca să importați din nou cheia. Lăsați câmpul gol ca să salvați cheia fără frază de acces.
settings-openpgp-backup-file = secret
settings-openpgp-save = Salvează…
settings-openpgp-saved = S-a salvat { $name }.
settings-openpgp-not-saved = Fișierul nu a putut fi salvat: { $error }
settings-openpgp-remove = Elimină
settings-openpgp-remove-ask = Eliminați cheia OpenPGP pentru { $address }?
settings-openpgp-remove-detail = Mesajele criptate pentru ea nu se vor deschide pe acest { -device } până nu o importați din nou. Faceți mai întâi o copie de rezervă dacă aceasta este singura ei copie.
settings-openpgp-scheme = Mesajele noi folosesc
settings-openpgp-scheme-detail = Acest cont are un certificat S/MIME și o cheie OpenPGP. Alegeți cu care se semnează și se criptează mesajele noi.
settings-openpgp-sign = Semnează mesajele noi cu OpenPGP
settings-openpgp-sign-detail = Destinatarii pot vedea că mesajul este de la dvs. și nu s-a schimbat.
settings-openpgp-encrypt = Criptează mesajele noi cu OpenPGP
settings-openpgp-encrypt-detail = Doar destinatarii a căror cheie OpenPGP o are Nimbra le pot citi.
settings-openpgp-unreadable = Fișierul nu este o cheie OpenPGP.
settings-openpgp-wrong-passphrase = Fraza de acces nu deblochează cheia.
settings-openpgp-no-secret = Aceasta este o cheie publică. Importați cheia secretă ca să semnați și să citiți mesaje criptate.
settings-openpgp-not-for-address = Această cheie este pentru altă adresă decât cea a acestui cont.
settings-openpgp-unusable = Această cheie a expirat, a fost revocată sau nu poate fi folosită.
settings-openpgp-keychain = Cheia nu a putut fi salvată în { -secrets }.
settings-openpgp-not-created = Cheia nu a putut fi creată: { $error }
settings-openpgp-people = Cheile OpenPGP ale altor persoane
settings-openpgp-people-detail = Cheile cu care Nimbra criptează mesajele către alte persoane și le verifică semnăturile.
settings-openpgp-people-import-title = Importați o cheie publică
settings-openpgp-people-empty = Nicio cheie încă
settings-openpgp-people-empty-detail = Nimbra adaugă una când o importați, o găsiți în timp ce scrieți sau o adăugați dintr-un mesaj.
settings-openpgp-people-added =
    { $count ->
        [one] S-a adăugat { $count } cheie.
        [few] S-au adăugat { $count } chei.
       *[other] S-au adăugat { $count } de chei.
    }
settings-openpgp-origin-imported = Importată
settings-openpgp-origin-autocrypt = Din mesajele lor
settings-openpgp-origin-wkd = De pe domeniul lor
settings-openpgp-origin-keyserver = De pe keys.openpgp.org
settings-openpgp-origin-attached = Atașată la un mesaj
settings-openpgp-origin-manual = Adăugată de dvs.
settings-openpgp-trust-unverified = Neverificată
settings-openpgp-trust-verified = Verificată
settings-openpgp-trust-changed = Schimbată
settings-openpgp-verify = Verifică…
settings-openpgp-verify-ask = Comparați această amprentă cu { $address }
settings-openpgp-verify-detail = Rugați persoana să vi-o citească pe a sa, în persoană sau la telefon. Marcați-o ca verificată doar dacă fiecare grup se potrivește.
settings-openpgp-mark-verified = Marchează ca verificată
settings-openpgp-remove-key-ask = Eliminați cheia pentru { $address }?
settings-openpgp-remove-key-detail = Mesajele către { $address } nu pot fi criptate până când Nimbra nu are din nou o cheie pentru această adresă.
settings-attachment-reminder = Memento pentru atașamente
settings-attachment-reminder-detail = Înainte de trimitere, întreabă când mesajul pomenește un atașament, dar nu are.
settings-compose-in-window = Deschide mesajele noi și răspunsurile într-o fereastră nouă
