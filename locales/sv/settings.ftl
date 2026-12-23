# Settings › General

settings-language = Språk
settings-language-detail = Menyer, inställningar och meddelanden. System använder språket som är inställt på din { -device }.
settings-language-system = System

# The sections, in the sidebar and as each page's title.
settings-tab-general = Allmänt
settings-tab-accounts = Konton
settings-tab-appearance = Utseende
settings-tab-reading = Läsning
settings-tab-composing = Skriva
settings-tab-notifications = Notiser
settings-tab-privacy = Integritet och säkerhet
settings-tab-assistants = Assistenter MCP
settings-tab-shortcuts = Kortkommandon
settings-tab-about = Om
settings-tab-diagnostics = Diagnostik
settings-sections-a11y = Avsnitt i inställningarna

settings-cancel = Avbryt

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Namnlös
settings-address-name-placeholder = Anna Andersson
settings-always-bcc-placeholder = arkiv@example.com
settings-alias-name-placeholder = Namn
settings-search = Sök inställningar
settings-shortcuts-search = Sök kortkommandon

# Settings search results.
settings-search-empty = Inga matchande inställningar

# Settings › Diagnostics

settings-diagnostics-detail = En rapport om hur Nimbra mår, som hjälp vid ett problem, till exempel ett konto som aldrig blir färdigt med att läsas in. Den skapas på den här datorn och går ingenstans förrän du skickar eller kopierar den. Adresser, lösenord och inloggningar är dolda, och ingen av din e-post finns i den.
settings-diagnostics-making = Skapar rapporten…
settings-diagnostics-email = Mejla supporten
# { $address } is support's email address.
settings-diagnostics-emailed = Ett meddelande till { $address } är öppet i huvudfönstret, med rapporten bifogad. Beskriv vad som hände och skicka det.
settings-diagnostics-copy = Kopiera
settings-diagnostics-copied = Kopierat. Klistra in det i ett meddelande till { $address } eller i en rapport på GitHub.
settings-diagnostics-log = Visa loggfil
settings-diagnostics-refresh = Uppdatera
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = En rapport om hur Nimbra mår, som hjälp vid ett problem, till exempel ett konto som aldrig blir färdigt med att läsas in. Den skapas på den här datorn och går ingenstans förrän du skickar eller kopierar den.
settings-diagnostics-private = Adresser, lösenord och inloggningar är dolda, och ingen av din e-post finns i den.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Rapport skapad
settings-diagnostics-mailbox = Visad brevlåda
settings-diagnostics-state-sample = Exempelpost
settings-diagnostics-state-signed-out = Utloggad
settings-diagnostics-state-signing-in = Loggar in
settings-diagnostics-state-loading = Läser in
settings-diagnostics-state-loaded = Inläst
settings-diagnostics-state-failed = Misslyckades
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Väntar på servern, 1 försök
       *[other] Väntar på servern, { $count } försök
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Inga konton än
settings-diagnostics-shown = Visas
settings-diagnostics-all-kept = Allt sparat
settings-diagnostics-downloading = Hämtar
settings-diagnostics-paused = Pausad
settings-diagnostics-stopped = Stoppad
settings-diagnostics-not-started = Inte påbörjad
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } konversation
       *[other] { $count } konversationer
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = tillbaka till { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Senaste fel: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Väntar på att skickas
settings-diagnostics-changes =
    { $n ->
        [one] { $count } ändring
       *[other] { $count } ändringar
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Stoppad en gång
       *[other] Stoppad { $count } gånger i rad
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Senaste försök: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Logg
settings-diagnostics-lines =
    { $n ->
        [one] { $count } rad
       *[other] { $count } rader
    }
settings-diagnostics-no-log = Det finns ingen logg på det här systemet.
settings-diagnostics-log-empty = Loggen är tom.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Radbryt
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Rensa logg
settings-diagnostics-clear-title = Rensa loggen?
settings-diagnostics-clear-detail = Nimbras logg på den här datorn töms, och nya rader börjar från och med nu. Det går inte att ångra.
settings-diagnostics-clear-confirm = Rensa
settings-diagnostics-clear-failed = Loggen kunde inte rensas.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Blockerade avsändare
settings-blocked-what = Deras e-post hamnar direkt under etiketten Blockerat, markerad som läst, och ger aldrig någon notis.
settings-blocked-how = För att blockera någon, öppna personens meddelande och välj Blockera i meddelandets ⋯-meny.
settings-blocked-none = Ingen är blockerad
settings-blocked-unblock = Avblockera
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Inga

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS gjorde inte Nimbra till standardapp för e-post. Försök igen om en stund.
        [windows] Windows gjorde inte Nimbra till standardapp för e-post. Försök igen om en stund.
       *[linux] Systemet gjorde inte Nimbra till standardapp för e-post. Försök igen om en stund.
    }

# The dialog before removing an account.
settings-sign-out = Logga ut
# { $email } is the account's address.
settings-sign-out-title = Logga ut från { $email }?
settings-sign-out-detail = Nimbra loggar ut från kontot och raderar dess e-post från din { -device }. E-posten på servern och dina andra konton påverkas inte.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Slå av konto
settings-account-turn-on = Slå på konto
# The switch's tip when the account is the only one on.
settings-account-last-on = Minst ett konto förblir påslaget

# Settings › General

settings-login = Öppna Nimbra vid inloggning
settings-check-every = Hämta ny e-post
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Spara bilagor i
settings-save-downloads = Hämtade filer
# The choice that picks a folder (before one is picked).
settings-save-other = Annan…
settings-save-ask = Fråga varje gång
# The button of the system's folder picker.
settings-save-choose = Välj
# { $folder } is the folder's name.
settings-save-ask-detail = Frågar för varje fil, med start i { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Visa Nimbra i menyraden
       *[other] Behåll Nimbra i meddelandefältet
    }
settings-tray-detail =
    { $os ->
        [macos] Öppna Nimbra, hämta ny post eller avsluta från symbolen i menyraden.
       *[other] När du stänger fönstret fortsätter Nimbra att köras i meddelandefältet, hämtar ny post och meddelar dig. Avsluta från symbolens meny.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Ditt skrivbord har inget meddelandefält där Nimbra kan ligga kvar, så Nimbra avslutas när du stänger fönstret.
settings-auto-update = Uppdatera automatiskt
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Söker efter en ny version på nimbra.me med några timmars mellanrum, hämtar den i bakgrunden och ber dig starta om. Sökningen skickar inget annat än själva förfrågan.
        [windows] Söker efter en ny version bland Nimbras utgåvor på GitHub med några timmars mellanrum, hämtar den i bakgrunden och ber dig starta om. Sökningen skickar inget annat än själva förfrågan.
       *[linux] Söker efter en ny version på nimbra.me med några timmars mellanrum och erbjuder den. Systemet installerar den från Nimbras paketkälla, sedan startar du om. Sökningen skickar inget annat än själva förfrågan.
    }
settings-mail-app = Standardapp för e-post
settings-mail-app-make-default = Gör till standard
settings-mail-app-windows = Öppnar Inställningar i Windows, där du väljer Nimbra för e-post.

# Settings › Accounts

settings-account-add = Lägg till konto
settings-no-account = Inget konto än
settings-drag-to-reorder = Dra för att ändra ordning
# Tooltips of an account's photo.
settings-account-choose-picture = Välj en bild
settings-account-remove-picture = Ta bort bild
settings-account-sign-in-again = Logga in igen
settings-account-sign-in-again-tip = Logga in med ett nytt lösenord eller en ny API-nyckel
# A Fastmail account's button, for a new API token.
settings-account-new-token = Ny token
settings-account-new-token-tip = Logga in med en ny API-token
settings-account-photo-sign-in-tip = För att visa din Microsoft-bild
settings-account-photo-microsoft = Visa din Microsoft-bild
settings-account-photo-microsoft-detail = Klicka på Logga in igen ovan så att Microsoft delar den. Tills dess kan du välja en egen bild.
settings-account-photo-google = Visa din Google-bild
settings-account-photo-google-detail = Tillåt din grundläggande profil en gång i webbläsaren, med samma konto.
settings-account-photo-allow = Tillåt
settings-account-photo-letter = En bokstav i stället för din bild?
settings-account-photo-letter-detail = Google ger alla appar den här bilden. Din egen kräver att People API är på i Nimbras Google Cloud-projekt.
settings-account-photo-check-again = Kontrollera igen
settings-account-photo-none = Google har ingen bild för det här kontot
settings-account-photo-none-detail = Om du har angett en kan din Workspace-administratör hålla den borta från appar.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = System
settings-theme-light = Ljust
settings-theme-dark = Mörkt
settings-colors = Färger
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Anpassad
settings-custom-start = Utgå från
settings-custom-start-detail = Kopierar en uppsättnings ljusa och mörka färger att ändra därifrån
settings-custom-start-pick = Välj…
settings-custom-editing = Redigerar
settings-custom-editing-detail = Det ljusa och det mörka temat har var sina färger
settings-custom-background = Bakgrund
settings-custom-text = Text
settings-custom-sidebar = Sidofält
settings-custom-sidebar-text = Sidofältets text
settings-custom-icons = Ikoner i sidofältet
settings-custom-icons-detail = Mappar och etiketter i var sin färg, eller alla i sidofältets textfärg
settings-custom-icons-color = Flerfärgad
settings-custom-icons-plain = En färg
settings-custom-accent = Accent
settings-custom-gradient-end = Toningens slut
settings-custom-alert = Radera och varningar
settings-custom-star = Stjärnor och påminnelser
settings-custom-done = Klar
settings-custom-hex-detail = En hexfärg, eller en av dessa
settings-custom-low-contrast = Viss text kan vara svår att läsa mot sin bakgrund
settings-custom-send = Skicka
settings-interface-size = Gränssnittets storlek
settings-interface-size-detail = Allt i Nimbras fönster ({ -alt }{ -mod }+ och { -alt }{ -mod }−)
settings-follow-text-size = Följ systemets textstorlek
settings-follow-text-size-detail = Gränssnittets storlek växer med textstorleken som valts i systemets hjälpmedelsinställningar
settings-text-size = Textstorlek i e-post
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Texten i dina mejl: { $size } ({ -mod }+ och { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Ökad ritar text och kanter kraftigare. System följer systemets hjälpmedelsinställningar.
settings-contrast-system = System
settings-contrast-increased = Ökad
settings-scrollbars = Visa rullningslister
settings-scrollbars-detail = En list vid varje lista och mejl som rullar, så du ser var du är och kan dra för att flytta dig.
settings-app-icon = Appsymbol
settings-inbox-type = Inkorgstyp
settings-inbox-default = Standard
settings-inbox-starred-first = Stjärnmärkt först
settings-reading-pane = Läsruta
settings-pane-right = Till höger om listan
settings-pane-no-split = Ingen delning
settings-density = Täthet
settings-density-default = Standard
settings-density-comfortable = Luftig
settings-density-compact = Kompakt
settings-separation = Mellan meddelanden
settings-separation-none = Inget
settings-separation-lines = Linjer
settings-separation-stripes = Ränder
settings-subject-own-line = Ämnet på egen rad
settings-subject-own-line-detail = I meddelandelistan hamnar början av mejlet under ämnet.
settings-two-line-preview = Förhandsvisning på två rader
settings-two-line-preview-detail = Under ämnet tar början av mejlet två rader, i höjden av en.
settings-unread-stand-out = Låt olästa mejl synas
settings-unread-stand-out-detail = Olästa mejl i fetstil, lästa mer dämpade.
settings-account-colors = Kontofärger
settings-account-colors-detail = I en lista med flera konton, som Alla inkorgar, visar en smal stapel till vänster om varje mejl kontots färg.
settings-inbox-zero = Inbox zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol och måne
settings-inbox-zero-classic = Klassisk
settings-row-buttons = Knappar på en konversation, upp till fyra
settings-row-button-done = Markera som klar
settings-row-button-snooze = Snooza
settings-row-button-remind = Påminn mig om inget svar kommer
settings-row-button-read = Markera som läst eller oläst
settings-row-button-star = Stjärnmärk
settings-row-button-trash = Flytta till papperskorgen
settings-row-button-spam = Rapportera skräppost
settings-newest-first = Senaste meddelandet först
settings-newest-first-detail = Konversationer öppnas med det senaste meddelandet överst.
settings-conversations = Gruppera meddelanden i konversationer
settings-conversations-detail = Svar hamnar tillsammans på en rad. Avstängt visar listan varje mejl för sig.
settings-pictures = Profilbilder

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Liten
settings-text-size-default = Standard
settings-text-size-medium = Mellan
settings-text-size-large = Stor
settings-text-size-extra-large = Extra stor
settings-text-size-huge = Mycket stor
settings-text-size-largest = Störst
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Textstorlek: { $size }
settings-text-size-back-to-default = Tillbaka till standard

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatisk
settings-app-icon-nimbra-light = Nimbra ljus
settings-app-icon-nimbra-dark = Nimbra mörk
settings-app-icon-daybreak = Gryning
settings-app-icon-borealis = Norrsken
settings-app-icon-ember = Glöd
settings-app-icon-tide = Tidvatten
settings-app-icon-graphite = Grafit
settings-app-icon-paper = Papper
settings-app-icon-full-moon = Fullmåne
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Lyx
settings-app-icon-blue-moon = Blå måne
settings-app-icon-lunar-tide = Månens tidvatten
settings-app-icon-starlight = Stjärnljus
settings-app-icon-detail = Visas i { -dock }, även när Nimbra är stängt.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakter
settings-apple-contacts = Apple Kontakter
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Försök igen
settings-contacts-allow = Tillåt åtkomst
settings-contacts-open-settings = Öppna Systeminställningar
settings-encrypted-dns = Krypterad DNS
settings-encrypted-dns-detail = Bildsökningar går till 1.1.1.1 via HTTPS.

# Settings › Reading

settings-mark-read = Markera som läst
settings-mark-read-opened = När det öppnas
settings-mark-read-after =
    { $n ->
        [one] Efter { $n } sekund
       *[other] Efter { $n } sekunder
    }
settings-mark-read-manually = Manuellt
settings-space-next-unread = Mellanslag öppnar nästa olästa
settings-space-next-unread-detail = I slutet av ett meddelande går mellanslag vidare till nästa olästa konversation.
settings-original = Visa originalformat
settings-original-detail = Tryck på ⇧V för att växla för ett meddelande.
settings-images = Läs in fjärrbilder
settings-images-detail = Bilder kan avslöja för avsändare att du har öppnat deras e-post.
settings-images-from = Läs alltid in bilder från
settings-images-from-what = Deras externa bilder läses in även när bilder är avstängda, om meddelandet bevisar att det kommer från dem.
settings-images-from-how = Välj ”Alltid från” under ”Läs in bilder” i ett av deras meddelanden för att lägga till en avsändare eller domän.
settings-images-from-none = Ingen ännu
settings-images-from-remove = Ta bort
settings-reader-images = Visa bilder i läsläge
settings-reader-images-detail = Stäng av för ren läsning. Du kan ändå visa bilderna i ett mejl.
settings-dark-emails = Gör mejl mörka i mörkt tema
settings-dark-emails-detail = Bilder behåller sina färger.

# Settings › Composing

settings-undo-send = Ångra skicka
settings-undo-send-off = Av
settings-quote = Ta med originalet i svar
settings-done-after-answer = Markera som klar efter svar eller vidarebefordran
settings-done-after-answer-detail = När det har skickats lämnar konversationen inkorgen, som med Klar.
settings-send-from = Skicka nya meddelanden från
settings-send-from-detail = Används i Alla inkorgar och för länkar från andra appar. I ett enskilt konto används dess egen adress.

# Settings › Composing › Addresses

settings-addresses = Adresser
settings-addresses-no-account = Lägg till ett konto för att skicka från dess andra adresser.
settings-addresses-account = Konto
settings-addresses-account-gmail = Adresserna som kontot kan skicka från, som Gmail listar dem.
settings-addresses-account-jmap = Adresserna som kontot kan skicka från, som servern listar dem, och de du lägger till.
settings-addresses-account-other = Andra adresser som kontot skickar från. Ett svar skickas från den adress som meddelandet skickades till.
settings-addresses-name = Ditt namn
settings-addresses-name-detail = E-post från den här adressen skickas med namnet, som i ”Anna Andersson <anna@andersson.se>”. Lämna tomt för att bara skicka adressen.
settings-always-bcc = Alltid dold kopia
settings-always-bcc-detail = Varje meddelande som kontot skickar, även svar och vidarebefordringar, går till de här adresserna som dold kopia. Skilj dem åt med kommatecken. Ta bort en från ett meddelande i fältet Dold kopia.
# { $address } is where replies go.
settings-addresses-reply-to = Svar går till { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Från Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Från { $server }
settings-addresses-gmail-default = Nya meddelanden utgår från den, som i Gmail.
settings-addresses-remove = Ta bort adress
settings-addresses-unaligned = Gmail skickar från sina egna servrar, så vissa mottagare kan behandla det som skräppost. I Gmail kan du skicka via adressens egen SMTP-server, eller lägga till Gmail i domänens SPF och DKIM.
settings-addresses-add-gmail = Lägg till en adress
settings-addresses-add-gmail-detail = Gmail kontrollerar först att den är din. Nimbra hämtar den när den är klar.
settings-addresses-open-gmail = Öppna Gmail-inställningar
settings-addresses-add = Lägg till
# Under the card of addresses.
settings-addresses-caption-gmail = De här kommer från Skicka e-post som i Gmail och hålls i takt med det. Gmail skickar från en adress först när den har bekräftats där.
settings-addresses-caption-jmap = Lägg först till en adress som identitet i leverantörens inställningar. Nimbra hämtar den när den är klar, och skickar från en inskriven adress bara när en identitet täcker den.
settings-addresses-caption-other = Konfigurera först adressen hos din e-postleverantör. Nimbra skickar från den via kontots server, och en server som inte känner till den kan neka meddelandet eller skicka det från din egen adress.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Det är ingen e-postadress.
settings-addresses-own-address = Det är kontots egen adress.
settings-addresses-already-there = Den adressen finns redan.

# Settings › Composing › Signatures

settings-signatures = Signaturer
settings-signatures-by-address = Signaturer per adress
settings-signature-gmail-own = Gmail har en signatur för den här adressen. Använd den som kontots standard.
settings-signature-use-gmail = Använd Gmails
settings-signature-use-gmail-tip = Lägger till signaturen som Gmail har för den här adressen
settings-signature-account-default = Kontots standard
settings-signature-none = Ingen signatur
settings-signatures-no-account = Lägg till ett konto för att ge det signaturer.
settings-signatures-account = Varje konto har sina signaturer, plus de som delas med alla.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Ett konto kan ha { $n } signaturer.
settings-signature-new = Ny signatur
settings-signature-sent-with = Skickat med Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Standard
settings-signature-make-default = Gör till standard
settings-signature-none-detail-empty = Meddelanden från det här kontot har ingen signatur. Skapa en med Ny signatur.
settings-signature-none-detail = Meddelanden från det här kontot börjar utan signatur. Välj en i redigeraren när du vill.
settings-signature-shared = Använd i alla konton
settings-signature-shared-detail = Samma signatur i alla dina konton. En ändring här syns i alla.
# Over the signature's name field (shown in capitals).
settings-signature-name = Namn
settings-signature-delete = Radera signatur
# The editor's three forms.
settings-signature-text = Text
settings-signature-html = HTML
settings-signature-preview = Förhandsvisning
settings-signature-mode-a11y = Signaturformat
settings-signature-text-hint = Formateras som ett meddelande: { -mod }B, { -mod }I, { -mod }U och { -mod }K för länkar.
settings-signature-html-hint = Skript, formulär och osäkra länkar tas bort när den sparas.
settings-signature-preview-hint = Bilder sparas på din { -device }.
settings-signature-refresh-images = Uppdatera bilder
settings-signature-ai-tip = Gör den med skrivhjälp
settings-signature-ai-placeholder = Beskriv din signatur: namn, titel, telefon, länkar…
settings-signature-ai-change = Be om en ändring: mindre, en länk, två kolumner…
settings-signature-ai-hint = Säg vad den ska innehålla: ditt namn, titel, företag, telefon, webbplats och färger. För en logotyp, ange dess https://-adress. Varje svar ersätter signaturen, och Ångra tar tillbaka den förra.
settings-signature-ai-go = Gör
settings-signature-ai-stop = Stoppa
settings-signature-ai-writing = Skriver din signatur…
settings-signature-ai-notice = Det här skickar det du ber om, och signaturen du har, till { $provider } enligt deras villkor. Du får bara frågan en gång.
settings-signature-ai-undo = Ångra
settings-signature-ai-undo-tip = Tillbaka till signaturen från innan skrivhjälpen ändrade den
settings-signature-html-only = Signaturen har HTML som textredigeraren inte kan behålla. Redigera den i HTML.
settings-signature-edit-html = Redigera i HTML
settings-signature-empty = Signaturen är tom.
settings-signature-placeholder = Skriv din signatur…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Bild
settings-signature-picture-detail = En logotyp eller ett foto: PNG, JPEG, GIF eller WebP. Den ligger i varje meddelande, inte som bilaga. Den hamnar vid markören: dra den för att flytta den och klicka på den för att ändra storlek.
settings-signature-picture-add = Lägg till bild…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Lägger till…
# The Open dialog's button.
settings-signature-picture-prompt = Välj
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Filen kunde inte läsas.
settings-signature-picture-too-large = Filen är större än 10 MB. Välj en mindre.
settings-signature-picture-not-picture = Nimbra kan inte använda den filen. Välj en PNG-, JPEG-, GIF- eller WebP-bild.
settings-signature-picture-too-detailed = Bilden är för detaljerad för en signatur. En enklare logotyp fungerar bäst.
settings-signature-picture-not-saved = Bilden kunde inte sparas på din { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Radera ”{ $name }”?
settings-signature-delete-shared = Den är delad, så alla konton förlorar den. Redan skickade meddelanden och utkast behåller den som den är.
settings-signature-delete-detail = Nya meddelanden kan inte längre använda den. Redan skickade meddelanden och utkast behåller den som den är.
settings-signature-delete-confirm = Radera

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Tangenter som
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Ett ändrat från { $preset }
       *[other] { $n } ändrade från { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Återställa alla kortkommandon?
settings-shortcuts-reset-confirm = Återställ
settings-shortcuts-reset-own =
    { $n ->
        [one] Det kortkommando du ändrade får tillbaka sina egna tangenter.
       *[other] De { $n } kortkommandon du ändrade får tillbaka sina egna tangenter.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Det kortkommando du ändrade får tillbaka tangenterna från { $preset }.
       *[other] De { $n } kortkommandon du ändrade får tillbaka tangenterna från { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Använda kortkommandon från { $preset }?
settings-shortcuts-preset-confirm = Använd { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Det kortkommando du ändrade får också tangenterna från { $preset }.
       *[other] De { $n } kortkommandon du ändrade får också tangenterna från { $preset }.
    }

# Settings › Notifications

settings-notify = Meddela mig om ny e-post
settings-mute-new-mail = Stäng av notiser om ny e-post
settings-mute-spaces = Tysta områden
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Avstängt för Nimbra i { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Skicka test
settings-notification-testing = Väntar på systemet …
settings-notification-failed = Det gick inte att skicka en notis. Kontrollera systeminställningarna.
settings-guide-ask = Tillåt notiser om ny e-post
settings-guide-ask-detail = Din { -device } frågar om Nimbra får skicka notiser till dig.
settings-guide-allow = Be om tillstånd
settings-guide-prompt = Väntar på tillstånd
settings-guide-prompt-detail = Välj ”Tillåt” i förfrågan från { -os }.
settings-guide-checking = Kontrollerar notisinställningarna …
settings-guide-bundle = Öppna Nimbra.app för att ställa in notiser.
settings-guide-unavailable = Det gick inte att komma åt notisinställningarna
settings-guide-manual = Öppna Systeminställningar › Notiser › Nimbra och kom sedan tillbaka hit.
settings-guide-blocked = Notiser är avstängda för Nimbra på den här { -device }
settings-guide-still-blocked = Notiser är fortfarande avstängda i Systeminställningar
settings-guide-still-quiet = Banderoller är fortfarande avstängda i Systeminställningar
settings-guide-allow-detail = Slå på ”Tillåt notiser” i Systeminställningar › Notiser › Nimbra. Kom tillbaka hit för att testa.
settings-guide-quiet = Banderoller är avstängda
settings-guide-banner-detail = Välj ”Banderoller” eller ”Påminnelser” i Systeminställningar › Notiser › Nimbra. Kom tillbaka hit för att testa.
settings-guide-open = Öppna Systeminställningar
settings-guide-check = Kontrollera igen
settings-guide-ready = Notiser är tillåtna
settings-guide-sample = Det här är en testnotis från Nimbra.
settings-guide-test-detail = Skicka en testbanderoll utan att använda din e-post.
settings-guide-confirm = Såg du testbanderollen?
settings-guide-seen = Ja, jag såg den
settings-guide-not-seen = Nej
settings-guide-done = Notiser fungerar
settings-guide-missing = Kontrollera fokus och banderoller
settings-guide-focus = Kontrollera i Kontrollcenter om ett fokusläge tystar Nimbra. Välj ”Banderoller” eller ”Påminnelser” i Systeminställningar › Notiser › Nimbra. Försök sedan igen.
settings-notify-about = Meddela om
settings-notify-inbox = Inkorg
settings-notify-all-folders = Alla mappar
settings-notify-all-folders-detail = Även dina egna mappar och etiketter. Aldrig Skräppost, Papperskorg eller Skickat.
settings-sound = Spela upp ett ljud
settings-sound-hear = Lyssna
settings-notification-pictures = Visa avsändarbilder
settings-notification-buttons = Knappar i notiser
settings-badge = Märke på appsymbolen
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Visa antal olästa i menyraden
settings-menu-bar-count-off = Slå på Visa Nimbra i menyraden under Allmänt för att använda det.
settings-badge-counts = Antal i märket
settings-badge-spaces = Områden i märket

# Settings › Privacy & Security

settings-mail-here = E-post på din { -device }
settings-keep-mail = Spara e-post på din { -device } i
settings-keep-mail-every = För alla konton. Ett konto kan ha ett eget val på sin sida under Konton.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } vecka
       *[other] { $n } veckor
    }
settings-keep-months =
    { $n ->
        [one] { $n } månad
       *[other] { $n } månader
    }
settings-keep-years =
    { $n ->
        [one] { $n } år
       *[other] { $n } år
    }
settings-keep-everything = Allt
settings-clear = Rensa e-post som sparats på din { -device }
settings-clear-detail = Din e-post finns kvar på servern och hämtas igen vid behov.
settings-clear-detail-contacts = Din e-post finns kvar på servern och hämtas igen vid behov. Det Nimbra sparar från Apple Kontakter raderas också, och Apple Kontakter stängs av.
settings-clear-button = Rensa
# Privacy's Clear: every account's mail.
settings-clear-all-button = Rensa allt
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Klicka igen för att rensa
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Använt på din { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } i 1 konto
       *[other] { $messages } i { $accounts } konton
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } meddelande
       *[other] { $count } meddelanden
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Det här kontot · { $size }
settings-storage-other-accounts = Andra konton · { $size }
settings-storage-other-apps = Andra appar · { $size }
settings-storage-free = Ledigt · { $free } av { $total }
settings-usage-counts = Anonym användningsstatistik
settings-usage-counts-detail = Varje start skickar en räkning med versionerna av appen och { -os }: inget ID, ingen adress, inget om din e-post. Den berättar för oss hur många som använder Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Krypterad på disken
settings-fact-encrypted-detail =
    { $os ->
        [macos] E-posten på din { -device } är låst med en nyckel som bara finns i din nyckelring.
        [windows] E-posten på din { -device } är låst med en nyckel som bara finns i Autentiseringshanteraren i Windows.
       *[linux] E-posten på din { -device } är låst med en nyckel som bara finns i din inloggningsnyckelring.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Inloggningar i nyckelringen
        [windows] Inloggningar i Autentiseringshanteraren
       *[linux] Inloggningar i nyckelringen
    }
settings-fact-sign-ins-detail = Lösenord och inloggningar skrivs aldrig till en fil.
settings-fact-scopes = Bara det som behövs
settings-fact-scopes-detail = Nimbra ber om att få läsa, organisera och skicka. För att radera för alltid frågar appen en gång.
settings-fact-safe = E-post visas säkert
settings-fact-safe-detail = Skript körs aldrig och länkar öppnas i webbläsaren. Fjärrbilder, som kan avslöja för avsändare att du har öppnat deras e-post, väljer du själv i Inställningar › Läsning.
settings-shortcuts-how = Klicka på ett kortkommando för att ändra det. Esc avbryter.
settings-shortcuts-search-clear = Rensa
settings-shortcuts-no-match = Inga matchande kortkommandon
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Inget heter ”{ $query }”. Prova ett annat ord.
settings-shortcuts-reset-all = Återställ alla kortkommandon
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Skriv ett kortkommando
settings-shortcuts-no-key = Ingen tangent
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Återställ
settings-shortcuts-replace = Ersätt
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } och { $two }
settings-shortcuts-more = { $one }, { $two } och { $n } till
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Tangenterna ({ $key }) används nu av { $names }. Ta tillbaka dem?
settings-shortcuts-replace-question = { $key } används av { $names }. Ersätta?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Använd en tangent med ⌘ eller ⌃ här, så att den aldrig skriver i ditt meddelande.
       *[other] Använd en tangent med Ctrl här, så att den aldrig skriver i ditt meddelande.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } är { $name }, och kan inte ändras.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Version { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Version { $version } · { $status }
settings-about-restart = Starta om för att uppdatera
settings-about-update-now = Uppdatera nu
settings-about-updating = Uppdaterar…
settings-about-check = Sök efter uppdateringar
settings-about-checking = Söker…
settings-about-website = Besök webbplatsen
# Opens the newsletter question again.
settings-about-news = Få nyheter från Nimbra
settings-about-privacy = Integritet
settings-about-terms = Villkor

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Bilden på en persons kort i dina kontakter. Läses på din { -device } och skickas aldrig någonstans.
settings-source-business = Företagslogotyper
settings-source-business-detail = Ett företags egen logotyp, bara på e-post som bevisligen kommer därifrån.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Bilden som personer har angett på Gravatar. Gravatar får en hash av deras adress, som kan matchas mot den, och din IP-adress.
settings-source-website = Webbplatsikoner
settings-source-website-detail = Ikonen för avsändarens företagswebbplats. Webbplatsen ser din IP-adress.
settings-source-google = Google-ikoner
settings-source-google-detail = Samma ikon, så som Google sparar den, för webbplatser som stänger ute appar. Google ser avsändarens domän och din IP-adress.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Bild
settings-signature-image-alt = Bild: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Redigera konto
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Namn
settings-account-nickname-detail = Visas i sidofältet i stället för adressen. Skickas aldrig.
settings-account-color = Färg
settings-account-color-detail = Färgar det markerade i sidofältet medan det här kontot visas.
settings-account-avatar-color = Avatarfärg
settings-account-avatar-color-detail = Bakom dina initialer överallt där det inte finns något foto, även på din e-post.
settings-mailbox-behaviors = Brevlådebeteenden
settings-mailbox-behavior = Brevlådebeteende
settings-mailbox-archive = Arkiv
settings-mailbox-trash = Papperskorg
settings-mailbox-spam = Skräppost
settings-mailbox-sent = Skickat
settings-mailbox-drafts = Utkast
settings-mailbox-server = Serverns standard
settings-mailbox-default = { $name } (standard)
settings-mailbox-all-mail = All post
settings-mailbox-gmail-detail = Arkivering kan också lägga till en etikett. Gmail behåller sin egen Papperskorg, Skräppost, Skickat och Utkast.
settings-mailbox-missing = Den valda mappen finns inte längre på servern, så standarden används.
settings-mailbox-emptied = Att tömma raderar allt i den här mappen för gott.
settings-mailbox-trash-title = Använda ”{ $folder }” som Papperskorg?
settings-mailbox-spam-title = Använda ”{ $folder }” som Skräppost?
settings-mailbox-use-trash = Använd som Papperskorg
settings-mailbox-use-spam = Använd som Skräppost
# The group title above signing in again.
settings-account-sign-in = Inloggning
settings-account-change-servers = Ändra servrar
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Inkommande { $incoming }, utgående { $outgoing }. Ändra dem eller lösenordet: Nimbra kontrollerar dem innan de sparas.
settings-account-token-detail = Loggar in med en API-token från Fastmail. Skapa en ny om den gamla slutade fungera.
settings-account-password-detail = Loggar in med sitt lösenord eller en API-nyckel.
settings-account-sign-in-microsoft = Loggar in med Microsoft i din webbläsare.
settings-account-sign-in-google = Loggar in med Google i din webbläsare.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Gemensamma brevlådor
settings-account-shared-detail = Brevlådor som du har fullständig åtkomst till i Microsoft 365, som support@. De visas under Gemensamma i sidofältet.
settings-account-shared-add = Lägg till
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Kontrollerar…
settings-account-shared-remove = Ta bort gemensam brevlåda
# The group title above the account's mail on this device.
settings-account-storage = Lagring
settings-account-storage-here = På din { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, sparade sedan { $date }
settings-account-storage-nothing = Inget sparat än
settings-account-clear = Rensa det här kontots e-post
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Frigör ungefär { $size }. E-posten finns kvar på servern och hämtas igen vid behov. Kontot förblir inloggat.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Läser in…
settings-assistants-on = Låt assistenter använda Nimbra
settings-assistants-on-detail = Claude, Cursor och andra appar som talar MCP kan nå de konton du tillåter nedan. Inget delas förrän du väljer en nivå för ett konto.
settings-assistants-accounts = Konton
settings-assistants-live = Använder Nimbra nu
settings-assistants-off = Av
settings-assistants-read = Läsa
settings-assistants-triage = Sortera
settings-assistants-drafts = Utkast
settings-assistants-send = Skicka
settings-assistants-off-detail = Assistenter kan inte se det här kontot.
settings-assistants-read-detail = Assistenter kan söka i och läsa kontots e-post och bilagor.
settings-assistants-triage-detail = Kan även arkivera, slänga, stjärnmärka, etikettera och markera e-post som läst eller oläst.
settings-assistants-drafts-detail = Kan även skriva utkast. De sparas bara i Utkast.
settings-assistants-send-detail = Kan även be om att skicka ett utkast. Nimbra visar dig varje meddelande, och bara ditt ja skickar det.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Filer på din { -device }
settings-assistants-files-label = Bifoga i utkast
settings-assistants-files-none = Inget
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Välj mapp…
settings-assistants-files-any = Vilken fil som helst
settings-assistants-files-none-detail = Assistenter kan bara bifoga filer från din e-post och textfiler som de skriver själva.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Filer i { $folder } och mapparna i den.
settings-assistants-files-any-detail = Vilken fil som helst som du kan öppna, utom dolda filer och det som systemet och appar har för sig själva.
settings-assistants-files-any-warning = En assistent kan bifoga vilken av dina filer som helst i ett utkast, även när ett mejl säger åt den att göra det. Titta på varje fil innan du skickar.
# The button of the system's folder picker.
settings-assistants-files-choose = Tillåt
settings-assistants-connect-title = Anslut en assistent
settings-assistants-claude-code = Kör det här en gång i en terminal för att lägga till Nimbra i Claude Code.
settings-assistants-copy = Kopiera
settings-assistants-copied = Kopierat. Klistra in det där assistenten ber om det.
settings-assistants-connect = Anslut
settings-assistants-disconnect = Koppla från
settings-assistants-connected = { $name } är anslutet till Nimbra.
settings-assistants-not-connected = Lägger till Nimbra i inställningarna för { $name }.
settings-assistants-not-installed = { $name } är inte konfigurerat på den här datorn än.
settings-assistants-restart-app = Anslutet. Starta om appen för att se Nimbra i den.
settings-assistants-removed = Frånkopplat.
settings-assistants-status-connected = Ansluten
settings-assistants-status-ready = Inte ansluten
settings-assistants-status-missing = Inte installerad
settings-assistants-other = En annan app
settings-assistants-other-detail = Ge det här kommandot till en app som kör en lokal MCP-server.
settings-assistants-clients = Assistenter du har svarat
settings-assistants-allowed = Tillåten
settings-assistants-refused = Inte tillåten
settings-assistants-forget = Glöm
settings-assistants-activity = Senaste aktivitet
settings-assistants-activity-all = All aktivitet
settings-assistants-clear = Rensa aktivitet
settings-assistants-clear-detail = Tar bort loggen över vad assistenterna har gjort. Det ångrar inget av det de gjorde.
settings-assistants-clear-button = Rensa
settings-assistants-clear-armed = Klicka igen för att rensa
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } tittade på dina konton
settings-assistants-did-mailboxes = { $name } listade postlådor
settings-assistants-did-list = { $name } listade konversationer
settings-assistants-did-search = { $name } sökte i din e-post
settings-assistants-did-read = { $name } läste en konversation
settings-assistants-did-open = { $name } såg vad du har öppet
settings-assistants-did-attachments = { $name } tittade på bilagor
settings-assistants-did-change = { $name } organiserade konversationer
settings-assistants-did-draft = { $name } skrev ett utkast
settings-assistants-did-edit-draft = { $name } redigerade ett utkast
settings-assistants-did-delete-draft = { $name } raderade ett utkast
settings-assistants-did-send = { $name } bad om att skicka ett utkast
settings-assistants-no-activity = Inget än.
settings-assistants-was-refused = Nekad
settings-assistants-failed = Misslyckades
settings-assistants-facts = Integritet och säkerhet
settings-assistants-fact-provider-title = Din e-post går till assistentens leverantör
settings-assistants-fact-provider = E-post som en assistent läser hanteras enligt leverantörens villkor. Nimbra tränar aldrig på din e-post.
settings-assistants-fact-send-title = Du godkänner varje meddelande
settings-assistants-fact-send = Inget skickas utan ditt ja i Nimbra, och du kan fortfarande ångra det i några sekunder efteråt.
settings-assistants-fact-never-title = Vissa saker är alltid spärrade
settings-assistants-fact-never = Assistenter kan aldrig radera e-post för gott, ändra filter eller inställningar eller se dina inloggningar.
settings-assistants-fact-injection-title = E-post kan innehålla instruktioner
settings-assistants-fact-injection = Ett mejl kan försöka ge en assistent instruktioner. Ge varje konto bara den nivå det behöver.
settings-sidebar = Sidofält
settings-sidebar-inbox-stays = Med ett konto är det här vägen till din inkorg, så den stannar.
settings-sidebar-hidden-row = Visa en rad för dolda brevlådor
settings-sidebar-hidden-row-detail = Avslutar ett avsnitt med ”4 dolda”, så att du kan visa dem en stund. När det är av slår du på dem igen här.
settings-smime = S/MIME
settings-smime-certificate = Certifikat
settings-smime-certificate-detail = Signera din e-post och läs e-post som krypterats för dig. Importera ditt certifikat som en .p12- eller .pfx-fil.
settings-smime-import = Importera…
settings-smime-import-prompt = Importera
settings-smime-import-button = Importera
settings-smime-cancel = Avbryt
settings-smime-password = Lösenord för { $file }
settings-smime-password-detail = Lösenordet som filen exporterades med. Nimbra sparar certifikatet i { -secrets }, aldrig filen eller dess lösenord.
settings-smime-password-placeholder = Lösenord
settings-smime-issued = Utfärdat av { $issuer }, giltigt till { $date }
settings-smime-remove = Ta bort
settings-smime-remove-ask = Vill du ta bort certifikatet för { $address }?
settings-smime-remove-detail = E-post som krypterats för det går inte att öppna på din { -device } förrän du importerar det igen.
settings-smime-sign = Signera nya meddelanden
settings-smime-sign-detail = Mottagarna kan se att meddelandet är från dig och inte har ändrats.
settings-smime-encrypt = Kryptera nya meddelanden
settings-smime-encrypt-detail = Bara mottagare med ett certifikat kan läsa dem. Nimbra har en mottagares certifikat när hen har skickat signerad e-post till dig.
settings-smime-unreadable = Filen kunde inte läsas.
settings-smime-wrong-password = Lösenordet öppnar inte filen.
settings-smime-no-key = Filen har ett certifikat men ingen privat nyckel. Exportera den igen med nyckeln.
settings-smime-not-for-mail = Certifikatet är inte till för att signera eller kryptera e-post.
settings-smime-not-for-address = Certifikatet gäller en annan adress än kontots.
settings-smime-expired = Certifikatet har gått ut.
settings-smime-keychain = Certifikatet kunde inte sparas i { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Nyckel
settings-openpgp-key-detail = Signera din e-post och läs e-post som krypterats för dig. Skapa en nyckel, eller importera din som en .asc-, .gpg- eller .key-fil.
settings-openpgp-create = Skapa nyckel
settings-openpgp-creating = Skapar…
settings-openpgp-import = Importera…
settings-openpgp-import-prompt = Importera
settings-openpgp-import-button = Importera
settings-openpgp-cancel = Avbryt
settings-openpgp-passphrase = Lösenfras för { $file }
settings-openpgp-passphrase-detail = Nyckeln är skyddad med en lösenfras. Nimbra frågar efter den en gång och sparar nyckeln i { -secrets }, aldrig filen eller dess lösenfras.
settings-openpgp-passphrase-placeholder = Lösenfras
settings-openpgp-fingerprint = Fingeravtryck { $fingerprint }
settings-openpgp-details = { $algorithm }, skapad { $created }
settings-openpgp-details-expires = { $algorithm }, skapad { $created }, går ut { $expires }
settings-openpgp-public = Offentlig nyckel
settings-openpgp-public-detail = Dela den så att andra kan skicka krypterad e-post till dig och kontrollera din signatur.
settings-openpgp-export = Exportera…
settings-openpgp-backup = Säkerhetskopiera hemlig nyckel
settings-openpgp-backup-detail = Den som har filen kan läsa e-post som krypterats för dig och signera i ditt namn. Förvara den på ett säkert ställe.
settings-openpgp-backup-button = Säkerhetskopiera…
settings-openpgp-backup-passphrase = Lösenfras för säkerhetskopian
settings-openpgp-backup-passphrase-detail = Skyddar filen. Du behöver den för att importera nyckeln igen. Lämna fältet tomt för att spara nyckeln utan lösenfras.
settings-openpgp-backup-file = hemlig
settings-openpgp-save = Spara…
settings-openpgp-saved = Sparade { $name }.
settings-openpgp-not-saved = Filen kunde inte sparas: { $error }
settings-openpgp-remove = Ta bort
settings-openpgp-remove-ask = Vill du ta bort OpenPGP-nyckeln för { $address }?
settings-openpgp-remove-detail = E-post som krypterats för den går inte att öppna på din { -device } förrän du importerar den igen. Säkerhetskopiera den först om det här är dess enda kopia.
settings-openpgp-scheme = Ny e-post använder
settings-openpgp-scheme-detail = Kontot har ett S/MIME-certifikat och en OpenPGP-nyckel. Välj vilket nya meddelanden signeras och krypteras med.
settings-openpgp-sign = Signera nya meddelanden med OpenPGP
settings-openpgp-sign-detail = Mottagarna kan se att meddelandet är från dig och inte har ändrats.
settings-openpgp-encrypt = Kryptera nya meddelanden med OpenPGP
settings-openpgp-encrypt-detail = Bara mottagare vars OpenPGP-nyckel Nimbra har kan läsa dem.
settings-openpgp-unreadable = Filen är ingen OpenPGP-nyckel.
settings-openpgp-wrong-passphrase = Lösenfrasen låser inte upp nyckeln.
settings-openpgp-no-secret = Det är en offentlig nyckel. Importera den hemliga nyckeln för att signera och läsa krypterad e-post.
settings-openpgp-not-for-address = Nyckeln gäller en annan adress än kontots.
settings-openpgp-unusable = Nyckeln har gått ut, har återkallats eller kan inte användas.
settings-openpgp-keychain = Nyckeln kunde inte sparas i { -secrets }.
settings-openpgp-not-created = Nyckeln kunde inte skapas: { $error }
settings-openpgp-people = Andras OpenPGP-nycklar
settings-openpgp-people-detail = Nycklarna som Nimbra krypterar e-post till andra med och kontrollerar deras signaturer med.
settings-openpgp-people-import-title = Importera en offentlig nyckel
settings-openpgp-people-empty = Inga nycklar än
settings-openpgp-people-empty-detail = Nimbra lägger till en när du importerar den, hittar den medan du skriver eller lägger till den från ett meddelande.
settings-openpgp-people-added =
    { $count ->
        [one] Lade till { $count } nyckel.
       *[other] Lade till { $count } nycklar.
    }
settings-openpgp-origin-imported = Importerad
settings-openpgp-origin-autocrypt = Från deras e-post
settings-openpgp-origin-wkd = Från deras domän
settings-openpgp-origin-keyserver = Från keys.openpgp.org
settings-openpgp-origin-attached = Bifogad i ett meddelande
settings-openpgp-origin-manual = Tillagd av dig
settings-openpgp-trust-unverified = Ej verifierad
settings-openpgp-trust-verified = Verifierad
settings-openpgp-trust-changed = Ändrad
settings-openpgp-verify = Verifiera…
settings-openpgp-verify-ask = Jämför fingeravtrycket med { $address }
settings-openpgp-verify-detail = Be personen läsa upp sitt för dig, på plats eller i ett samtal. Markera det som verifierat bara om varje grupp stämmer.
settings-openpgp-mark-verified = Markera som verifierad
settings-openpgp-remove-key-ask = Vill du ta bort nyckeln för { $address }?
settings-openpgp-remove-key-detail = E-post till { $address } kan inte krypteras förrän Nimbra har en nyckel för adressen igen.
settings-attachment-reminder = Påminnelse om bilaga
settings-attachment-reminder-detail = Frågar innan du skickar om meddelandet nämner en bilaga men saknar en.
settings-compose-in-window = Öppna nya meddelanden och svar i ett nytt fönster
