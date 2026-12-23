# Settings › General

settings-language = Sprog
settings-language-detail = Menuer, indstillinger og meddelelser. System bruger det sprog, der er valgt på din { -device }.
settings-language-system = System

# The sections, in the sidebar and as each page's title.
settings-tab-general = Generelt
settings-tab-accounts = Konti
settings-tab-appearance = Udseende
settings-tab-reading = Læsning
settings-tab-composing = Skrivning
settings-tab-notifications = Notifikationer
settings-tab-privacy = Anonymitet og sikkerhed
settings-tab-assistants = Assistenter MCP
settings-tab-shortcuts = Genveje
settings-tab-about = Om
settings-tab-diagnostics = Diagnosticering
settings-sections-a11y = Indstillingernes sektioner

settings-cancel = Annuller

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Uden navn
settings-address-name-placeholder = Jens Hansen
settings-always-bcc-placeholder = arkiv@example.com
settings-alias-name-placeholder = Navn
settings-search = Søg i indstillinger
settings-shortcuts-search = Søg i genveje

# Settings search results.
settings-search-empty = Ingen matchende indstillinger

# Settings › Diagnostics

settings-diagnostics-detail = En rapport om, hvordan Nimbra har det, som kan hjælpe med et problem, f.eks. en konto, der ikke bliver færdig med at indlæse. Den laves på denne computer og sendes ingen steder hen, før du sender eller kopierer den. Adresser, adgangskoder og logins er skjult, og ingen af dine mails er med.
settings-diagnostics-making = Laver rapporten…
settings-diagnostics-email = Send e-mail til support
# { $address } is support's email address.
settings-diagnostics-emailed = En besked til { $address } er åben i hovedvinduet med rapporten vedhæftet. Skriv, hvad der skete, og send den.
settings-diagnostics-copy = Kopiér
settings-diagnostics-copied = Kopieret. Indsæt den i en besked til { $address } eller i en rapport på GitHub.
settings-diagnostics-log = Vis logfil
settings-diagnostics-refresh = Opdater
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = En rapport om, hvordan Nimbra har det, som kan hjælpe med et problem, f.eks. en konto, der ikke bliver færdig med at indlæse. Den laves på denne computer og sendes ingen steder hen, før du sender eller kopierer den.
settings-diagnostics-private = Adresser, adgangskoder og logins er skjult, og ingen af dine mails er med.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Rapport lavet
settings-diagnostics-mailbox = Viste postkasse
settings-diagnostics-state-sample = Eksempelmail
settings-diagnostics-state-signed-out = Logget ud
settings-diagnostics-state-signing-in = Logger ind
settings-diagnostics-state-loading = Indlæser
settings-diagnostics-state-loaded = Indlæst
settings-diagnostics-state-failed = Mislykkedes
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Venter på serveren, 1 forsøg
       *[other] Venter på serveren, { $count } forsøg
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Ingen konti endnu
settings-diagnostics-shown = Vist
settings-diagnostics-all-kept = Alt gemt
settings-diagnostics-downloading = Henter
settings-diagnostics-paused = Sat på pause
settings-diagnostics-stopped = Stoppet
settings-diagnostics-not-started = Ikke startet
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } samtale
       *[other] { $count } samtaler
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = tilbage til { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Seneste fejl: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Venter på at blive sendt
settings-diagnostics-changes =
    { $n ->
        [one] { $count } ændring
       *[other] { $count } ændringer
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Stoppet én gang
       *[other] Stoppet { $count } gange i træk
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Seneste forsøg: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Log
settings-diagnostics-lines =
    { $n ->
        [one] { $count } linje
       *[other] { $count } linjer
    }
settings-diagnostics-no-log = Der er ingen log på dette system.
settings-diagnostics-log-empty = Loggen er tom.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Ombryd linjer
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Ryd log
settings-diagnostics-clear-title = Ryd loggen?
settings-diagnostics-clear-detail = Nimbras log på denne computer tømmes, og nye linjer starter fra nu. Det kan ikke fortrydes.
settings-diagnostics-clear-confirm = Ryd
settings-diagnostics-clear-failed = Loggen kunne ikke ryddes.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Blokerede afsendere
settings-blocked-what = Deres mail går direkte til etiketten Blokeret, markeres som læst og giver aldrig notifikationer.
settings-blocked-how = For at blokere nogen skal du åbne deres besked og vælge Bloker i beskedens ⋯-menu.
settings-blocked-none = Ingen er blokeret
settings-blocked-unblock = Fjern blokering
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Ingen

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS gjorde ikke Nimbra til standardmailprogram. Prøv igen om et øjeblik.
        [windows] Windows gjorde ikke Nimbra til standardmailprogram. Prøv igen om et øjeblik.
       *[linux] Dit system gjorde ikke Nimbra til standardmailprogram. Prøv igen om et øjeblik.
    }

# The dialog before removing an account.
settings-sign-out = Log ud
# { $email } is the account's address.
settings-sign-out-title = Log ud af { $email }?
settings-sign-out-detail = Nimbra logger ud af kontoen og sletter dens mail fra denne { -device }. Dens mail på serveren og dine andre konti forbliver, som de er.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Slå konto fra
settings-account-turn-on = Slå konto til
# The switch's tip when the account is the only one on.
settings-account-last-on = Mindst én konto forbliver slået til

# Settings › General

settings-login = Åbn Nimbra ved login
settings-check-every = Tjek for ny mail
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } sek.
settings-minutes = { $n } min.
settings-save-to = Gem bilag i
settings-save-downloads = Overførsler
# The choice that picks a folder (before one is picked).
settings-save-other = Andet…
settings-save-ask = Spørg hver gang
# The button of the system's folder picker.
settings-save-choose = Vælg
# { $folder } is the folder's name.
settings-save-ask-detail = Spørger for hver fil og starter i { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Vis Nimbra på menulinjen
       *[other] Behold Nimbra i meddelelsesområdet
    }
settings-tray-detail =
    { $os ->
        [macos] Åbn Nimbra, tjek for ny mail eller slut fra symbolet på menulinjen.
       *[other] Når du lukker vinduet, kører Nimbra videre i meddelelsesområdet, tjekker for ny mail og giver dig besked. Slut fra symbolets menu.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Dit skrivebord har intet meddelelsesområde, som Nimbra kan blive i, så Nimbra afsluttes, når du lukker vinduet.
settings-auto-update = Opdater automatisk
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Tjekker nimbra.me for en ny version med få timers mellemrum, henter den i baggrunden og beder dig genstarte. Tjekket sender ikke andet end selve forespørgslen.
        [windows] Tjekker Nimbras udgivelser på GitHub for en ny version med få timers mellemrum, henter den i baggrunden og beder dig genstarte. Tjekket sender ikke andet end selve forespørgslen.
       *[linux] Tjekker nimbra.me for en ny version med få timers mellemrum og tilbyder den. Dit system installerer den fra Nimbras pakkekilde, og derefter genstarter du. Tjekket sender ikke andet end selve forespørgslen.
    }
settings-mail-app = Standardmailprogram
settings-mail-app-make-default = Gør til standard
settings-mail-app-windows = Åbner Indstillinger i Windows, hvor du vælger Nimbra til e-mail.

# Settings › Accounts

settings-account-add = Tilføj konto
settings-no-account = Ingen konto endnu
settings-drag-to-reorder = Træk for at ændre rækkefølge
# Tooltips of an account's photo.
settings-account-choose-picture = Vælg et billede
settings-account-remove-picture = Fjern billede
settings-account-sign-in-again = Log ind igen
settings-account-sign-in-again-tip = Log ind med en ny adgangskode eller API-nøgle
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nyt token
settings-account-new-token-tip = Log ind med et nyt API-token
settings-account-photo-sign-in-tip = For at vise dit Microsoft-billede
settings-account-photo-microsoft = Vis dit Microsoft-billede
settings-account-photo-microsoft-detail = Klik på Log ind igen ovenfor, så Microsoft deler det. Indtil da kan du vælge dit eget billede.
settings-account-photo-google = Vis dit Google-billede
settings-account-photo-google-detail = Giv adgang til din basisprofil én gang i din browser med den samme konto.
settings-account-photo-allow = Tillad
settings-account-photo-letter = Et bogstav i stedet for dit billede?
settings-account-photo-letter-detail = Google giver alle apps dette billede. Dit eget kræver, at People API er slået til i Nimbras Google Cloud-projekt.
settings-account-photo-check-again = Tjek igen
settings-account-photo-none = Google har intet billede til denne konto
settings-account-photo-none-detail = Hvis du har valgt et, holder din Workspace-administrator det måske væk fra apps.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = System
settings-theme-light = Lyst
settings-theme-dark = Mørkt
settings-colors = Farver
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Tilpasset
settings-custom-start = Start fra
settings-custom-start-detail = Kopierer et sæts lyse og mørke farver, så du kan ændre dem derfra
settings-custom-start-pick = Vælg…
settings-custom-editing = Redigerer
settings-custom-editing-detail = Det lyse og det mørke tema har hver deres farver
settings-custom-background = Baggrund
settings-custom-text = Tekst
settings-custom-sidebar = Sidepanel
settings-custom-sidebar-text = Sidepanelets tekst
settings-custom-icons = Ikoner i sidepanelet
settings-custom-icons-detail = Mapper og etiketter i hver deres farve, eller alle i sidepanelets tekstfarve
settings-custom-icons-color = Flerfarvet
settings-custom-icons-plain = Én farve
settings-custom-accent = Accent
settings-custom-gradient-end = Gradientens slutning
settings-custom-alert = Slet og advarsler
settings-custom-star = Stjerner og påmindelser
settings-custom-done = Færdig
settings-custom-hex-detail = En hex-farve, eller en af disse
settings-custom-low-contrast = Noget tekst kan være svær at læse på sin baggrund
settings-custom-send = Send
settings-interface-size = Størrelse på brugerflade
settings-interface-size-detail = Alt i Nimbras vinduer ({ -alt }{ -mod }+ og { -alt }{ -mod }−)
settings-follow-text-size = Følg systemets tekststørrelse
settings-follow-text-size-detail = Størrelse på brugerflade vokser med den tekststørrelse, der er valgt i systemets tilgængelighedsindstillinger
settings-text-size = Tekststørrelse i mail
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Teksten i dine mails: { $size } ({ -mod }+ og { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Øget tegner tekst og kanter kraftigere. System følger systemets tilgængelighedsindstillinger.
settings-contrast-system = System
settings-contrast-increased = Øget
settings-scrollbars = Vis rullepaneler
settings-scrollbars-detail = En bjælke ved hver liste og mail, der kan rulles, så du kan se, hvor du er, og trække for at flytte dig.
settings-app-icon = Appsymbol
settings-inbox-type = Indbakketype
settings-inbox-default = Standard
settings-inbox-starred-first = Stjernemarkerede først
settings-reading-pane = Læserude
settings-pane-right = Til højre for listen
settings-pane-no-split = Ingen opdeling
settings-density = Tæthed
settings-density-default = Standard
settings-density-comfortable = Luftig
settings-density-compact = Kompakt
settings-separation = Mellem beskeder
settings-separation-none = Ingenting
settings-separation-lines = Linjer
settings-separation-stripes = Striber
settings-subject-own-line = Emne på sin egen linje
settings-subject-own-line-detail = I beskedlisten står starten af mailen under emnet.
settings-two-line-preview = Forhåndsvisning på to linjer
settings-two-line-preview-detail = Under emnet fylder starten af mailen to linjer, i højden af én.
settings-unread-stand-out = Få ulæste mails til at skille sig ud
settings-unread-stand-out-detail = Ulæste mails med fed, læste mere afdæmpede.
settings-account-colors = Kontofarver
settings-account-colors-detail = I en liste med flere konti, som Alle indbakker, viser en smal bjælke til venstre for hver mail kontoens farve.
settings-inbox-zero = Tom indbakke
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol og måne
settings-inbox-zero-classic = Klassisk
settings-row-buttons = Knapper på en samtale, op til fire
settings-row-button-done = Markér som færdig
settings-row-button-snooze = Udsæt
settings-row-button-remind = Påmind mig, hvis der ikke kommer svar
settings-row-button-read = Markér som læst eller ulæst
settings-row-button-star = Stjernemarkér
settings-row-button-trash = Flyt til papirkurv
settings-row-button-spam = Rapportér spam
settings-newest-first = Nyeste besked først
settings-newest-first-detail = Samtaler åbner med den seneste besked øverst.
settings-conversations = Saml beskeder i samtaler
settings-conversations-detail = Svar står samlet i én række. Slået fra viser listen hver mail for sig.
settings-pictures = Profilbilleder

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Lille
settings-text-size-default = Standard
settings-text-size-medium = Mellem
settings-text-size-large = Stor
settings-text-size-extra-large = Ekstra stor
settings-text-size-huge = Kæmpe
settings-text-size-largest = Størst
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tekststørrelse: { $size }
settings-text-size-back-to-default = Tilbage til standard

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatisk
settings-app-icon-nimbra-light = Nimbra lys
settings-app-icon-nimbra-dark = Nimbra mørk
settings-app-icon-daybreak = Daggry
settings-app-icon-borealis = Borealis
settings-app-icon-ember = Glød
settings-app-icon-tide = Tidevand
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Papir
settings-app-icon-full-moon = Fuldmåne
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Blå måne
settings-app-icon-lunar-tide = Månetidevand
settings-app-icon-starlight = Stjernelys
settings-app-icon-detail = Vises i { -dock }, også når Nimbra er lukket.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakter
settings-apple-contacts = Apple Kontakter
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Prøv igen
settings-contacts-allow = Giv adgang
settings-contacts-open-settings = Åbn Systemindstillinger
settings-encrypted-dns = Krypteret DNS
settings-encrypted-dns-detail = Opslag af billeder går til 1.1.1.1 via HTTPS.

# Settings › Reading

settings-mark-read = Marker som læst
settings-mark-read-opened = Når den åbnes
settings-mark-read-after =
    { $n ->
        [one] Efter { $n } sekund
       *[other] Efter { $n } sekunder
    }
settings-mark-read-manually = Manuelt
settings-space-next-unread = Mellemrum åbner den næste ulæste
settings-space-next-unread-detail = I slutningen af en besked går mellemrum videre til den næste ulæste samtale.
settings-original = Vis original formatering
settings-original-detail = Tryk på ⇧V for at skifte for én besked.
settings-images = Indlæs eksterne billeder
settings-images-detail = Billeder kan fortælle afsendere, at du har åbnet deres mail.
settings-images-from = Indlæs altid billeder fra
settings-images-from-what = Deres eksterne billeder indlæses, selv når billeder er slået fra, hvis mailen beviser, at den kommer fra dem.
settings-images-from-how = Vælg “Altid fra” under “Indlæs billeder” i en af deres mails for at tilføje en afsender eller et domæne.
settings-images-from-none = Ingen endnu
settings-images-from-remove = Fjern
settings-reader-images = Vis billeder i læsevisning
settings-reader-images-detail = Slå fra for ren læsning. En mail med billeder kan stadig vise dem.
settings-dark-emails = Gør mails mørke i mørkt tema
settings-dark-emails-detail = Billeder beholder deres farver.

# Settings › Composing

settings-undo-send = Fortryd afsendelse
settings-undo-send-off = Fra
settings-quote = Medtag originalen i svar
settings-done-after-answer = Marker som færdig efter svar eller videresendelse
settings-done-after-answer-detail = Når den er sendt, forlader samtalen indbakken, som med Færdig.
settings-send-from = Send nye beskeder fra
settings-send-from-detail = Bruges i Alle indbakker og til links fra andre apps. På en enkelt konto bruges dens egen adresse.

# Settings › Composing › Addresses

settings-addresses = Adresser
settings-addresses-no-account = Tilføj en konto for at sende fra dens andre adresser.
settings-addresses-account = Konto
settings-addresses-account-gmail = De adresser, denne konto kan sende fra, som Gmail viser dem.
settings-addresses-account-jmap = De adresser, denne konto kan sende fra, som serveren viser dem, og dem, du tilføjer.
settings-addresses-account-other = Andre adresser, denne konto sender fra. Et svar sendes fra den adresse, beskeden blev sendt til.
settings-addresses-name = Dit navn
settings-addresses-name-detail = Mail fra denne adresse sendes med navnet, som i “Jens Hansen <jens@hansen.dk>”. Lad feltet være tomt for kun at sende adressen.
settings-always-bcc = Altid Bcc
settings-always-bcc-detail = Alle beskeder, denne konto sender, også svar og videresendelser, går til disse adresser som Bcc. Adskil dem med kommaer. Fjern en fra en besked i dens Bcc.
# { $address } is where replies go.
settings-addresses-reply-to = Svar går til { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Fra Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Fra { $server }
settings-addresses-gmail-default = Nye beskeder starter fra den, som i Gmail.
settings-addresses-remove = Fjern adresse
settings-addresses-unaligned = Gmail sender den fra sine egne servere, så nogle modtagere behandler den måske som spam. Send den i Gmail via dens egen SMTP-server, eller føj Gmail til domænets SPF og DKIM.
settings-addresses-add-gmail = Tilføj en adresse
settings-addresses-add-gmail-detail = Gmail tjekker først, at den er din. Nimbra henter den, når den er klar.
settings-addresses-open-gmail = Åbn Gmail-indstillinger
settings-addresses-add = Tilføj
# Under the card of addresses.
settings-addresses-caption-gmail = De kommer fra Send mail som i Gmail og holdes i takt med den. Gmail sender kun fra en adresse, når den er bekræftet der.
settings-addresses-caption-jmap = Tilføj først adressen som en identitet i din udbyders indstillinger. Nimbra henter den, når den er klar, og sender kun fra en indtastet adresse, når en identitet dækker den.
settings-addresses-caption-other = Sæt først adressen op hos din mailudbyder. Nimbra sender fra den via denne kontos server, og en server, der ikke kender den, afviser måske beskeden eller sender den fra din egen adresse.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Det er ikke en e-mailadresse.
settings-addresses-own-address = Det er kontoens egen adresse.
settings-addresses-already-there = Den adresse er der allerede.

# Settings › Composing › Signatures

settings-signatures = Signaturer
settings-signatures-by-address = Signaturer efter adresse
settings-signature-gmail-own = Gmail har en signatur til denne adresse. Brug den som kontoens standard.
settings-signature-use-gmail = Brug Gmails
settings-signature-use-gmail-tip = Tilføjer den signatur, Gmail har til denne adresse
settings-signature-account-default = Kontoens standard
settings-signature-none = Ingen signatur
settings-signatures-no-account = Tilføj en konto for at give den signaturer.
settings-signatures-account = Hver konto har sine signaturer og dem, der deles med alle.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = En konto kan have { $n } signaturer.
settings-signature-new = Ny signatur
settings-signature-sent-with = Sendt med Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Standard
settings-signature-make-default = Gør til standard
settings-signature-none-detail-empty = Beskeder fra denne konto har ingen signatur. Lav en med Ny signatur.
settings-signature-none-detail = Beskeder fra denne konto starter uden signatur. Vælg en i beskedvinduet, når du vil have en.
settings-signature-shared = Brug i alle konti
settings-signature-shared-detail = Den samme signatur i alle dine konti. En ændring her vises i dem alle.
# Over the signature's name field (shown in capitals).
settings-signature-name = Navn
settings-signature-delete = Slet signatur
# The editor's three forms.
settings-signature-text = Tekst
settings-signature-html = HTML
settings-signature-preview = Eksempel
settings-signature-mode-a11y = Signaturformat
settings-signature-text-hint = Formateres som en besked: { -mod }B, { -mod }I, { -mod }U og { -mod }K til links.
settings-signature-html-hint = Scripts, formularer og usikre links fjernes, når den gemmes.
settings-signature-preview-hint = Billeder gemmes på denne { -device }.
settings-signature-refresh-images = Opdater billeder
settings-signature-ai-tip = Lav den med skrivehjælp
settings-signature-ai-placeholder = Beskriv din signatur: navn, titel, telefon, links…
settings-signature-ai-change = Bed om en ændring: mindre, et link, to kolonner…
settings-signature-ai-hint = Sig, hvad den skal have: dit navn, titel, firma, telefon, websted og farver. Til et logo skal du angive dets https://-adresse. Hvert svar erstatter signaturen, og Fortryd henter den forrige tilbage.
settings-signature-ai-go = Lav
settings-signature-ai-stop = Stop
settings-signature-ai-writing = Skriver din signatur…
settings-signature-ai-notice = Dette sender det, du beder om, og din nuværende signatur, til { $provider } på deres vilkår. Du bliver kun spurgt én gang.
settings-signature-ai-undo = Fortryd
settings-signature-ai-undo-tip = Tilbage til signaturen fra før skrivehjælpen ændrede den
settings-signature-html-only = Denne signatur har HTML, som teksteditoren ikke kan bevare. Rediger den i HTML.
settings-signature-edit-html = Rediger i HTML
settings-signature-empty = Denne signatur er tom.
settings-signature-placeholder = Skriv din signatur…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Billede
settings-signature-picture-detail = Et logo eller foto: PNG, JPEG, GIF eller WebP. Det ligger i hver besked, ikke som bilag. Det sættes ind ved markøren: træk det for at flytte det, og klik på det for at ændre størrelsen.
settings-signature-picture-add = Tilføj billede…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Tilføjer…
# The Open dialog's button.
settings-signature-picture-prompt = Vælg
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Filen kunne ikke læses.
settings-signature-picture-too-large = Filen er over 10 MB. Vælg en mindre.
settings-signature-picture-not-picture = Nimbra kan ikke bruge den fil. Vælg et PNG-, JPEG-, GIF- eller WebP-billede.
settings-signature-picture-too-detailed = Billedet er for detaljeret til en signatur. Et enklere logo fungerer bedst.
settings-signature-picture-not-saved = Billedet kunne ikke gemmes på denne { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Slet “{ $name }”?
settings-signature-delete-shared = Den er delt, så alle konti mister den. Beskeder, der allerede er sendt, og kladder beholder den, som den er.
settings-signature-delete-detail = Nye beskeder kan ikke længere bruge den. Beskeder, der allerede er sendt, og kladder beholder den, som den er.
settings-signature-delete-confirm = Slet

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Taster som
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Én ændret i forhold til { $preset }
       *[other] { $n } ændret i forhold til { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Nulstil alle genveje?
settings-shortcuts-reset-confirm = Nulstil
settings-shortcuts-reset-own =
    { $n ->
        [one] Den ene genvej, du har ændret, får sine egne taster igen.
       *[other] De { $n } genveje, du har ændret, får deres egne taster igen.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Den ene genvej, du har ændret, får tasterne fra { $preset } igen.
       *[other] De { $n } genveje, du har ændret, får tasterne fra { $preset } igen.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Brug genvejene fra { $preset }?
settings-shortcuts-preset-confirm = Brug { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Den ene genvej, du har ændret, får også tasterne fra { $preset }.
       *[other] De { $n } genveje, du har ændret, får også tasterne fra { $preset }.
    }

# Settings › Notifications

settings-notify = Giv mig besked om ny mail
settings-mute-new-mail = Slå notifikationer om ny mail fra
settings-mute-spaces = Slå områder fra
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Slået fra for Nimbra i { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Send test
settings-notification-testing = Venter på systemet …
settings-notification-failed = Kunne ikke sende en notifikation. Tjek dine systemindstillinger.
settings-guide-ask = Tillad notifikationer om ny mail
settings-guide-ask-detail = Din { -device } spørger, om Nimbra må sende dig notifikationer.
settings-guide-allow = Bed om tilladelse
settings-guide-prompt = Venter på tilladelse
settings-guide-prompt-detail = Vælg “Tillad” i anmodningen fra { -os }.
settings-guide-checking = Tjekker notifikationsindstillinger …
settings-guide-bundle = Åbn Nimbra.app for at konfigurere notifikationer.
settings-guide-unavailable = Kunne ikke få adgang til notifikationsindstillingerne
settings-guide-manual = Åbn Systemindstillinger › Notifikationer › Nimbra, og vend derefter tilbage hertil.
settings-guide-blocked = Notifikationer er slået fra for Nimbra på denne { -device }
settings-guide-still-blocked = Notifikationer er stadig slået fra i Systemindstillinger
settings-guide-still-quiet = Bannere er stadig slået fra i Systemindstillinger
settings-guide-allow-detail = Slå “Tillad notifikationer” til i Systemindstillinger › Notifikationer › Nimbra. Vend tilbage hertil for at teste.
settings-guide-quiet = Bannere er slået fra
settings-guide-banner-detail = Vælg “Bannere” eller “Advarsler” i Systemindstillinger › Notifikationer › Nimbra. Vend tilbage hertil for at teste.
settings-guide-open = Åbn Systemindstillinger
settings-guide-check = Tjek igen
settings-guide-ready = Notifikationer er tilladt
settings-guide-sample = Dette er en testnotifikation fra Nimbra.
settings-guide-test-detail = Send et testbanner uden at bruge din mail.
settings-guide-confirm = Så du testbanneret?
settings-guide-seen = Ja, jeg så det
settings-guide-not-seen = Nej
settings-guide-done = Notifikationer virker
settings-guide-missing = Tjek Fokus og bannere
settings-guide-focus = Tjek i Kontrolcenter, om et fokus gør Nimbra lydløs. Vælg “Bannere” eller “Advarsler” i Systemindstillinger › Notifikationer › Nimbra. Prøv så igen.
settings-notify-about = Giv besked om
settings-notify-inbox = Indbakke
settings-notify-all-folders = Alle mapper
settings-notify-all-folders-detail = Også dine egne mapper og etiketter. Aldrig Spam, Papirkurv eller Sendt.
settings-sound = Afspil en lyd
settings-sound-hear = Lyt
settings-notification-pictures = Vis afsenderbilleder
settings-notification-buttons = Knapper i notifikationer
settings-badge = Kendetegn på appsymbol
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Vis antal ulæste på menulinjen
settings-menu-bar-count-off = Slå Vis Nimbra på menulinjen til under Generelt for at bruge det.
settings-badge-counts = Tæl i kendetegn
settings-badge-spaces = Områder i kendetegnet

# Settings › Privacy & Security

settings-mail-here = Mail på denne { -device }
settings-keep-mail = Gem mail på denne { -device } i
settings-keep-mail-every = For alle konti. En konto kan have sit eget valg på sin side under Konti.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } uge
       *[other] { $n } uger
    }
settings-keep-months =
    { $n ->
        [one] { $n } måned
       *[other] { $n } måneder
    }
settings-keep-years =
    { $n ->
        [one] { $n } år
       *[other] { $n } år
    }
settings-keep-everything = Alt
settings-clear = Ryd mail gemt på denne { -device }
settings-clear-detail = Din mail bliver på serveren og hentes igen efter behov.
settings-clear-detail-contacts = Din mail bliver på serveren og hentes igen efter behov. Det, Nimbra gemmer fra Apple Kontakter, slettes også, og Apple Kontakter slås fra.
settings-clear-button = Ryd
# Privacy's Clear: every account's mail.
settings-clear-all-button = Ryd alt
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Klik igen for at rydde
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Brugt på denne { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } på 1 konto
       *[other] { $messages } på { $accounts } konti
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } besked
       *[other] { $count } beskeder
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Denne konto · { $size }
settings-storage-other-accounts = Andre konti · { $size }
settings-storage-other-apps = Andre apps · { $size }
settings-storage-free = Ledigt · { $free } af { $total }
settings-usage-counts = Anonym brugstælling
settings-usage-counts-detail = Hver start sender én optælling med versionen af appen og { -os }: intet id, ingen adresse, intet om din mail. Den fortæller os, hvor mange der bruger Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Krypteret på disken
settings-fact-encrypted-detail =
    { $os ->
        [macos] Mail på denne { -device } er låst med en nøgle, der kun opbevares i din nøglering.
        [windows] Mail på denne { -device } er låst med en nøgle, der kun opbevares i Windows Legitimationsstyring.
       *[linux] Mail på denne { -device } er låst med en nøgle, der kun opbevares i din login-nøglering.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Logins i nøgleringen
        [windows] Logins i Legitimationsstyring
       *[linux] Logins i nøgleringen
    }
settings-fact-sign-ins-detail = Adgangskoder og logins skrives aldrig til en fil.
settings-fact-scopes = Kun det nødvendige
settings-fact-scopes-detail = Nimbra beder om at læse, organisere og sende. Permanent sletning spørger én gang.
settings-fact-safe = Mail vises sikkert
settings-fact-safe-detail = Scripts kører aldrig, og links åbner i din browser. Eksterne billeder, som kan fortælle afsendere, at du har åbnet deres mail, bestemmer du selv over i Indstillinger › Læsning.
settings-shortcuts-how = Klik på en genvej for at ændre den. Esc annullerer.
settings-shortcuts-search-clear = Ryd
settings-shortcuts-no-match = Ingen matchende genveje
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Intet hedder “{ $query }”. Prøv et andet ord.
settings-shortcuts-reset-all = Nulstil alle genveje
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Indtast en genvej
settings-shortcuts-no-key = Ingen tast
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Nulstil
settings-shortcuts-replace = Erstat
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } og { $two }
settings-shortcuts-more = { $one }, { $two } og { $n } mere
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Tasterne ({ $key }) bruges nu af { $names }. Vil du tage dem tilbage?
settings-shortcuts-replace-question = { $key } bruges af { $names }. Vil du erstatte den?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Brug en tast med ⌘ eller ⌃ her, så den aldrig skriver i din besked.
       *[other] Brug en tast med Ctrl her, så den aldrig skriver i din besked.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } er { $name } og kan ikke ændres.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Version { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Version { $version } · { $status }
settings-about-restart = Genstart for at opdatere
settings-about-update-now = Opdater nu
settings-about-updating = Opdaterer…
settings-about-check = Søg efter opdateringer
settings-about-checking = Søger…
settings-about-website = Besøg webstedet
# Opens the newsletter question again.
settings-about-news = Få nyt fra Nimbra
settings-about-privacy = Anonymitet
settings-about-terms = Vilkår

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Billedet på en persons kort i dine kontakter. Læses på denne { -device } og sendes aldrig nogen steder hen.
settings-source-business = Virksomhedslogoer
settings-source-business-detail = En virksomheds eget logo, kun på mail, der beviseligt kommer fra den.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Det billede, folk har valgt på Gravatar. Gravatar får en hash af deres adresse, som kan matches med den, og din IP-adresse.
settings-source-website = Webstedsikoner
settings-source-website-detail = Ikonet fra afsenderens firmawebsted. Det websted ser din IP-adresse.
settings-source-google = Google-ikoner
settings-source-google-detail = Det samme ikon, som Google gemmer det, til websteder, der afviser apps. Google ser afsenderens domæne og din IP-adresse.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Billede
settings-signature-image-alt = Billede: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Rediger konto
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Navn
settings-account-nickname-detail = Vises i sidebjælken i stedet for adressen. Sendes aldrig.
settings-account-color = Farve
settings-account-color-detail = Farver det valgte i sidebjælken, mens denne konto vises.
settings-account-avatar-color = Avatarfarve
settings-account-avatar-color-detail = Bag dine initialer overalt, hvor der ikke er et foto, også på din mail.
settings-mailbox-behaviors = Postkasseadfærd
settings-mailbox-behavior = Postkasseadfærd
settings-mailbox-archive = Arkiv
settings-mailbox-trash = Papirkurv
settings-mailbox-spam = Spam
settings-mailbox-sent = Sendt
settings-mailbox-drafts = Kladder
settings-mailbox-server = Serverens standard
settings-mailbox-default = { $name } (standard)
settings-mailbox-all-mail = Alle mails
settings-mailbox-gmail-detail = Arkivering kan også tilføje en etiket. Gmail beholder sin egen Papirkurv, Spam, Sendt og Kladder.
settings-mailbox-missing = Den valgte mappe findes ikke længere på serveren, så standarden bruges.
settings-mailbox-emptied = Tømning sletter alt i denne mappe for altid.
settings-mailbox-trash-title = Brug “{ $folder }” som Papirkurv?
settings-mailbox-spam-title = Brug “{ $folder }” som Spam?
settings-mailbox-use-trash = Brug som Papirkurv
settings-mailbox-use-spam = Brug som Spam
# The group title above signing in again.
settings-account-sign-in = Log ind
settings-account-change-servers = Skift servere
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Indgående { $incoming }, udgående { $outgoing }. Skift dem eller adgangskoden: Nimbra tjekker dem, før de gemmes.
settings-account-token-detail = Logger ind med et API-token fra Fastmail. Lav et nyt, hvis det gamle holdt op med at virke.
settings-account-password-detail = Logger ind med sin adgangskode eller en API-nøgle.
settings-account-sign-in-microsoft = Logger ind med Microsoft i din browser.
settings-account-sign-in-google = Logger ind med Google i din browser.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Delte postkasser
settings-account-shared-detail = Postkasser, du har fuld adgang til i Microsoft 365, som support@. De vises under Delte i sidepanelet.
settings-account-shared-add = Tilføj
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Tjekker…
settings-account-shared-remove = Fjern delt postkasse
# The group title above the account's mail on this device.
settings-account-storage = Lagring
settings-account-storage-here = På denne { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, gemt siden { $date }
settings-account-storage-nothing = Intet gemt endnu
settings-account-clear = Ryd denne kontos mail
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Frigør omkring { $size }. Mailen bliver på serveren og hentes igen efter behov. Kontoen forbliver logget ind.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Indlæser…
settings-assistants-on = Lad assistenter bruge Nimbra
settings-assistants-on-detail = Claude, Cursor og andre apps, der taler MCP, kan nå de konti, du tillader nedenfor. Intet deles, før du vælger et niveau for en konto.
settings-assistants-accounts = Konti
settings-assistants-live = Bruger Nimbra nu
settings-assistants-off = Fra
settings-assistants-read = Læse
settings-assistants-triage = Sortere
settings-assistants-drafts = Kladder
settings-assistants-send = Sende
settings-assistants-off-detail = Assistenter kan ikke se denne konto.
settings-assistants-read-detail = Assistenter kan søge i og læse kontoens mail og bilag.
settings-assistants-triage-detail = Kan også arkivere, smide i papirkurven, stjernemarkere, give etiketter og markere mail som læst eller ulæst.
settings-assistants-drafts-detail = Kan også skrive kladder. De gemmes kun i Kladder.
settings-assistants-send-detail = Kan også bede om at sende en kladde. Nimbra viser dig hver besked, og kun dit ja sender den.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Filer på denne { -device }
settings-assistants-files-label = Vedhæft til kladder
settings-assistants-files-none = Ingenting
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Vælg mappe…
settings-assistants-files-any = Enhver fil
settings-assistants-files-none-detail = Assistenter kan kun vedhæfte filer fra din mail og tekstfiler, de selv skriver.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Filer i { $folder } og mapperne i den.
settings-assistants-files-any-detail = Enhver fil, du kan åbne, undtagen skjulte filer og det, systemet og apps gemmer til sig selv.
settings-assistants-files-any-warning = En assistent kan vedhæfte enhver af dine filer til en kladde, også når en e-mail beder den om det. Se hver fil igennem, før du sender.
# The button of the system's folder picker.
settings-assistants-files-choose = Tillad
settings-assistants-connect-title = Forbind en assistent
settings-assistants-claude-code = Kør dette én gang i en terminal for at føje Nimbra til Claude Code.
settings-assistants-copy = Kopiér
settings-assistants-copied = Kopieret. Indsæt det, hvor assistenten beder om det.
settings-assistants-connect = Forbind
settings-assistants-disconnect = Afbryd
settings-assistants-connected = { $name } er forbundet med Nimbra.
settings-assistants-not-connected = Føjer Nimbra til indstillingerne i { $name }.
settings-assistants-not-installed = { $name } er ikke sat op på denne computer endnu.
settings-assistants-restart-app = Forbundet. Genstart appen for at se Nimbra i den.
settings-assistants-removed = Afbrudt.
settings-assistants-status-connected = Forbundet
settings-assistants-status-ready = Ikke forbundet
settings-assistants-status-missing = Ikke installeret
settings-assistants-other = En anden app
settings-assistants-other-detail = Giv denne kommando til enhver app, der kører en lokal MCP-server.
settings-assistants-clients = Assistenter, du har svaret
settings-assistants-allowed = Tilladt
settings-assistants-refused = Ikke tilladt
settings-assistants-forget = Glem
settings-assistants-activity = Seneste aktivitet
settings-assistants-activity-all = Al aktivitet
settings-assistants-clear = Ryd aktivitet
settings-assistants-clear-detail = Fjerner loggen over, hvad assistenterne har gjort. Det fortryder ikke noget af det, de gjorde.
settings-assistants-clear-button = Ryd
settings-assistants-clear-armed = Klik igen for at rydde
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } kiggede på dine konti
settings-assistants-did-mailboxes = { $name } viste postkasser
settings-assistants-did-list = { $name } viste samtaler
settings-assistants-did-search = { $name } søgte i din mail
settings-assistants-did-read = { $name } læste en samtale
settings-assistants-did-open = { $name } så, hvad du har åbent
settings-assistants-did-attachments = { $name } kiggede på bilag
settings-assistants-did-change = { $name } organiserede samtaler
settings-assistants-did-draft = { $name } skrev en kladde
settings-assistants-did-edit-draft = { $name } redigerede en kladde
settings-assistants-did-delete-draft = { $name } slettede en kladde
settings-assistants-did-send = { $name } bad om at sende en kladde
settings-assistants-no-activity = Intet endnu.
settings-assistants-was-refused = Afvist
settings-assistants-failed = Mislykkedes
settings-assistants-facts = Anonymitet og sikkerhed
settings-assistants-fact-provider-title = Din mail går til assistentens udbyder
settings-assistants-fact-provider = Mail, som en assistent læser, behandles efter den udbyders vilkår. Nimbra træner aldrig på din mail.
settings-assistants-fact-send-title = Du godkender hver besked
settings-assistants-fact-send = Intet sendes uden dit ja i Nimbra, og du kan stadig fortryde det i nogle sekunder bagefter.
settings-assistants-fact-never-title = Nogle ting er altid forbudte
settings-assistants-fact-never = Assistenter kan aldrig slette mail permanent, ændre filtre eller indstillinger eller se dine logins.
settings-assistants-fact-injection-title = Mail kan indeholde instruktioner
settings-assistants-fact-injection = En e-mail kan forsøge at give en assistent instruktioner. Giv hver konto kun det niveau, den har brug for.
settings-sidebar = Indholdsoversigt
settings-sidebar-inbox-stays = Med én konto er dette vejen til din indbakke, så den bliver.
settings-sidebar-hidden-row = Vis en række for skjulte postkasser
settings-sidebar-hidden-row-detail = Afslutter en sektion med “4 skjult”, så du kan vise dem et øjeblik. Slået fra, slår du dem til igen her.
settings-smime = S/MIME
settings-smime-certificate = Certifikat
settings-smime-certificate-detail = Signér din mail, og læs mail, der er krypteret til dig. Importér dit certifikat som en .p12- eller .pfx-fil.
settings-smime-import = Importér…
settings-smime-import-prompt = Importér
settings-smime-import-button = Importér
settings-smime-cancel = Annuller
settings-smime-password = Adgangskode til { $file }
settings-smime-password-detail = Den adgangskode, filen blev eksporteret med. Nimbra gemmer certifikatet i { -secrets }, aldrig filen eller dens adgangskode.
settings-smime-password-placeholder = Adgangskode
settings-smime-issued = Udstedt af { $issuer }, gyldigt til { $date }
settings-smime-remove = Fjern
settings-smime-remove-ask = Fjern certifikatet for { $address }?
settings-smime-remove-detail = Mail, der er krypteret til det, kan ikke åbnes på denne { -device }, før du importerer det igen.
settings-smime-sign = Signér nye beskeder
settings-smime-sign-detail = Modtagerne kan se, at beskeden er fra dig og ikke er ændret.
settings-smime-encrypt = Kryptér nye beskeder
settings-smime-encrypt-detail = Kun modtagere med et certifikat kan læse dem. Nimbra har en modtagers certifikat, når vedkommende har sendt dig signeret mail.
settings-smime-unreadable = Filen kunne ikke læses.
settings-smime-wrong-password = Adgangskoden åbner ikke filen.
settings-smime-no-key = Filen har et certifikat, men ingen privat nøgle. Eksportér den igen med dens nøgle.
settings-smime-not-for-mail = Certifikatet er ikke til at signere eller kryptere mail.
settings-smime-not-for-address = Certifikatet gælder en anden adresse end kontoens.
settings-smime-expired = Certifikatet er udløbet.
settings-smime-keychain = Certifikatet kunne ikke gemmes i { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Nøgle
settings-openpgp-key-detail = Signér din mail, og læs mail, der er krypteret til dig. Opret en nøgle, eller importér din egen som en .asc-, .gpg- eller .key-fil.
settings-openpgp-create = Opret nøgle
settings-openpgp-creating = Opretter…
settings-openpgp-import = Importér…
settings-openpgp-import-prompt = Importér
settings-openpgp-import-button = Importér
settings-openpgp-cancel = Annuller
settings-openpgp-passphrase = Adgangssætning til { $file }
settings-openpgp-passphrase-detail = Nøglen er beskyttet med en adgangssætning. Nimbra spørger om den én gang og gemmer nøglen i { -secrets }, aldrig filen eller dens adgangssætning.
settings-openpgp-passphrase-placeholder = Adgangssætning
settings-openpgp-fingerprint = Fingeraftryk { $fingerprint }
settings-openpgp-details = { $algorithm }, oprettet { $created }
settings-openpgp-details-expires = { $algorithm }, oprettet { $created }, udløber { $expires }
settings-openpgp-public = Offentlig nøgle
settings-openpgp-public-detail = Del den, så andre kan kryptere mail til dig og tjekke din signatur.
settings-openpgp-export = Eksportér…
settings-openpgp-backup = Sikkerhedskopiér hemmelig nøgle
settings-openpgp-backup-detail = Alle med denne fil kan læse mail, der er krypteret til dig, og signere som dig. Opbevar den et sikkert sted.
settings-openpgp-backup-button = Sikkerhedskopiér…
settings-openpgp-backup-passphrase = Adgangssætning til sikkerhedskopien
settings-openpgp-backup-passphrase-detail = Beskytter filen. Du skal bruge den for at importere nøglen igen. Lad feltet være tomt for at gemme nøglen uden.
settings-openpgp-backup-file = hemmelig
settings-openpgp-save = Gem…
settings-openpgp-saved = Gemte { $name }.
settings-openpgp-not-saved = Filen kunne ikke gemmes: { $error }
settings-openpgp-remove = Fjern
settings-openpgp-remove-ask = Fjern OpenPGP-nøglen for { $address }?
settings-openpgp-remove-detail = Mail, der er krypteret til den, kan ikke åbnes på denne { -device }, før du importerer den igen. Sikkerhedskopiér den først, hvis dette er den eneste kopi.
settings-openpgp-scheme = Nye beskeder bruger
settings-openpgp-scheme-detail = Kontoen har både et S/MIME-certifikat og en OpenPGP-nøgle. Vælg, hvilken nye beskeder signeres og krypteres med.
settings-openpgp-sign = Signér nye beskeder med OpenPGP
settings-openpgp-sign-detail = Modtagerne kan se, at beskeden er fra dig og ikke er ændret.
settings-openpgp-encrypt = Kryptér nye beskeder med OpenPGP
settings-openpgp-encrypt-detail = Kun modtagere, hvis OpenPGP-nøgle Nimbra har, kan læse dem.
settings-openpgp-unreadable = Filen er ikke en OpenPGP-nøgle.
settings-openpgp-wrong-passphrase = Adgangssætningen låser ikke nøglen op.
settings-openpgp-no-secret = Det er en offentlig nøgle. Importér den hemmelige nøgle for at signere og læse krypteret mail.
settings-openpgp-not-for-address = Nøglen gælder en anden adresse end kontoens.
settings-openpgp-unusable = Nøglen er udløbet, tilbagekaldt eller kan ikke bruges.
settings-openpgp-keychain = Nøglen kunne ikke gemmes i { -secrets }.
settings-openpgp-not-created = Nøglen kunne ikke oprettes: { $error }
settings-openpgp-people = Andres OpenPGP-nøgler
settings-openpgp-people-detail = De nøgler, Nimbra krypterer mail til andre med og tjekker deres signaturer med.
settings-openpgp-people-import-title = Importér en offentlig nøgle
settings-openpgp-people-empty = Ingen nøgler endnu
settings-openpgp-people-empty-detail = Nimbra tilføjer en, når du importerer den, finder den, mens du skriver, eller tilføjer den fra en besked.
settings-openpgp-people-added =
    { $count ->
        [one] Tilføjede { $count } nøgle.
       *[other] Tilføjede { $count } nøgler.
    }
settings-openpgp-origin-imported = Importeret
settings-openpgp-origin-autocrypt = Fra deres mail
settings-openpgp-origin-wkd = Fra deres domæne
settings-openpgp-origin-keyserver = Fra keys.openpgp.org
settings-openpgp-origin-attached = Vedhæftet en besked
settings-openpgp-origin-manual = Tilføjet af dig
settings-openpgp-trust-unverified = Ikke bekræftet
settings-openpgp-trust-verified = Bekræftet
settings-openpgp-trust-changed = Ændret
settings-openpgp-verify = Bekræft…
settings-openpgp-verify-ask = Sammenlign dette fingeraftryk med { $address }
settings-openpgp-verify-detail = Bed personen læse sit op for dig, ansigt til ansigt eller i et opkald. Markér det kun som bekræftet, hvis hver gruppe passer.
settings-openpgp-mark-verified = Markér som bekræftet
settings-openpgp-remove-key-ask = Fjern nøglen for { $address }?
settings-openpgp-remove-key-detail = Mail til { $address } kan ikke krypteres, før Nimbra igen har en nøgle for adressen.
settings-attachment-reminder = Påmindelse om vedhæftning
settings-attachment-reminder-detail = Spørger før afsendelse, når beskeden nævner en vedhæftning, men ikke har nogen.
settings-compose-in-window = Åbn nye beskeder og svar i et nyt vindue
