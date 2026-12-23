# Settings › General

settings-language = Språk
settings-language-detail = Menyer, innstillinger og varsler. System bruker språket som er valgt på { -device }.
settings-language-system = System

# The sections, in the sidebar and as each page's title.
settings-tab-general = Generelt
settings-tab-accounts = Kontoer
settings-tab-appearance = Utseende
settings-tab-reading = Lesing
settings-tab-composing = Skriving
settings-tab-notifications = Varslinger
settings-tab-privacy = Personvern og sikkerhet
settings-tab-assistants = Assistenter MCP
settings-tab-shortcuts = Snarveier
settings-tab-about = Om
settings-tab-diagnostics = Diagnose
settings-sections-a11y = Deler av innstillingene

settings-cancel = Avbryt

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Uten navn
settings-address-name-placeholder = Ola Nordmann
settings-always-bcc-placeholder = arkiv@example.com
settings-alias-name-placeholder = Navn
settings-search = Søk i innstillinger
settings-shortcuts-search = Søk i snarveier

# Settings search results.
settings-search-empty = Ingen samsvarende innstillinger

# Settings › Diagnostics

settings-diagnostics-detail = En rapport om hvordan Nimbra har det, til hjelp med et problem, for eksempel en konto som ikke blir ferdig med å laste inn. Den lages på denne datamaskinen og går ingen steder før du sender eller kopierer den. Adresser, passord og pålogginger er skjult, og ingen av e-postene dine er med.
settings-diagnostics-making = Lager rapporten…
settings-diagnostics-email = Send e-post til brukerstøtte
# { $address } is support's email address.
settings-diagnostics-emailed = En melding til { $address } er åpen i hovedvinduet, med rapporten vedlagt. Skriv hva som skjedde, og send den.
settings-diagnostics-copy = Kopier
settings-diagnostics-copied = Kopiert. Lim den inn i en melding til { $address } eller i en rapport på GitHub.
settings-diagnostics-log = Vis loggfil
settings-diagnostics-refresh = Oppdater
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = En rapport om hvordan Nimbra har det, til hjelp med et problem, for eksempel en konto som ikke blir ferdig med å laste inn. Den lages på denne datamaskinen og går ingen steder før du sender eller kopierer den.
settings-diagnostics-private = Adresser, passord og pålogginger er skjult, og ingen av e-postene dine er med.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Rapport laget
settings-diagnostics-mailbox = Vist postkasse
settings-diagnostics-state-sample = Eksempel-e-post
settings-diagnostics-state-signed-out = Logget ut
settings-diagnostics-state-signing-in = Logger på
settings-diagnostics-state-loading = Laster inn
settings-diagnostics-state-loaded = Lastet inn
settings-diagnostics-state-failed = Mislyktes
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Venter på serveren, 1 forsøk
       *[other] Venter på serveren, { $count } forsøk
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Ingen kontoer ennå
settings-diagnostics-shown = Vist
settings-diagnostics-all-kept = Alt lagret
settings-diagnostics-downloading = Laster ned
settings-diagnostics-paused = Satt på pause
settings-diagnostics-stopped = Stoppet
settings-diagnostics-not-started = Ikke startet
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } samtale
       *[other] { $count } samtaler
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = tilbake til { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Siste feil: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Venter på å bli sendt
settings-diagnostics-changes =
    { $n ->
        [one] { $count } endring
       *[other] { $count } endringer
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Stoppet én gang
       *[other] Stoppet { $count } ganger på rad
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Siste forsøk: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Logg
settings-diagnostics-lines =
    { $n ->
        [one] { $count } linje
       *[other] { $count } linjer
    }
settings-diagnostics-no-log = Det finnes ingen logg på dette systemet.
settings-diagnostics-log-empty = Loggen er tom.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Bryt linjer
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Tøm logg
settings-diagnostics-clear-title = Tømme loggen?
settings-diagnostics-clear-detail = Nimbras logg på denne datamaskinen tømmes, og nye linjer starter fra nå. Dette kan ikke angres.
settings-diagnostics-clear-confirm = Tøm
settings-diagnostics-clear-failed = Loggen kunne ikke tømmes.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Blokkerte avsendere
settings-blocked-what = E-posten deres går rett til etiketten Blokkert, markeres som lest og varsler aldri.
settings-blocked-how = For å blokkere noen åpner du meldingen deres og velger Blokker i meldingens ⋯-meny.
settings-blocked-none = Ingen er blokkert
settings-blocked-unblock = Opphev blokkering
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Ingen

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS gjorde ikke Nimbra til standard e-postprogram. Prøv igjen om et øyeblikk.
        [windows] Windows gjorde ikke Nimbra til standard e-postprogram. Prøv igjen om et øyeblikk.
       *[linux] Systemet ditt gjorde ikke Nimbra til standard e-postprogram. Prøv igjen om et øyeblikk.
    }

# The dialog before removing an account.
settings-sign-out = Logg av
# { $email } is the account's address.
settings-sign-out-title = Vil du logge av { $email }?
settings-sign-out-detail = Nimbra logger av kontoen og sletter e-posten fra denne { -device }. E-posten på tjeneren og de andre kontoene dine forblir som de er.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Slå av konto
settings-account-turn-on = Slå på konto
# The switch's tip when the account is the only one on.
settings-account-last-on = Minst én konto forblir slått på

# Settings › General

settings-login = Åpne Nimbra ved pålogging
settings-check-every = Se etter ny e-post
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Lagre vedlegg i
settings-save-downloads = Nedlastinger
# The choice that picks a folder (before one is picked).
settings-save-other = Annen…
settings-save-ask = Spør hver gang
# The button of the system's folder picker.
settings-save-choose = Velg
# { $folder } is the folder's name.
settings-save-ask-detail = Spør for hver fil, med start i { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Vis Nimbra i menylinjen
       *[other] Behold Nimbra i systemstatusfeltet
    }
settings-tray-detail =
    { $os ->
        [macos] Åpne Nimbra, se etter e-post eller avslutt fra symbolet i menylinjen.
       *[other] Når du lukker vinduet, kjører Nimbra videre i systemstatusfeltet, ser etter e-post og varsler deg. Avslutt fra symbolets meny.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Skrivebordet ditt har ikke noe systemstatusfelt Nimbra kan ligge i, så Nimbra avsluttes når du lukker vinduet.
settings-auto-update = Oppdater automatisk
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Ser etter en ny versjon på nimbra.me med noen timers mellomrom, laster den ned i bakgrunnen og ber deg starte på nytt. Sjekken sender ikke noe annet enn forespørselen.
        [windows] Ser etter en ny versjon blant Nimbras utgivelser på GitHub med noen timers mellomrom, laster den ned i bakgrunnen og ber deg starte på nytt. Sjekken sender ikke noe annet enn forespørselen.
       *[linux] Ser etter en ny versjon på nimbra.me med noen timers mellomrom og tilbyr den. Systemet ditt installerer den fra Nimbras pakkekilde, og så starter du på nytt. Sjekken sender ikke noe annet enn forespørselen.
    }
settings-mail-app = Standard e-postprogram
settings-mail-app-make-default = Gjør til standard
settings-mail-app-windows = Åpner Innstillinger i Windows, der du velger Nimbra for e-post.

# Settings › Accounts

settings-account-add = Legg til konto
settings-no-account = Ingen konto ennå
settings-drag-to-reorder = Dra for å endre rekkefølge
# Tooltips of an account's photo.
settings-account-choose-picture = Velg et bilde
settings-account-remove-picture = Fjern bilde
settings-account-sign-in-again = Logg på igjen
settings-account-sign-in-again-tip = Logg på med et nytt passord eller en ny API-nøkkel
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nytt token
settings-account-new-token-tip = Logg på med et nytt API-token
settings-account-photo-sign-in-tip = For å vise Microsoft-bildet ditt
settings-account-photo-microsoft = Vis Microsoft-bildet ditt
settings-account-photo-microsoft-detail = Klikk på Logg på igjen ovenfor så Microsoft deler det. Inntil da kan du velge et eget bilde.
settings-account-photo-google = Vis Google-bildet ditt
settings-account-photo-google-detail = Gi tilgang til den grunnleggende profilen din én gang i nettleseren, med den samme kontoen.
settings-account-photo-allow = Tillat
settings-account-photo-letter = En bokstav i stedet for bildet ditt?
settings-account-photo-letter-detail = Google gir alle apper dette bildet. Ditt eget krever at People API er på i Nimbras Google Cloud-prosjekt.
settings-account-photo-check-again = Sjekk igjen
settings-account-photo-none = Google har ikke noe bilde for denne kontoen
settings-account-photo-none-detail = Hvis du har valgt et, kan det hende Workspace-administratoren din holder det skjult for apper.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = System
settings-theme-light = Lyst
settings-theme-dark = Mørkt
settings-colors = Farger
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Egendefinert
settings-custom-start = Start fra
settings-custom-start-detail = Kopierer et setts lyse og mørke farger, så du kan endre dem derfra
settings-custom-start-pick = Velg…
settings-custom-editing = Redigerer
settings-custom-editing-detail = Det lyse og det mørke temaet har hver sine farger
settings-custom-background = Bakgrunn
settings-custom-text = Tekst
settings-custom-sidebar = Sidefelt
settings-custom-sidebar-text = Sidefeltets tekst
settings-custom-icons = Ikoner i sidefeltet
settings-custom-icons-detail = Mapper og etiketter i hver sin farge, eller alle i sidefeltets tekstfarge
settings-custom-icons-color = Flerfarget
settings-custom-icons-plain = Én farge
settings-custom-accent = Aksent
settings-custom-gradient-end = Slutten av overgangen
settings-custom-alert = Slett og varsler
settings-custom-star = Stjerner og påminnelser
settings-custom-done = Ferdig
settings-custom-hex-detail = En hex-farge, eller en av disse
settings-custom-low-contrast = Noe tekst kan være vanskelig å lese på bakgrunnen
settings-custom-send = Send
settings-interface-size = Grensesnittstørrelse
settings-interface-size-detail = Alt i vinduene til Nimbra ({ -alt }{ -mod }+ og { -alt }{ -mod }−)
settings-follow-text-size = Følg systemets tekststørrelse
settings-follow-text-size-detail = Grensesnittstørrelsen vokser med tekststørrelsen som er valgt i systemets tilgjengelighetsinnstillinger
settings-text-size = Tekststørrelse i e-post
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Teksten i e-postene dine: { $size } ({ -mod }+ og { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Økt tegner tekst og kanter kraftigere. System følger systemets tilgjengelighetsinnstillinger.
settings-contrast-system = System
settings-contrast-increased = Økt
settings-scrollbars = Vis rullefelt
settings-scrollbars-detail = Et felt ved hver liste og e-post som kan rulles, så du ser hvor du er og kan dra for å flytte deg.
settings-app-icon = Appsymbol
settings-inbox-type = Innbokstype
settings-inbox-default = Standard
settings-inbox-starred-first = Stjernemerket først
settings-reading-pane = Leserute
settings-pane-right = Til høyre for listen
settings-pane-no-split = Ingen deling
settings-density = Tetthet
settings-density-default = Standard
settings-density-comfortable = Luftig
settings-density-compact = Kompakt
settings-separation = Mellom meldinger
settings-separation-none = Ingenting
settings-separation-lines = Linjer
settings-separation-stripes = Striper
settings-subject-own-line = Emne på egen linje
settings-subject-own-line-detail = I meldingslisten står starten av e-posten under emnet.
settings-two-line-preview = Forhåndsvisning på to linjer
settings-two-line-preview-detail = Under emnet tar starten av e-posten to linjer, i høyden av én.
settings-unread-stand-out = La uleste e-poster skille seg ut
settings-unread-stand-out-detail = Uleste e-poster i fet skrift, leste mer dempet.
settings-account-colors = Kontofarger
settings-account-colors-detail = I en liste med flere kontoer, som Alle innbokser, viser en smal stolpe til venstre for hver e-post kontoens farge.
settings-inbox-zero = Tom innboks
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol og måne
settings-inbox-zero-classic = Klassisk
settings-row-buttons = Knapper på en samtale, opptil fire
settings-row-button-done = Merk som ferdig
settings-row-button-snooze = Utsett
settings-row-button-remind = Påminn meg hvis det ikke kommer svar
settings-row-button-read = Merk som lest eller ulest
settings-row-button-star = Stjernemerk
settings-row-button-trash = Flytt til papirkurven
settings-row-button-spam = Rapporter søppelpost
settings-newest-first = Nyeste melding først
settings-newest-first-detail = Samtaler åpnes med den nyeste meldingen øverst.
settings-conversations = Grupper meldinger i samtaler
settings-conversations-detail = Svar står samlet på én rad. Slått av viser listen hver e-post for seg.
settings-pictures = Profilbilder

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Liten
settings-text-size-default = Standard
settings-text-size-medium = Middels
settings-text-size-large = Stor
settings-text-size-extra-large = Ekstra stor
settings-text-size-huge = Svært stor
settings-text-size-largest = Størst
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tekststørrelse: { $size }
settings-text-size-back-to-default = Tilbake til standard

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatisk
settings-app-icon-nimbra-light = Nimbra lys
settings-app-icon-nimbra-dark = Nimbra mørk
settings-app-icon-daybreak = Daggry
settings-app-icon-borealis = Nordlys
settings-app-icon-ember = Glød
settings-app-icon-tide = Tidevann
settings-app-icon-graphite = Grafitt
settings-app-icon-paper = Papir
settings-app-icon-full-moon = Fullmåne
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luksus
settings-app-icon-blue-moon = Blåmåne
settings-app-icon-lunar-tide = Månetidevann
settings-app-icon-starlight = Stjernelys
settings-app-icon-detail = Vises i { -dock }, også når Nimbra er lukket.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakter
settings-apple-contacts = Apple Kontakter
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Prøv igjen
settings-contacts-allow = Gi tilgang
settings-contacts-open-settings = Åpne Systeminnstillinger
settings-encrypted-dns = Kryptert DNS
settings-encrypted-dns-detail = Bildeoppslag går til 1.1.1.1 via HTTPS.

# Settings › Reading

settings-mark-read = Marker som lest
settings-mark-read-opened = Når den åpnes
settings-mark-read-after =
    { $n ->
        [one] Etter { $n } sekund
       *[other] Etter { $n } sekunder
    }
settings-mark-read-manually = Manuelt
settings-space-next-unread = Mellomrom åpner neste uleste
settings-space-next-unread-detail = På slutten av en melding går mellomrom videre til neste uleste samtale.
settings-original = Vis original formatering
settings-original-detail = Trykk ⇧V for å bytte for én melding.
settings-images = Last inn eksterne bilder
settings-images-detail = Bilder kan fortelle avsendere at du har åpnet e-posten deres.
settings-images-from = Last alltid inn bilder fra
settings-images-from-what = Eksterne bilder fra dem lastes inn selv når bilder er slått av, når e-posten beviser at den kommer fra dem.
settings-images-from-how = Velg «Alltid fra» under «Last inn bilder» i en av e-postene deres for å legge til en avsender eller et domene.
settings-images-from-none = Ingen ennå
settings-images-from-remove = Fjern
settings-reader-images = Vis bilder i lesevisning
settings-reader-images-detail = Slå av for ren lesing. En e-post med bilder kan fortsatt vise dem.
settings-dark-emails = Gjør e-poster mørke i mørkt tema
settings-dark-emails-detail = Bilder beholder fargene sine.

# Settings › Composing

settings-undo-send = Angre sending
settings-undo-send-off = Av
settings-quote = Ta med originalen i svar
settings-done-after-answer = Marker som ferdig etter svar eller videresending
settings-done-after-answer-detail = Når den er sendt, forlater samtalen innboksen, som med Ferdig.
settings-send-from = Send nye meldinger fra
settings-send-from-detail = Brukes i Alle innbokser og for lenker fra andre apper. I en enkelt konto brukes kontoens egen adresse.

# Settings › Composing › Addresses

settings-addresses = Adresser
settings-addresses-no-account = Legg til en konto for å sende fra de andre adressene dens.
settings-addresses-account = Konto
settings-addresses-account-gmail = Adressene denne kontoen kan sende fra, slik Gmail viser dem.
settings-addresses-account-jmap = Adressene denne kontoen kan sende fra, slik tjeneren viser dem, og de du legger til.
settings-addresses-account-other = Andre adresser denne kontoen sender fra. Et svar sendes fra den adressen meldingen ble sendt til.
settings-addresses-name = Navnet ditt
settings-addresses-name-detail = E-post fra denne adressen sendes med det, som i «Ola Nordmann <ola@nordmann.no>». La feltet stå tomt for å sende bare adressen.
settings-always-bcc = Alltid blindkopi
settings-always-bcc-detail = Hver melding denne kontoen sender, også svar og videresendinger, går til disse adressene som blindkopi. Skill dem med komma. Fjern en fra en melding i feltet Blindkopi.
# { $address } is where replies go.
settings-addresses-reply-to = Svar går til { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Fra Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Fra { $server }
settings-addresses-gmail-default = Nye meldinger starter fra den, som i Gmail.
settings-addresses-remove = Fjern adresse
settings-addresses-unaligned = Gmail sender den fra sine egne tjenere, så noen mottakere kan behandle den som søppelpost. I Gmail kan du sende den via SMTP-tjeneren til adressen, eller legge Gmail til i SPF og DKIM for domenet.
settings-addresses-add-gmail = Legg til en adresse
settings-addresses-add-gmail-detail = Gmail sjekker først at den er din. Nimbra henter den når den er klar.
settings-addresses-open-gmail = Åpne innstillingene i Gmail
settings-addresses-add = Legg til
# Under the card of addresses.
settings-addresses-caption-gmail = Disse kommer fra Send e-post som i Gmail og holdes i takt med den. Gmail sender fra en adresse først når den er bekreftet der.
settings-addresses-caption-jmap = Legg først til adressen som en identitet i innstillingene hos leverandøren din. Nimbra henter den når den er klar, og sender fra en innskrevet adresse bare når en identitet dekker den.
settings-addresses-caption-other = Sett først opp adressen hos e-postleverandøren din. Nimbra sender fra den via tjeneren til denne kontoen, og en tjener som ikke kjenner den, kan avvise meldingen eller sende den fra din egen adresse.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Det er ikke en e-postadresse.
settings-addresses-own-address = Det er kontoens egen adresse.
settings-addresses-already-there = Den adressen er der allerede.

# Settings › Composing › Signatures

settings-signatures = Signaturer
settings-signatures-by-address = Signaturer etter adresse
settings-signature-gmail-own = Gmail har en signatur for denne adressen. Bruk den som standard for kontoen.
settings-signature-use-gmail = Bruk den fra Gmail
settings-signature-use-gmail-tip = Legger til signaturen Gmail har for denne adressen
settings-signature-account-default = Standard for kontoen
settings-signature-none = Ingen signatur
settings-signatures-no-account = Legg til en konto for å gi den signaturer.
settings-signatures-account = Hver konto har sine signaturer, pluss de som deles med alle.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = En konto kan ha { $n } signaturer.
settings-signature-new = Ny signatur
settings-signature-sent-with = Sendt med Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Standard
settings-signature-make-default = Gjør til standard
settings-signature-none-detail-empty = Meldinger fra denne kontoen har ingen signatur. Lag en med Ny signatur.
settings-signature-none-detail = Meldinger fra denne kontoen starter uten signatur. Velg en i redigeringsvinduet når du vil.
settings-signature-shared = Bruk i alle kontoer
settings-signature-shared-detail = Den samme signaturen i alle kontoene dine. En endring her vises i alle.
# Over the signature's name field (shown in capitals).
settings-signature-name = Navn
settings-signature-delete = Slett signatur
# The editor's three forms.
settings-signature-text = Tekst
settings-signature-html = HTML
settings-signature-preview = Forhåndsvisning
settings-signature-mode-a11y = Signaturformat
settings-signature-text-hint = Formatert som en melding: { -mod }B, { -mod }I, { -mod }U og { -mod }K for lenker.
settings-signature-html-hint = Skript, skjemaer og usikre lenker fjernes når den lagres.
settings-signature-preview-hint = Bilder lagres på denne { -device }.
settings-signature-refresh-images = Oppdater bilder
settings-signature-ai-tip = Lag den med skrivehjelp
settings-signature-ai-placeholder = Beskriv signaturen din: navn, tittel, telefon, lenker…
settings-signature-ai-change = Be om en endring: mindre, en lenke, to kolonner…
settings-signature-ai-hint = Si hva den skal ha: navn, tittel, firma, telefon, nettsted og farger. For en logo, oppgi https://-adressen. Hvert svar erstatter signaturen, og Angre henter tilbake den forrige.
settings-signature-ai-go = Lag
settings-signature-ai-stop = Stopp
settings-signature-ai-writing = Skriver signaturen din…
settings-signature-ai-notice = Dette sender det du ber om, og signaturen du har, til { $provider } på deres vilkår. Du blir bare spurt én gang.
settings-signature-ai-undo = Angre
settings-signature-ai-undo-tip = Tilbake til signaturen fra før skrivehjelpen endret den
settings-signature-html-only = Denne signaturen har HTML som tekstredigeringen ikke kan beholde. Rediger den i HTML.
settings-signature-edit-html = Rediger i HTML
settings-signature-empty = Denne signaturen er tom.
settings-signature-placeholder = Skriv signaturen din…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Bilde
settings-signature-picture-detail = En logo eller et bilde: PNG, JPEG, GIF eller WebP. Det ligger inne i hver melding, ikke som vedlegg. Det settes inn ved markøren: dra det for å flytte det, og klikk på det for å endre størrelsen.
settings-signature-picture-add = Legg til bilde…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Legger til…
# The Open dialog's button.
settings-signature-picture-prompt = Velg
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Filen kunne ikke leses.
settings-signature-picture-too-large = Filen er over 10 MB. Velg en mindre.
settings-signature-picture-not-picture = Nimbra kan ikke bruke den filen. Velg et PNG-, JPEG-, GIF- eller WebP-bilde.
settings-signature-picture-too-detailed = Bildet er for detaljert for en signatur. En enklere logo fungerer best.
settings-signature-picture-not-saved = Bildet kunne ikke lagres på denne { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Vil du slette «{ $name }»?
settings-signature-delete-shared = Den er delt, så alle kontoer mister den. Meldinger som allerede er sendt, og utkast beholder den som den er.
settings-signature-delete-detail = Nye meldinger kan ikke lenger bruke den. Meldinger som allerede er sendt, og utkast beholder den som den er.
settings-signature-delete-confirm = Slett

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Taster som
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Én endret fra { $preset }
       *[other] { $n } endret fra { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Vil du tilbakestille alle snarveier?
settings-shortcuts-reset-confirm = Tilbakestill
settings-shortcuts-reset-own =
    { $n ->
        [one] Den ene snarveien du endret, får tilbake sine egne taster.
       *[other] De { $n } snarveiene du endret, får tilbake sine egne taster.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Den ene snarveien du endret, får tilbake tastene fra { $preset }.
       *[other] De { $n } snarveiene du endret, får tilbake tastene fra { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Vil du bruke snarveiene fra { $preset }?
settings-shortcuts-preset-confirm = Bruk { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Den ene snarveien du endret, får også tastene fra { $preset }.
       *[other] De { $n } snarveiene du endret, får også tastene fra { $preset }.
    }

# Settings › Notifications

settings-notify = Varsle meg om ny e-post
settings-mute-new-mail = Slå av varsler om ny e-post
settings-mute-spaces = Demp områder
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Slått av for Nimbra i { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Send test
settings-notification-testing = Venter på systemet …
settings-notification-failed = Kunne ikke sende et varsel. Sjekk systeminnstillingene.
settings-guide-ask = Tillat varsler om ny e-post
settings-guide-ask-detail = Din { -device } spør om Nimbra kan sende deg varslinger.
settings-guide-allow = Be om tillatelse
settings-guide-prompt = Venter på tillatelse
settings-guide-prompt-detail = Velg «Tillat» i forespørselen fra { -os }.
settings-guide-checking = Sjekker varslingsinnstillingene …
settings-guide-bundle = Åpne Nimbra.app for å konfigurere varslinger.
settings-guide-unavailable = Fikk ikke tilgang til varslingsinnstillingene
settings-guide-manual = Åpne Systeminnstillinger › Varslinger › Nimbra, og kom så tilbake hit.
settings-guide-blocked = Varslinger er slått av for Nimbra på denne { -device }
settings-guide-still-blocked = Varslinger er fortsatt slått av i Systeminnstillinger
settings-guide-still-quiet = Bannere er fortsatt slått av i Systeminnstillinger
settings-guide-allow-detail = Slå på «Tillat varslinger» i Systeminnstillinger › Varslinger › Nimbra. Kom tilbake hit for å teste.
settings-guide-quiet = Bannere er slått av
settings-guide-banner-detail = Velg «Bannere» eller «Varsler» i Systeminnstillinger › Varslinger › Nimbra. Kom tilbake hit for å teste.
settings-guide-open = Åpne Systeminnstillinger
settings-guide-check = Sjekk igjen
settings-guide-ready = Varslinger er tillatt
settings-guide-sample = Dette er et testvarsel fra Nimbra.
settings-guide-test-detail = Send et testbanner uten å bruke e-posten din.
settings-guide-confirm = Så du testbanneret?
settings-guide-seen = Ja, jeg så det
settings-guide-not-seen = Nei
settings-guide-done = Varslinger fungerer
settings-guide-missing = Sjekk Fokus og bannere
settings-guide-focus = Sjekk i Kontrollsenter om en fokusmodus demper Nimbra. Velg «Bannere» eller «Varsler» i Systeminnstillinger › Varslinger › Nimbra. Prøv så igjen.
settings-notify-about = Varsle om
settings-notify-inbox = Innboks
settings-notify-all-folders = Alle mapper
settings-notify-all-folders-detail = Også dine egne mapper og etiketter. Aldri Søppelpost, Papirkurv eller Sendt.
settings-sound = Spill av en lyd
settings-sound-hear = Hør den
settings-notification-pictures = Vis avsenderbilder
settings-notification-buttons = Knapper i varsler
settings-badge = Merke på appsymbolet
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Vis antall uleste i menylinjen
settings-menu-bar-count-off = Slå på Vis Nimbra i menylinjen under Generelt for å bruke dette.
settings-badge-counts = Tall i merket
settings-badge-spaces = Områder i merket

# Settings › Privacy & Security

settings-mail-here = E-post på denne { -device }
settings-keep-mail = Behold e-post på denne { -device } i
settings-keep-mail-every = For alle kontoer. En konto kan ha sitt eget valg på siden sin under Kontoer.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } uke
       *[other] { $n } uker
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
settings-clear = Slett e-post lagret på denne { -device }
settings-clear-detail = E-posten din blir på tjeneren og lastes ned igjen ved behov.
settings-clear-detail-contacts = E-posten din blir på tjeneren og lastes ned igjen ved behov. Det Nimbra har lagret fra Apple Kontakter, slettes også, og Apple Kontakter slås av.
settings-clear-button = Slett
# Privacy's Clear: every account's mail.
settings-clear-all-button = Slett alt
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Klikk igjen for å slette
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Brukt på denne { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } i 1 konto
       *[other] { $messages } i { $accounts } kontoer
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } melding
       *[other] { $count } meldinger
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Denne kontoen · { $size }
settings-storage-other-accounts = Andre kontoer · { $size }
settings-storage-other-apps = Andre apper · { $size }
settings-storage-free = Ledig · { $free } av { $total }
settings-usage-counts = Anonym brukstelling
settings-usage-counts-detail = Hver oppstart sender én telling med versjonen av appen og { -os }: ingen ID, ingen adresse, ingenting om e-posten din. Den forteller oss hvor mange som bruker Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Kryptert på disken
settings-fact-encrypted-detail =
    { $os ->
        [macos] E-post på denne { -device } er låst med en nøkkel som bare ligger i nøkkelringen din.
        [windows] E-post på denne { -device } er låst med en nøkkel som bare ligger i Legitimasjonsbehandling i Windows.
       *[linux] E-post på denne { -device } er låst med en nøkkel som bare ligger i påloggingsnøkkelringen din.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Pålogginger i nøkkelringen
        [windows] Pålogginger i Legitimasjonsbehandling
       *[linux] Pålogginger i nøkkelringen
    }
settings-fact-sign-ins-detail = Passord og pålogginger skrives aldri til en fil.
settings-fact-scopes = Bare det som trengs
settings-fact-scopes-detail = Nimbra ber om å lese, organisere og sende. Permanent sletting spør én gang.
settings-fact-safe = E-post vises trygt
settings-fact-safe-detail = Skript kjøres aldri, og lenker åpnes i nettleseren. Eksterne bilder, som kan fortelle avsendere at du har åpnet e-posten deres, velger du selv i Innstillinger › Lesing.
settings-shortcuts-how = Klikk på en snarvei for å endre den. Esc avbryter.
settings-shortcuts-search-clear = Tøm
settings-shortcuts-no-match = Ingen samsvarende snarveier
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Ingenting heter «{ $query }». Prøv et annet ord.
settings-shortcuts-reset-all = Tilbakestill alle snarveier
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Skriv en snarvei
settings-shortcuts-no-key = Ingen tast
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Tilbakestill
settings-shortcuts-replace = Erstatt
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } og { $two }
settings-shortcuts-more = { $one }, { $two } og { $n } til
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Tastene ({ $key }) brukes nå av { $names }. Vil du ta dem tilbake?
settings-shortcuts-replace-question = { $key } brukes av { $names }. Vil du erstatte den?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Bruk en tast med ⌘ eller ⌃ her, så den aldri skriver i meldingen din.
       *[other] Bruk en tast med Ctrl her, så den aldri skriver i meldingen din.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } er { $name }, som ikke kan endres.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versjon { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versjon { $version } · { $status }
settings-about-restart = Start på nytt for å oppdatere
settings-about-update-now = Oppdater nå
settings-about-updating = Oppdaterer…
settings-about-check = Se etter oppdateringer
settings-about-checking = Sjekker…
settings-about-website = Besøk nettstedet
# Opens the newsletter question again.
settings-about-news = Få nytt fra Nimbra
settings-about-privacy = Personvern
settings-about-terms = Vilkår

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Bildet på en persons kort i kontaktene dine. Leses på denne { -device } og sendes aldri noe sted.
settings-source-business = Firmalogoer
settings-source-business-detail = Et firmas egen logo, bare på e-post som beviselig kommer derfra.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Bildet folk har valgt på Gravatar. Gravatar får en hash av adressen deres, som kan kobles til den, og IP-adressen din.
settings-source-website = Nettstedsikoner
settings-source-website-detail = Ikonet til nettstedet for avsenderens firma. Det nettstedet ser IP-adressen din.
settings-source-google = Google-ikoner
settings-source-google-detail = Det samme ikonet slik Google lagrer det, for nettsteder som avviser apper. Google ser avsenderens domene og IP-adressen din.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Bilde
settings-signature-image-alt = Bilde: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Rediger konto
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Navn
settings-account-nickname-detail = Vises i sidepanelet i stedet for adressen. Sendes aldri.
settings-account-color = Farge
settings-account-color-detail = Farger det valgte i sidepanelet mens denne kontoen vises.
settings-account-avatar-color = Avatarfarge
settings-account-avatar-color-detail = Bak initialene dine overalt der det ikke er bilde, også på e-posten din.
settings-mailbox-behaviors = Postkasseatferd
settings-mailbox-behavior = Postkasseatferd
settings-mailbox-archive = Arkiv
settings-mailbox-trash = Papirkurv
settings-mailbox-spam = Søppelpost
settings-mailbox-sent = Sendt
settings-mailbox-drafts = Utkast
settings-mailbox-server = Serverens standard
settings-mailbox-default = { $name } (standard)
settings-mailbox-all-mail = All e-post
settings-mailbox-gmail-detail = Arkivering kan også legge til en etikett. Gmail beholder sin egen Papirkurv, Søppelpost, Sendt og Utkast.
settings-mailbox-missing = Den valgte mappen finnes ikke lenger på serveren, så standarden brukes.
settings-mailbox-emptied = Tømming sletter alt i denne mappen for godt.
settings-mailbox-trash-title = Vil du bruke «{ $folder }» som Papirkurv?
settings-mailbox-spam-title = Vil du bruke «{ $folder }» som Søppelpost?
settings-mailbox-use-trash = Bruk som Papirkurv
settings-mailbox-use-spam = Bruk som Søppelpost
# The group title above signing in again.
settings-account-sign-in = Pålogging
settings-account-change-servers = Endre tjenere
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Innkommende { $incoming }, utgående { $outgoing }. Endre dem eller passordet: Nimbra sjekker dem før de lagres.
settings-account-token-detail = Logger på med et API-token fra Fastmail. Lag et nytt hvis det gamle sluttet å virke.
settings-account-password-detail = Logger på med passordet sitt eller en API-nøkkel.
settings-account-sign-in-microsoft = Logger på med Microsoft i nettleseren din.
settings-account-sign-in-google = Logger på med Google i nettleseren din.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Felles postbokser
settings-account-shared-detail = Postbokser du har full tilgang til i Microsoft 365, som support@. De vises under Felles i sidepanelet.
settings-account-shared-add = Legg til
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Sjekker…
settings-account-shared-remove = Fjern felles postboks
# The group title above the account's mail on this device.
settings-account-storage = Lagring
settings-account-storage-here = På denne { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, lagret siden { $date }
settings-account-storage-nothing = Ingenting lagret ennå
settings-account-clear = Slett e-posten til denne kontoen
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Frigjør omtrent { $size }. E-posten blir på tjeneren og lastes ned igjen ved behov. Kontoen forblir pålogget.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Laster inn…
settings-assistants-on = La assistenter bruke Nimbra
settings-assistants-on-detail = Claude, Cursor og andre apper som snakker MCP, kan nå kontoene du tillater nedenfor. Ingenting deles før du velger et nivå for en konto.
settings-assistants-accounts = Kontoer
settings-assistants-live = Bruker Nimbra nå
settings-assistants-off = Av
settings-assistants-read = Lese
settings-assistants-triage = Sortere
settings-assistants-drafts = Utkast
settings-assistants-send = Sende
settings-assistants-off-detail = Assistenter kan ikke se denne kontoen.
settings-assistants-read-detail = Assistenter kan søke i og lese e-posten og vedleggene i kontoen.
settings-assistants-triage-detail = Kan også arkivere, kaste, stjernemerke, gi etiketter og markere e-post som lest eller ulest.
settings-assistants-drafts-detail = Kan også skrive utkast. De lagres bare i Utkast.
settings-assistants-send-detail = Kan også be om å sende et utkast. Nimbra viser deg hver melding, og bare ditt ja sender den.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Filer på denne { -device }
settings-assistants-files-label = Legg ved i utkast
settings-assistants-files-none = Ingenting
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Velg mappe…
settings-assistants-files-any = Hvilken som helst fil
settings-assistants-files-none-detail = Assistenter kan bare legge ved filer fra e-posten din og tekstfiler de skriver selv.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Filer i { $folder } og mappene i den.
settings-assistants-files-any-detail = Hvilken som helst fil du kan åpne, unntatt skjulte filer og det systemet og apper holder for seg selv.
settings-assistants-files-any-warning = En assistent kan legge ved hvilken som helst av filene dine i et utkast, også når en e-post ber den om det. Se gjennom hver fil før du sender.
# The button of the system's folder picker.
settings-assistants-files-choose = Tillat
settings-assistants-connect-title = Koble til en assistent
settings-assistants-claude-code = Kjør dette én gang i en terminal for å legge til Nimbra i Claude Code.
settings-assistants-copy = Kopier
settings-assistants-copied = Kopiert. Lim det inn der assistenten ber om det.
settings-assistants-connect = Koble til
settings-assistants-disconnect = Koble fra
settings-assistants-connected = { $name } er koblet til Nimbra.
settings-assistants-not-connected = Legger til Nimbra i innstillingene til { $name }.
settings-assistants-not-installed = { $name } er ikke satt opp på denne datamaskinen ennå.
settings-assistants-restart-app = Koblet til. Start appen på nytt for å se Nimbra i den.
settings-assistants-removed = Koblet fra.
settings-assistants-status-connected = Tilkoblet
settings-assistants-status-ready = Ikke tilkoblet
settings-assistants-status-missing = Ikke installert
settings-assistants-other = En annen app
settings-assistants-other-detail = Gi denne kommandoen til en hvilken som helst app som kjører en lokal MCP-tjener.
settings-assistants-clients = Assistenter du har svart
settings-assistants-allowed = Tillatt
settings-assistants-refused = Ikke tillatt
settings-assistants-forget = Glem
settings-assistants-activity = Nylig aktivitet
settings-assistants-activity-all = All aktivitet
settings-assistants-clear = Slett aktivitet
settings-assistants-clear-detail = Fjerner loggen over hva assistentene har gjort. Det angrer ikke noe av det de gjorde.
settings-assistants-clear-button = Slett
settings-assistants-clear-armed = Klikk igjen for å slette
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } så på kontoene dine
settings-assistants-did-mailboxes = { $name } listet opp postbokser
settings-assistants-did-list = { $name } listet opp samtaler
settings-assistants-did-search = { $name } søkte i e-posten din
settings-assistants-did-read = { $name } leste en samtale
settings-assistants-did-open = { $name } så hva du har åpent
settings-assistants-did-attachments = { $name } så på vedlegg
settings-assistants-did-change = { $name } organiserte samtaler
settings-assistants-did-draft = { $name } skrev et utkast
settings-assistants-did-edit-draft = { $name } redigerte et utkast
settings-assistants-did-delete-draft = { $name } slettet et utkast
settings-assistants-did-send = { $name } ba om å sende et utkast
settings-assistants-no-activity = Ingenting ennå.
settings-assistants-was-refused = Avvist
settings-assistants-failed = Mislyktes
settings-assistants-facts = Personvern og sikkerhet
settings-assistants-fact-provider-title = E-posten din går til assistentens leverandør
settings-assistants-fact-provider = E-post som en assistent leser, behandles etter leverandørens vilkår. Nimbra trener aldri på e-posten din.
settings-assistants-fact-send-title = Du godkjenner hver melding
settings-assistants-fact-send = Ingenting sendes uten ditt ja i Nimbra, og du kan fortsatt angre det i noen sekunder etterpå.
settings-assistants-fact-never-title = Noe er alltid utenfor rekkevidde
settings-assistants-fact-never = Assistenter kan aldri slette e-post for godt, endre filtre eller innstillinger eller se påloggingene dine.
settings-assistants-fact-injection-title = E-post kan inneholde instrukser
settings-assistants-fact-injection = En e-post kan prøve å gi en assistent instrukser. Gi hver konto bare det nivået den trenger.
settings-sidebar = Sidepanel
settings-sidebar-inbox-stays = Med én konto er dette veien til innboksen din, så den blir.
settings-sidebar-hidden-row = Vis en rad for skjulte postbokser
settings-sidebar-hidden-row-detail = Avslutter en del med «4 skjult», så du kan vise dem en stund. Når det er av, slår du dem på igjen her.
settings-smime = S/MIME
settings-smime-certificate = Sertifikat
settings-smime-certificate-detail = Signer e-posten din og les e-post som er kryptert for deg. Importer sertifikatet ditt som en .p12- eller .pfx-fil.
settings-smime-import = Importer…
settings-smime-import-prompt = Importer
settings-smime-import-button = Importer
settings-smime-cancel = Avbryt
settings-smime-password = Passord for { $file }
settings-smime-password-detail = Passordet filen ble eksportert med. Nimbra oppbevarer sertifikatet i { -secrets }, aldri filen eller passordet.
settings-smime-password-placeholder = Passord
settings-smime-issued = Utstedt av { $issuer }, gyldig til { $date }
settings-smime-remove = Fjern
settings-smime-remove-ask = Vil du fjerne sertifikatet for { $address }?
settings-smime-remove-detail = E-post som er kryptert for det, kan ikke åpnes på denne { -device } før du importerer det igjen.
settings-smime-sign = Signer nye meldinger
settings-smime-sign-detail = Mottakerne kan se at meldingen er fra deg og ikke er endret.
settings-smime-encrypt = Krypter nye meldinger
settings-smime-encrypt-detail = Bare mottakere med et sertifikat kan lese dem. Nimbra får sertifikatet til en mottaker når vedkommende sender deg signert e-post.
settings-smime-unreadable = Filen kunne ikke leses.
settings-smime-wrong-password = Passordet åpner ikke filen.
settings-smime-no-key = Filen har et sertifikat, men ingen privat nøkkel. Eksporter den på nytt med nøkkelen.
settings-smime-not-for-mail = Dette sertifikatet er ikke for signering eller kryptering av e-post.
settings-smime-not-for-address = Dette sertifikatet gjelder en annen adresse enn kontoens.
settings-smime-expired = Dette sertifikatet har utløpt.
settings-smime-keychain = Sertifikatet kunne ikke lagres i { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Nøkkel
settings-openpgp-key-detail = Signer e-posten din og les e-post som er kryptert for deg. Opprett en nøkkel, eller importer din egen som en .asc-, .gpg- eller .key-fil.
settings-openpgp-create = Opprett nøkkel
settings-openpgp-creating = Oppretter…
settings-openpgp-import = Importer…
settings-openpgp-import-prompt = Importer
settings-openpgp-import-button = Importer
settings-openpgp-cancel = Avbryt
settings-openpgp-passphrase = Passordfrase for { $file }
settings-openpgp-passphrase-detail = Denne nøkkelen er beskyttet med en passordfrase. Nimbra spør om den én gang og oppbevarer nøkkelen i { -secrets }, aldri filen eller passordfrasen.
settings-openpgp-passphrase-placeholder = Passordfrase
settings-openpgp-fingerprint = Fingeravtrykk { $fingerprint }
settings-openpgp-details = { $algorithm }, opprettet { $created }
settings-openpgp-details-expires = { $algorithm }, opprettet { $created }, utløper { $expires }
settings-openpgp-public = Offentlig nøkkel
settings-openpgp-public-detail = Del den, så andre kan kryptere e-post til deg og sjekke signaturen din.
settings-openpgp-export = Eksporter…
settings-openpgp-backup = Sikkerhetskopier den hemmelige nøkkelen
settings-openpgp-backup-detail = Alle som har denne filen, kan lese e-post som er kryptert for deg, og signere som deg. Oppbevar den et trygt sted.
settings-openpgp-backup-button = Sikkerhetskopier…
settings-openpgp-backup-passphrase = Passordfrase for sikkerhetskopien
settings-openpgp-backup-passphrase-detail = Beskytter filen. Du trenger den for å importere nøkkelen igjen. La feltet stå tomt for å lagre nøkkelen uten.
settings-openpgp-backup-file = hemmelig
settings-openpgp-save = Lagre…
settings-openpgp-saved = Lagret { $name }.
settings-openpgp-not-saved = Filen kunne ikke lagres: { $error }
settings-openpgp-remove = Fjern
settings-openpgp-remove-ask = Vil du fjerne OpenPGP-nøkkelen for { $address }?
settings-openpgp-remove-detail = E-post som er kryptert for den, kan ikke åpnes på denne { -device } før du importerer den igjen. Ta en sikkerhetskopi først hvis dette er den eneste kopien.
settings-openpgp-scheme = Nye meldinger bruker
settings-openpgp-scheme-detail = Denne kontoen har både et S/MIME-sertifikat og en OpenPGP-nøkkel. Velg hva nye meldinger signeres og krypteres med.
settings-openpgp-sign = Signer nye meldinger med OpenPGP
settings-openpgp-sign-detail = Mottakerne kan se at meldingen er fra deg og ikke er endret.
settings-openpgp-encrypt = Krypter nye meldinger med OpenPGP
settings-openpgp-encrypt-detail = Bare mottakere som Nimbra har OpenPGP-nøkkelen til, kan lese dem.
settings-openpgp-unreadable = Den filen er ikke en OpenPGP-nøkkel.
settings-openpgp-wrong-passphrase = Passordfrasen låser ikke opp nøkkelen.
settings-openpgp-no-secret = Dette er en offentlig nøkkel. Importer den hemmelige nøkkelen for å signere og lese kryptert e-post.
settings-openpgp-not-for-address = Denne nøkkelen gjelder en annen adresse enn kontoens.
settings-openpgp-unusable = Denne nøkkelen har utløpt, er trukket tilbake eller kan ikke brukes.
settings-openpgp-keychain = Nøkkelen kunne ikke lagres i { -secrets }.
settings-openpgp-not-created = Nøkkelen kunne ikke opprettes: { $error }
settings-openpgp-people = Andres OpenPGP-nøkler
settings-openpgp-people-detail = Nøklene Nimbra krypterer e-post til andre med, og sjekker signaturene deres med.
settings-openpgp-people-import-title = Importer en offentlig nøkkel
settings-openpgp-people-empty = Ingen nøkler ennå
settings-openpgp-people-empty-detail = Nimbra legger til en når du importerer den, finner den mens du skriver, eller legger den til fra en melding.
settings-openpgp-people-added =
    { $count ->
        [one] La til { $count } nøkkel.
       *[other] La til { $count } nøkler.
    }
settings-openpgp-origin-imported = Importert
settings-openpgp-origin-autocrypt = Fra e-posten deres
settings-openpgp-origin-wkd = Fra domenet deres
settings-openpgp-origin-keyserver = Fra keys.openpgp.org
settings-openpgp-origin-attached = Vedlagt en melding
settings-openpgp-origin-manual = Lagt til av deg
settings-openpgp-trust-unverified = Ikke bekreftet
settings-openpgp-trust-verified = Bekreftet
settings-openpgp-trust-changed = Endret
settings-openpgp-verify = Bekreft…
settings-openpgp-verify-ask = Sammenlign dette fingeravtrykket med { $address }
settings-openpgp-verify-detail = Be vedkommende lese opp sitt for deg, ansikt til ansikt eller i en samtale. Merk det som bekreftet bare hvis hver gruppe stemmer.
settings-openpgp-mark-verified = Merk som bekreftet
settings-openpgp-remove-key-ask = Vil du fjerne nøkkelen for { $address }?
settings-openpgp-remove-key-detail = E-post til { $address } kan ikke krypteres før Nimbra har en nøkkel for adressen igjen.
settings-attachment-reminder = Påminnelse om vedlegg
settings-attachment-reminder-detail = Spør før sending når meldingen nevner et vedlegg, men ikke har noe.
settings-compose-in-window = Åpne nye meldinger og svar i et nytt vindu
