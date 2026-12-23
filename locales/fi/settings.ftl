# Settings › General

settings-language = Kieli
settings-language-detail = Valikot, asetukset ja ilmoitukset. Järjestelmä käyttää kieltä, joka on asetettu tässä { -device }.
settings-language-system = Järjestelmä

# The sections, in the sidebar and as each page's title.
settings-tab-general = Yleiset
settings-tab-accounts = Tilit
settings-tab-appearance = Ulkoasu
settings-tab-reading = Lukeminen
settings-tab-composing = Kirjoittaminen
settings-tab-notifications = Ilmoitukset
settings-tab-privacy = Yksityisyys ja suojaus
settings-tab-assistants = Avustajat MCP
settings-tab-shortcuts = Pikanäppäimet
settings-tab-about = Tietoja
settings-tab-diagnostics = Diagnostiikka
settings-sections-a11y = Asetusten osiot

settings-cancel = Peruuta

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Nimetön
settings-address-name-placeholder = Matti Meikäläinen
settings-always-bcc-placeholder = arkisto@example.com
settings-alias-name-placeholder = Nimi
settings-search = Hae asetuksia
settings-shortcuts-search = Hae pikanäppäimiä

# Settings search results.
settings-search-empty = Ei vastaavia asetuksia

# Settings › Diagnostics

settings-diagnostics-detail = Raportti Nimbran tilasta avuksi ongelmiin, kuten tiliin, jonka lataus ei valmistu. Se tehdään tällä tietokoneella eikä lähde minnekään, ennen kuin lähetät tai kopioit sen. Osoitteet, salasanat ja kirjautumiset on piilotettu, eikä siinä ole yhtään viestiäsi.
settings-diagnostics-making = Tehdään raporttia…
settings-diagnostics-email = Lähetä tukeen
# { $address } is support's email address.
settings-diagnostics-emailed = Viesti osoitteeseen { $address } on auki pääikkunassa raportti liitteenä. Kerro, mitä tapahtui, ja lähetä se.
settings-diagnostics-copy = Kopioi
settings-diagnostics-copied = Kopioitu. Liitä se viestiin osoitteeseen { $address } tai raporttiin GitHubissa.
settings-diagnostics-log = Näytä lokitiedosto
settings-diagnostics-refresh = Päivitä
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Raportti Nimbran tilasta avuksi ongelmiin, kuten tiliin, jonka lataus ei valmistu. Se tehdään tällä tietokoneella eikä lähde minnekään, ennen kuin lähetät tai kopioit sen.
settings-diagnostics-private = Osoitteet, salasanat ja kirjautumiset on piilotettu, eikä siinä ole yhtään viestiäsi.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Raportti tehty
settings-diagnostics-mailbox = Näytetty postilaatikko
settings-diagnostics-state-sample = Esimerkkiposti
settings-diagnostics-state-signed-out = Kirjauduttu ulos
settings-diagnostics-state-signing-in = Kirjaudutaan
settings-diagnostics-state-loading = Ladataan
settings-diagnostics-state-loaded = Ladattu
settings-diagnostics-state-failed = Epäonnistui
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Odottaa palvelinta, 1 yritys
       *[other] Odottaa palvelinta, { $count } yritystä
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Ei vielä tilejä
settings-diagnostics-shown = Näytetty
settings-diagnostics-all-kept = Kaikki tallessa
settings-diagnostics-downloading = Ladataan
settings-diagnostics-paused = Keskeytetty
settings-diagnostics-stopped = Pysähtynyt
settings-diagnostics-not-started = Ei aloitettu
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } keskustelu
       *[other] { $count } keskustelua
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = alkaen { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Viimeisin virhe: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Odottaa lähetystä
settings-diagnostics-changes =
    { $n ->
        [one] { $count } muutos
       *[other] { $count } muutosta
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Pysähtyi kerran
       *[other] Pysähtyi { $count } kertaa peräkkäin
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Viimeisin yritys: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Loki
settings-diagnostics-lines =
    { $n ->
        [one] { $count } rivi
       *[other] { $count } riviä
    }
settings-diagnostics-no-log = Tässä järjestelmässä ei ole lokia.
settings-diagnostics-log-empty = Loki on tyhjä.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Rivitä
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Tyhjennä loki
settings-diagnostics-clear-title = Tyhjennetäänkö loki?
settings-diagnostics-clear-detail = Nimbran loki tällä tietokoneella tyhjennetään, ja uudet rivit alkavat tästä hetkestä. Tätä ei voi kumota.
settings-diagnostics-clear-confirm = Tyhjennä
settings-diagnostics-clear-failed = Lokia ei voitu tyhjentää.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Estetyt lähettäjät
settings-blocked-what = Heidän viestinsä menevät suoraan Estetyt-tunnisteeseen luettuina, eivätkä ne koskaan aiheuta ilmoitusta.
settings-blocked-how = Jos haluat estää jonkun, avaa hänen viestinsä ja valitse viestin ⋯-valikosta Estä.
settings-blocked-none = Ketään ei ole estetty
settings-blocked-unblock = Poista esto
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Ei yhtään

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS ei asettanut Nimbraa oletussähköpostisovellukseksi. Yritä hetken päästä uudelleen.
        [windows] Windows ei asettanut Nimbraa oletussähköpostisovellukseksi. Yritä hetken päästä uudelleen.
       *[linux] Järjestelmäsi ei asettanut Nimbraa oletussähköpostisovellukseksi. Yritä hetken päästä uudelleen.
    }

# The dialog before removing an account.
settings-sign-out = Kirjaudu ulos
# { $email } is the account's address.
settings-sign-out-title = Kirjaudutaanko ulos tililtä { $email }?
settings-sign-out-detail = Nimbra kirjautuu ulos tililtä ja poistaa sen viestit, joita säilytetään tässä { -device }. Sen viestit palvelimella ja muut tilisi pysyvät ennallaan.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Laita tili pois päältä
settings-account-turn-on = Laita tili päälle
# The switch's tip when the account is the only one on.
settings-account-last-on = Vähintään yksi tili pysyy päällä

# Settings › General

settings-login = Avaa Nimbra sisäänkirjautuessa
settings-check-every = Tarkista uudet viestit
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Tallenna liitteet kansioon
settings-save-downloads = Lataukset
# The choice that picks a folder (before one is picked).
settings-save-other = Muu…
settings-save-ask = Kysy joka kerta
# The button of the system's folder picker.
settings-save-choose = Valitse
# { $folder } is the folder's name.
settings-save-ask-detail = Kysyy jokaisen tiedoston kohdalla, alkaen kansiosta { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Näytä Nimbra valikkorivillä
       *[other] Pidä Nimbra ilmaisinalueella
    }
settings-tray-detail =
    { $os ->
        [macos] Avaa Nimbra, tarkista uudet viestit tai lopeta se valikkorivin kuvakkeesta.
       *[other] Kun suljet ikkunan, Nimbra jää käyntiin ilmaisinalueelle, tarkistaa uudet viestit ja ilmoittaa sinulle. Lopeta kuvakkeen valikosta.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Työpöydälläsi ei ole ilmaisinaluetta, jolle Nimbra voisi jäädä, joten ikkunan sulkeminen lopettaa Nimbran.
settings-auto-update = Päivitä automaattisesti
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Tarkistaa muutaman tunnin välein, onko nimbra.me-sivustolla uusi versio, lataa sen taustalla ja pyytää sinua käynnistämään uudelleen. Tarkistus ei lähetä muuta kuin pyynnön.
        [windows] Tarkistaa muutaman tunnin välein, onko Nimbran GitHub-julkaisuissa uusi versio, lataa sen taustalla ja pyytää sinua käynnistämään uudelleen. Tarkistus ei lähetä muuta kuin pyynnön.
       *[linux] Tarkistaa muutaman tunnin välein, onko nimbra.me-sivustolla uusi versio, ja tarjoaa sitä. Järjestelmäsi asentaa sen Nimbran pakettilähteestä, minkä jälkeen käynnistät uudelleen. Tarkistus ei lähetä muuta kuin pyynnön.
    }
settings-mail-app = Oletussähköpostisovellus
settings-mail-app-make-default = Aseta oletukseksi
settings-mail-app-windows = Avaa Windowsin asetukset, joissa valitset Nimbran sähköpostille.

# Settings › Accounts

settings-account-add = Lisää tili
settings-no-account = Ei vielä tiliä
settings-drag-to-reorder = Järjestä vetämällä
# Tooltips of an account's photo.
settings-account-choose-picture = Valitse kuva
settings-account-remove-picture = Poista kuva
settings-account-sign-in-again = Kirjaudu uudelleen
settings-account-sign-in-again-tip = Kirjaudu uudella salasanalla tai API-avaimella
# A Fastmail account's button, for a new API token.
settings-account-new-token = Uusi tunnus
settings-account-new-token-tip = Kirjaudu uudella API-tunnuksella
settings-account-photo-sign-in-tip = Microsoft-kuvasi näyttämiseksi
settings-account-photo-microsoft = Näytä Microsoft-kuvasi
settings-account-photo-microsoft-detail = Valitse yltä Kirjaudu uudelleen, jotta Microsoft jakaa sen. Siihen asti voit valita oman kuvan.
settings-account-photo-google = Näytä Google-kuvasi
settings-account-photo-google-detail = Salli perusprofiilisi käyttö kerran selaimessa samalla tilillä.
settings-account-photo-allow = Salli
settings-account-photo-letter = Kirjain kuvasi sijaan?
settings-account-photo-letter-detail = Google antaa tämän kuvan kaikille sovelluksille. Oma kuvasi vaatii, että People API on käytössä Nimbran Google Cloud -projektissa.
settings-account-photo-check-again = Tarkista uudelleen
settings-account-photo-none = Googlella ei ole kuvaa tälle tilille
settings-account-photo-none-detail = Jos olet asettanut kuvan, Workspace-järjestelmänvalvojasi saattaa estää sen näkymisen sovelluksille.

# Settings › Appearance

settings-theme = Teema
settings-theme-system = Järjestelmä
settings-theme-light = Vaalea
settings-theme-dark = Tumma
settings-colors = Värit
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Oma
settings-custom-start = Aloita pohjasta
settings-custom-start-detail = Kopioi sarjan vaaleat ja tummat värit muokattaviksi
settings-custom-start-pick = Valitse…
settings-custom-editing = Muokataan
settings-custom-editing-detail = Vaalealla ja tummalla teemalla on kummallakin omat värinsä
settings-custom-background = Tausta
settings-custom-text = Teksti
settings-custom-sidebar = Sivupalkki
settings-custom-sidebar-text = Sivupalkin teksti
settings-custom-icons = Sivupalkin kuvakkeet
settings-custom-icons-detail = Kansiot ja tunnisteet kukin omalla värillään, tai kaikki sivupalkin tekstin värillä
settings-custom-icons-color = Monivärinen
settings-custom-icons-plain = Yksi väri
settings-custom-accent = Korostus
settings-custom-gradient-end = Liukuvärin loppu
settings-custom-alert = Poistot ja hälytykset
settings-custom-star = Tähdet ja muistutukset
settings-custom-done = Valmis
settings-custom-hex-detail = Hex-väri tai jokin näistä
settings-custom-low-contrast = Osa tekstistä voi olla vaikealukuista taustaansa vasten
settings-custom-send = Lähetä
settings-interface-size = Käyttöliittymän koko
settings-interface-size-detail = Kaikki Nimbran ikkunoissa ({ -alt }{ -mod }+ ja { -alt }{ -mod }−)
settings-follow-text-size = Seuraa järjestelmän tekstikokoa
settings-follow-text-size-detail = Käyttöliittymän koko kasvaa järjestelmän esteettömyysasetuksissa valitun tekstikoon mukana
settings-text-size = Viestien tekstin koko
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Viestiesi teksti: { $size } ({ -mod }+ ja { -mod }−)
settings-contrast = Kontrasti
settings-contrast-detail = Lisätty piirtää tekstin ja reunat voimakkaammin. Järjestelmä seuraa järjestelmän esteettömyysasetuksia.
settings-contrast-system = Järjestelmä
settings-contrast-increased = Lisätty
settings-scrollbars = Näytä vierityspalkit
settings-scrollbars-detail = Palkki jokaisen vieritettävän listan ja viestin vieressä: näet, missä olet, ja voit vetää sitä.
settings-app-icon = Sovelluksen kuvake
settings-inbox-type = Saapuneiden tyyppi
settings-inbox-default = Oletus
settings-inbox-starred-first = Tähdelliset ensin
settings-reading-pane = Lukuruutu
settings-pane-right = Listan oikealla
settings-pane-no-split = Ei jakoa
settings-density = Tiheys
settings-density-default = Oletus
settings-density-comfortable = Väljä
settings-density-compact = Tiivis
settings-separation = Viestien välissä
settings-separation-none = Ei mitään
settings-separation-lines = Viivat
settings-separation-stripes = Raidat
settings-subject-own-line = Aihe omalla rivillään
settings-subject-own-line-detail = Viestilistassa viestin alku näkyy aiheen alla.
settings-two-line-preview = Esikatselu kahdella rivillä
settings-two-line-preview-detail = Aiheen alla viestin alku vie kaksi riviä yhden rivin korkeudessa.
settings-unread-stand-out = Korosta lukemattomat viestit
settings-unread-stand-out-detail = Lukemattomat viestit lihavoituna, luetut hillitymmin.
settings-account-colors = Tilien värit
settings-account-colors-detail = Usean tilin listassa, kuten Kaikki saapuneet, kapea palkki kunkin viestin vasemmalla näyttää sen tilin värin.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Aurinko ja kuu
settings-inbox-zero-classic = Klassinen
settings-row-buttons = Keskustelun painikkeet, enintään neljä
settings-row-button-done = Merkitse valmiiksi
settings-row-button-snooze = Torkuta
settings-row-button-remind = Muistuta, jos vastausta ei tule
settings-row-button-read = Merkitse luetuksi tai lukemattomaksi
settings-row-button-star = Tähdellä
settings-row-button-trash = Siirrä roskakoriin
settings-row-button-spam = Ilmoita roskapostiksi
settings-newest-first = Uusin viesti ensin
settings-newest-first-detail = Keskustelut avautuvat uusin viesti ylimpänä.
settings-conversations = Ryhmittele viestit keskusteluiksi
settings-conversations-detail = Vastaukset ovat yhdessä samalla rivillä. Pois päältä lista näyttää jokaisen viestin erikseen.
settings-pictures = Profiilikuvat

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Pieni
settings-text-size-default = Oletus
settings-text-size-medium = Keskikokoinen
settings-text-size-large = Suuri
settings-text-size-extra-large = Erittäin suuri
settings-text-size-huge = Valtava
settings-text-size-largest = Suurin
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tekstin koko: { $size }
settings-text-size-back-to-default = Palauta oletus

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automaattinen
settings-app-icon-nimbra-light = Nimbra vaalea
settings-app-icon-nimbra-dark = Nimbra tumma
settings-app-icon-daybreak = Aamunkoitto
settings-app-icon-borealis = Revontulet
settings-app-icon-ember = Hiillos
settings-app-icon-tide = Vuorovesi
settings-app-icon-graphite = Grafiitti
settings-app-icon-paper = Paperi
settings-app-icon-full-moon = Täysikuu
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektri
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Sininen kuu
settings-app-icon-lunar-tide = Kuun vuorovesi
settings-app-icon-starlight = Tähtivalo
settings-app-icon-detail = Näkyy { -dock }, myös kun Nimbra on suljettu.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Yhteystiedot
settings-apple-contacts = Applen Yhteystiedot
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Yritä uudelleen
settings-contacts-allow = Salli pääsy
settings-contacts-open-settings = Avaa Järjestelmäasetukset
settings-encrypted-dns = Salattu DNS
settings-encrypted-dns-detail = Kuvahaut menevät osoitteeseen 1.1.1.1 HTTPS:n kautta.

# Settings › Reading

settings-mark-read = Merkitse luetuksi
settings-mark-read-opened = Kun avataan
settings-mark-read-after =
    { $n ->
        [one] { $n } sekunnin jälkeen
       *[other] { $n } sekunnin jälkeen
    }
settings-mark-read-manually = Käsin
settings-space-next-unread = Välilyönti avaa seuraavan lukemattoman
settings-space-next-unread-detail = Viestin lopussa välilyönti siirtyy seuraavaan lukemattomaan keskusteluun.
settings-original = Näytä alkuperäinen muotoilu
settings-original-detail = Vaihda yksittäisen viestin näkymää painamalla ⇧V.
settings-images = Lataa etäkuvat
settings-images-detail = Kuvat voivat kertoa lähettäjille, että avasit heidän viestinsä.
settings-images-from = Lataa kuvat aina lähettäjiltä
settings-images-from-what = Heidän etäkuvansa latautuvat, vaikka kuvat olisi poistettu käytöstä, kun viesti todistaa tulevansa heiltä.
settings-images-from-how = Lisää lähettäjä tai verkkotunnus valitsemalla ”Aina lähettäjältä” kohdan ”Lataa kuvat” alta jossakin heidän viestissään.
settings-images-from-none = Ei vielä ketään
settings-images-from-remove = Poista
settings-reader-images = Näytä kuvat lukunäkymässä
settings-reader-images-detail = Poista käytöstä rauhallisempaa lukemista varten. Viestin kuvat voi silti näyttää.
settings-dark-emails = Tummenna viestit tummassa teemassa
settings-dark-emails-detail = Kuvat säilyttävät värinsä.

# Settings › Composing

settings-undo-send = Kumoa lähetys
settings-undo-send-off = Pois
settings-quote = Sisällytä alkuperäinen vastauksiin
settings-done-after-answer = Merkitse valmiiksi vastaamisen tai välittämisen jälkeen
settings-done-after-answer-detail = Kun viesti on lähetetty, keskustelu poistuu saapuneista kuten Valmis-toiminnolla.
settings-send-from = Lähetä uudet viestit osoitteesta
settings-send-from-detail = Käytetään Kaikissa saapuneissa ja muiden sovellusten linkeissä. Yksittäisellä tilillä käytetään sen omaa osoitetta.

# Settings › Composing › Addresses

settings-addresses = Osoitteet
settings-addresses-no-account = Lisää tili, jotta voit lähettää sen muista osoitteista.
settings-addresses-account = Tili
settings-addresses-account-gmail = Osoitteet, joista tämä tili voi lähettää, kuten Gmail ne listaa.
settings-addresses-account-jmap = Osoitteet, joista tämä tili voi lähettää, kuten sen palvelin ne listaa, sekä itse lisäämäsi.
settings-addresses-account-other = Muut osoitteet, joista tämä tili lähettää. Vastaus lähtee siitä osoitteesta, johon viesti lähetettiin.
settings-addresses-name = Nimesi
settings-addresses-name-detail = Tämän osoitteen viestit lähtevät tällä nimellä, kuten ”Matti Meikäläinen <matti@meikalainen.fi>”. Jätä tyhjäksi, jos haluat lähettää pelkällä osoitteella.
settings-always-bcc = Aina piilokopio
settings-always-bcc-detail = Jokainen tämän tilin lähettämä viesti, myös vastaukset ja edelleenlähetykset, menee näihin osoitteisiin piilokopiona. Erota ne pilkuilla. Poista osoite viestistä sen Piilokopio-kentästä.
# { $address } is where replies go.
settings-addresses-reply-to = Vastaukset osoitteeseen { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Gmailista
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Kautta: { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Lähde: { $server }
settings-addresses-gmail-default = Uudet viestit lähtevät siitä, kuten Gmailissa.
settings-addresses-remove = Poista osoite
settings-addresses-unaligned = Gmail lähettää sen omilta palvelimiltaan, joten jotkut vastaanottajat saattavat pitää sitä roskapostina. Lähetä se Gmailissa sen omalla SMTP-palvelimella tai lisää Gmail sen verkkotunnuksen SPF- ja DKIM-tietoihin.
settings-addresses-add-gmail = Lisää osoite
settings-addresses-add-gmail-detail = Gmail tarkistaa ensin, että se on sinun. Nimbra ottaa sen käyttöön, kun se on valmis.
settings-addresses-open-gmail = Avaa Gmailin asetukset
settings-addresses-add = Lisää
# Under the card of addresses.
settings-addresses-caption-gmail = Nämä tulevat Gmailin kohdasta Lähetä viesti osoitteesta ja pysyvät sen kanssa ajan tasalla. Gmail lähettää osoitteesta vasta, kun se on vahvistettu siellä.
settings-addresses-caption-jmap = Lisää osoite ensin identiteetiksi palveluntarjoajasi asetuksissa. Nimbra ottaa sen käyttöön, kun se on valmis, ja lähettää kirjoitetusta osoitteesta vain, jos jokin identiteetti kattaa sen.
settings-addresses-caption-other = Määritä osoite ensin sähköpostipalveluntarjoajasi luona. Nimbra lähettää siitä tämän tilin palvelimen kautta, ja palvelin, joka ei tunne osoitetta, saattaa hylätä viestin tai lähettää sen omasta osoitteestasi.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Se ei ole sähköpostiosoite.
settings-addresses-own-address = Se on tilin oma osoite.
settings-addresses-already-there = Osoite on jo listalla.

# Settings › Composing › Signatures

settings-signatures = Allekirjoitukset
settings-signatures-by-address = Allekirjoitukset osoitteittain
settings-signature-gmail-own = Gmailissa on allekirjoitus tälle osoitteelle. Käytä sitä tilin oletuksena.
settings-signature-use-gmail = Käytä Gmailin
settings-signature-use-gmail-tip = Lisää allekirjoituksen, joka Gmailissa on tälle osoitteelle
settings-signature-account-default = Tilin oletus
settings-signature-none = Ei allekirjoitusta
settings-signatures-no-account = Lisää tili, jotta voit antaa sille allekirjoituksia.
settings-signatures-account = Jokaisella tilillä on omat allekirjoituksensa sekä kaikille yhteiset.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Tilillä voi olla { $n } allekirjoitusta.
settings-signature-new = Uusi allekirjoitus
settings-signature-sent-with = Lähetetty Nimbra-sovelluksella
# Beside the default signature, and its badge.
settings-signature-default = Oletus
settings-signature-make-default = Aseta oletukseksi
settings-signature-none-detail-empty = Tämän tilin viesteissä ei ole allekirjoitusta. Luo sellainen valitsemalla Uusi allekirjoitus.
settings-signature-none-detail = Tämän tilin viestit alkavat ilman allekirjoitusta. Valitse sellainen viestieditorissa, kun haluat.
settings-signature-shared = Käytä kaikilla tileillä
settings-signature-shared-detail = Sama allekirjoitus kaikilla tileilläsi. Täällä tehty muutos näkyy kaikissa.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nimi
settings-signature-delete = Poista allekirjoitus
# The editor's three forms.
settings-signature-text = Teksti
settings-signature-html = HTML
settings-signature-preview = Esikatselu
settings-signature-mode-a11y = Allekirjoituksen muoto
settings-signature-text-hint = Muotoillaan kuten viesti: { -mod }B, { -mod }I, { -mod }U ja { -mod }K linkeille.
settings-signature-html-hint = Skriptit, lomakkeet ja vaaralliset linkit poistetaan tallennettaessa.
settings-signature-preview-hint = Kuvat säilytetään tässä { -device }.
settings-signature-refresh-images = Päivitä kuvat
settings-signature-ai-tip = Tee se kirjoitusavulla
settings-signature-ai-placeholder = Kuvaile allekirjoituksesi: nimi, titteli, puhelin, linkit…
settings-signature-ai-change = Pyydä muutosta: pienempi, linkki, kaksi saraketta…
settings-signature-ai-hint = Kerro, mitä siinä pitää olla: nimesi, tittelisi, yritys, puhelin, verkkosivusto ja värit. Anna logolle sen https://-osoite. Jokainen vastaus korvaa allekirjoituksen, ja Kumoa tuo edellisen takaisin.
settings-signature-ai-go = Tee
settings-signature-ai-stop = Pysäytä
settings-signature-ai-writing = Allekirjoitusta kirjoitetaan…
settings-signature-ai-notice = Tämä lähettää pyyntösi ja nykyisen allekirjoituksesi palveluun { $provider } sen ehdoin. Sinulta kysytään tätä vain kerran.
settings-signature-ai-undo = Kumoa
settings-signature-ai-undo-tip = Takaisin allekirjoitukseen, joka oli ennen kirjoitusavun muutosta
settings-signature-html-only = Tässä allekirjoituksessa on HTML:ää, jota tekstieditori ei voi säilyttää. Muokkaa sitä HTML-muodossa.
settings-signature-edit-html = Muokkaa HTML-muodossa
settings-signature-empty = Tämä allekirjoitus on tyhjä.
settings-signature-placeholder = Kirjoita allekirjoituksesi…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Kuva
settings-signature-picture-detail = Logo tai valokuva: PNG, JPEG, GIF tai WebP. Se on jokaisen viestin sisällä, ei liitteenä. Se lisätään kohdistimen kohdalle: siirrä sitä vetämällä ja muuta kokoa napsauttamalla sitä.
settings-signature-picture-add = Lisää kuva…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Lisätään…
# The Open dialog's button.
settings-signature-picture-prompt = Valitse
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Tiedostoa ei voitu lukea.
settings-signature-picture-too-large = Tiedosto on yli 10 Mt. Valitse pienempi.
settings-signature-picture-not-picture = Nimbra ei voi käyttää tätä tiedostoa. Valitse PNG-, JPEG-, GIF- tai WebP-kuva.
settings-signature-picture-too-detailed = Kuva on liian yksityiskohtainen allekirjoitukseen. Yksinkertaisempi logo toimii parhaiten.
settings-signature-picture-not-saved = Kuvaa ei voitu tallentaa tässä { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Poistetaanko ”{ $name }”?
settings-signature-delete-shared = Se on yhteinen, joten kaikki tilit menettävät sen. Jo lähetetyt viestit ja luonnokset säilyttävät sen ennallaan.
settings-signature-delete-detail = Uudet viestit eivät voi enää käyttää sitä. Jo lähetetyt viestit ja luonnokset säilyttävät sen ennallaan.
settings-signature-delete-confirm = Poista

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Näppäimet kuten
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Yksi poikkeaa { $preset } -näppäimistä
       *[other] { $n } poikkeaa { $preset } -näppäimistä
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Palautetaanko kaikki pikanäppäimet?
settings-shortcuts-reset-confirm = Palauta
settings-shortcuts-reset-own =
    { $n ->
        [one] Muuttamasi pikanäppäin palaa omiin näppäimiinsä.
       *[other] { $n } muuttamaasi pikanäppäintä palaa omiin näppäimiinsä.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Muuttamasi pikanäppäin palaa { $preset } -näppäimiin.
       *[other] { $n } muuttamaasi pikanäppäintä palaa { $preset } -näppäimiin.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Käytetäänkö { $preset } -pikanäppäimiä?
settings-shortcuts-preset-confirm = Käytä { $preset } -näppäimiä
settings-shortcuts-preset-detail =
    { $n ->
        [one] Myös muuttamasi pikanäppäin saa { $preset } -näppäimet.
       *[other] Myös { $n } muuttamaasi pikanäppäintä saavat { $preset } -näppäimet.
    }

# Settings › Notifications

settings-notify = Ilmoita uusista viesteistä
settings-mute-new-mail = Mykistä uusien viestien ilmoitukset
settings-mute-spaces = Mykistä tilat
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Poistettu käytöstä Nimbralta { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Lähetä testi
settings-notification-testing = Odotetaan järjestelmää…
settings-notification-failed = Ilmoitusta ei voitu lähettää. Tarkista järjestelmäasetukset.
settings-guide-ask = Salli uusien viestien ilmoitukset
settings-guide-ask-detail = { -device } kysyy, saako Nimbra lähettää sinulle ilmoituksia.
settings-guide-allow = Pyydä lupaa
settings-guide-prompt = Odotetaan lupaa
settings-guide-prompt-detail = Valitse Salli { -os }-käyttöjärjestelmän pyynnössä.
settings-guide-checking = Tarkistetaan ilmoitusasetuksia…
settings-guide-bundle = Avaa Nimbra.app ottaaksesi ilmoitukset käyttöön.
settings-guide-unavailable = Ilmoitusasetuksia ei voitu avata
settings-guide-manual = Avaa Järjestelmäasetukset › Ilmoitukset › Nimbra ja palaa sitten tänne.
settings-guide-blocked = Nimbran ilmoitukset ovat pois päältä tässä laitteessa ({ -device })
settings-guide-still-blocked = Ilmoitukset ovat yhä pois päältä Järjestelmäasetuksissa
settings-guide-still-quiet = Bannerit ovat yhä pois päältä Järjestelmäasetuksissa
settings-guide-allow-detail = Laita kohdassa Järjestelmäasetukset › Ilmoitukset › Nimbra päälle Salli ilmoitukset. Palaa tänne testaamaan.
settings-guide-quiet = Bannerit ovat pois päältä
settings-guide-banner-detail = Valitse kohdassa Järjestelmäasetukset › Ilmoitukset › Nimbra Bannerit tai Hälytykset. Palaa tänne testaamaan.
settings-guide-open = Avaa Järjestelmäasetukset
settings-guide-check = Tarkista uudelleen
settings-guide-ready = Ilmoitukset on sallittu
settings-guide-sample = Tämä on Nimbran testi-ilmoitus.
settings-guide-test-detail = Lähetä testibanneri käyttämättä viestejäsi.
settings-guide-confirm = Näitkö testibannerin?
settings-guide-seen = Kyllä, näin sen
settings-guide-not-seen = En
settings-guide-done = Ilmoitukset toimivat
settings-guide-missing = Tarkista Keskittyminen ja bannerit
settings-guide-focus = Tarkista Ohjauskeskuksesta, hiljentääkö keskittymistila Nimbran. Valitse kohdassa Järjestelmäasetukset › Ilmoitukset › Nimbra Bannerit tai Hälytykset. Yritä sitten uudelleen.
settings-notify-about = Ilmoita
settings-notify-inbox = Saapuneet
settings-notify-all-folders = Kaikki kansiot
settings-notify-all-folders-detail = Myös omat kansiosi ja tunnisteesi. Ei koskaan roskapostia, roskakoria tai lähetettyjä.
settings-sound = Toista ääni
settings-sound-hear = Kuuntele
settings-notification-pictures = Näytä lähettäjien kuvat
settings-notification-buttons = Ilmoitusten painikkeet
settings-badge = Merkki sovelluksen kuvakkeessa
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Näytä lukemattomien määrä valikkorivillä
settings-menu-bar-count-off = Käytä tätä laittamalla päälle Näytä Nimbra valikkorivillä kohdassa Yleiset.
settings-badge-counts = Merkin lukumäärä
settings-badge-spaces = Tilat merkissä

# Settings › Privacy & Security

settings-mail-here = Viestit tässä { -device }
settings-keep-mail = Säilytä viestit tässä { -device }
settings-keep-mail-every = Kaikille tileille. Tilillä voi olla oma valintansa sen sivulla kohdassa Tilit.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } viikon ajalta
       *[other] { $n } viikon ajalta
    }
settings-keep-months =
    { $n ->
        [one] { $n } kuukauden ajalta
       *[other] { $n } kuukauden ajalta
    }
settings-keep-years =
    { $n ->
        [one] { $n } vuoden ajalta
       *[other] { $n } vuoden ajalta
    }
settings-keep-everything = Kaikki
settings-clear = Tyhjennä tässä { -device } säilytetyt viestit
settings-clear-detail = Viestisi pysyvät palvelimella ja ladataan uudelleen tarpeen mukaan.
settings-clear-detail-contacts = Viestisi pysyvät palvelimella ja ladataan uudelleen tarpeen mukaan. Myös se, mitä Nimbra säilyttää Applen Yhteystiedoista, poistetaan, ja Applen Yhteystiedot laitetaan pois käytöstä.
settings-clear-button = Tyhjennä
# Privacy's Clear: every account's mail.
settings-clear-all-button = Tyhjennä kaikki
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Tyhjennä klikkaamalla uudelleen
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Käytössä tässä { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } 1 tilillä
       *[other] { $messages } { $accounts } tilillä
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } viesti
       *[other] { $count } viestiä
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Tämä tili · { $size }
settings-storage-other-accounts = Muut tilit · { $size }
settings-storage-other-apps = Muut sovellukset · { $size }
settings-storage-free = Vapaana · { $free }/{ $total }
settings-usage-counts = Nimettömät käyttömäärät
settings-usage-counts-detail = Jokainen käynnistys lähettää yhden merkinnän, jossa on sovelluksen ja käyttöjärjestelmän ({ -os }) versiot: ei tunnistetta, ei osoitetta, ei mitään viesteistäsi. Siitä näemme, kuinka moni käyttää Nimbraa.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Salattu levyllä
settings-fact-encrypted-detail =
    { $os ->
        [macos] Tässä { -device } olevat viestit on lukittu avaimella, joka on tallessa vain Avainnipussasi.
        [windows] Tässä { -device } olevat viestit on lukittu avaimella, joka on tallessa vain Windowsin Tunnistetietojen hallinnassa.
       *[linux] Tässä { -device } olevat viestit on lukittu avaimella, joka on tallessa vain kirjautumisavainnipussasi.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Kirjautumiset Avainnipussa
        [windows] Kirjautumiset Tunnistetietojen hallinnassa
       *[linux] Kirjautumiset avainnipussa
    }
settings-fact-sign-ins-detail = Salasanoja ja kirjautumisia ei koskaan kirjoiteta tiedostoon.
settings-fact-scopes = Vain mitä tarvitaan
settings-fact-scopes-detail = Nimbra pyytää lupaa lukea, järjestää ja lähettää. Pysyvä poistaminen kysytään kerran.
settings-fact-safe = Viestit näytetään turvallisesti
settings-fact-safe-detail = Skriptejä ei koskaan suoriteta, ja linkit avautuvat selaimessa. Etäkuvat, jotka voivat kertoa lähettäjille viestin avaamisesta, ovat valintasi kohdassa Asetukset › Lukeminen.
settings-shortcuts-how = Muuta pikanäppäintä klikkaamalla sitä. Esc peruu.
settings-shortcuts-search-clear = Tyhjennä
settings-shortcuts-no-match = Ei vastaavia pikanäppäimiä
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Mikään ei vastaa hakua ”{ $query }”. Kokeile toista sanaa.
settings-shortcuts-reset-all = Palauta kaikki pikanäppäimet
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Paina pikanäppäintä
settings-shortcuts-no-key = Ei näppäintä
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Palauta
settings-shortcuts-replace = Korvaa
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } ja { $two }
settings-shortcuts-more = { $one }, { $two } ja { $n } muuta
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Sen näppäimet ({ $key }) ovat nyt käytössä: { $names }. Otetaanko ne takaisin?
settings-shortcuts-replace-question = { $key } on käytössä: { $names }. Korvataanko?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Käytä tässä näppäintä yhdessä ⌘:n tai ⌃:n kanssa, jottei se koskaan kirjoita viestiisi.
       *[other] Käytä tässä näppäintä yhdessä Ctrl:n kanssa, jottei se koskaan kirjoita viestiisi.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } on varattu: { $name }. Sitä ei voi muuttaa.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versio { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versio { $version } · { $status }
settings-about-restart = Päivitä käynnistämällä uudelleen
settings-about-update-now = Päivitä nyt
settings-about-updating = Päivitetään…
settings-about-check = Tarkista päivitykset
settings-about-checking = Tarkistetaan…
settings-about-website = Käy verkkosivustolla
# Opens the newsletter question again.
settings-about-news = Tilaa Nimbran uutiset
settings-about-privacy = Tietosuoja
settings-about-terms = Ehdot

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Henkilön kortin kuva yhteystiedoissasi. Luetaan tässä { -device } eikä lähetetä minnekään.
settings-source-business = Yritysten logot
settings-source-business-detail = Yrityksen oma logo, vain viesteissä, joiden on todistettu tulevan siltä.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Kuva, jonka ihmiset ovat asettaneet Gravatariin. Gravatar saa tiivisteen heidän osoitteestaan, joka voidaan yhdistää siihen, sekä IP-osoitteesi.
settings-source-website = Verkkosivustojen kuvakkeet
settings-source-website-detail = Lähettäjän yrityksen verkkosivuston kuvake. Sivusto näkee IP-osoitteesi.
settings-source-google = Googlen kuvakkeet
settings-source-google-detail = Sama kuvake, jonka Google säilyttää, sivustoille, jotka torjuvat sovellukset. Google näkee lähettäjän verkkotunnuksen ja IP-osoitteesi.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Kuva
settings-signature-image-alt = Kuva: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Muokkaa tiliä
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nimi
settings-account-nickname-detail = Näkyy sivupalkissa osoitteen sijaan. Ei lähde koskaan viestien mukana.
settings-account-color = Väri
settings-account-color-detail = Värittää sivupalkin valinnan, kun tämä tili on näkyvissä.
settings-account-avatar-color = Avatarin väri
settings-account-avatar-color-detail = Nimikirjaintesi taustalla aina, kun kuvaa ei ole, myös omissa viesteissäsi.
settings-mailbox-behaviors = Postilaatikon toiminnot
settings-mailbox-behavior = Postilaatikon toiminto
settings-mailbox-archive = Arkisto
settings-mailbox-trash = Roskakori
settings-mailbox-spam = Roskaposti
settings-mailbox-sent = Lähetetyt
settings-mailbox-drafts = Luonnokset
settings-mailbox-server = Palvelimen oletus
settings-mailbox-default = { $name } (oletus)
settings-mailbox-all-mail = Kaikki viestit
settings-mailbox-gmail-detail = Arkistointi voi myös lisätä tunnisteen. Gmail pitää omat Roskakorin, Roskapostin, Lähetetyt ja Luonnokset.
settings-mailbox-missing = Valittua kansiota ei enää ole palvelimella, joten käytetään oletusta.
settings-mailbox-emptied = Tyhjentäminen poistaa kaiken tästä kansiosta pysyvästi.
settings-mailbox-trash-title = Käytetäänkö ”{ $folder }” Roskakorina?
settings-mailbox-spam-title = Käytetäänkö ”{ $folder }” Roskapostina?
settings-mailbox-use-trash = Käytä Roskakorina
settings-mailbox-use-spam = Käytä Roskapostina
# The group title above signing in again.
settings-account-sign-in = Kirjautuminen
settings-account-change-servers = Vaihda palvelimet
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Saapuva { $incoming }, lähtevä { $outgoing }. Vaihda ne tai salasana: Nimbra tarkistaa ne ennen tallentamista.
settings-account-token-detail = Kirjautuu Fastmailin API-tunnuksella. Luo uusi, jos vanha lakkasi toimimasta.
settings-account-password-detail = Kirjautuu salasanallaan tai API-avaimella.
settings-account-sign-in-microsoft = Kirjautuu Microsoftilla selaimessasi.
settings-account-sign-in-google = Kirjautuu Googlella selaimessasi.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Yhteiset postilaatikot
settings-account-shared-detail = Postilaatikot, joihin sinulla on täydet käyttöoikeudet Microsoft 365:ssä, kuten support@. Ne näkyvät sivupalkissa kohdassa Yhteiset.
settings-account-shared-add = Lisää
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Tarkistetaan…
settings-account-shared-remove = Poista yhteinen postilaatikko
# The group title above the account's mail on this device.
settings-account-storage = Tallennustila
settings-account-storage-here = Tässä { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, vanhimmat: { $date }
settings-account-storage-nothing = Mitään ei ole vielä säilytetty
settings-account-clear = Tyhjennä tämän tilin viestit
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Vapauttaa noin { $size }. Tilin viestit pysyvät palvelimella ja ladataan uudelleen tarpeen mukaan. Tili pysyy kirjautuneena.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Ladataan…
settings-assistants-on = Anna avustajien käyttää Nimbraa
settings-assistants-on-detail = Claude, Cursor ja muut MCP:tä puhuvat sovellukset pääsevät tileille, jotka sallit alla. Mitään ei jaeta, ennen kuin valitset tilille tason.
settings-assistants-accounts = Tilit
settings-assistants-live = Käyttää Nimbraa nyt
settings-assistants-off = Pois
settings-assistants-read = Luku
settings-assistants-triage = Järjestely
settings-assistants-drafts = Luonnokset
settings-assistants-send = Lähetys
settings-assistants-off-detail = Avustajat eivät näe tätä tiliä.
settings-assistants-read-detail = Avustajat voivat hakea ja lukea tilin viestejä ja liitteitä.
settings-assistants-triage-detail = Lisäksi arkistoida, siirtää roskakoriin, lisätä tähden tai tunnisteen ja merkitä viestejä luetuiksi tai lukemattomiksi.
settings-assistants-drafts-detail = Lisäksi kirjoittaa luonnoksia. Ne tallennetaan vain Luonnoksiin.
settings-assistants-send-detail = Lisäksi pyytää lähettämään luonnoksen. Nimbra näyttää sinulle jokaisen viestin, ja vain sinun kyllä-vastauksesi lähettää sen.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Tiedostot tässä { -device }
settings-assistants-files-label = Liitä luonnoksiin
settings-assistants-files-none = Ei mitään
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Valitse kansio…
settings-assistants-files-any = Mikä tahansa tiedosto
settings-assistants-files-none-detail = Avustajat voivat liittää vain sähköpostisi tiedostoja ja itse kirjoittamiaan tekstitiedostoja.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Kansion { $folder } ja sen alikansioiden tiedostot.
settings-assistants-files-any-detail = Mikä tahansa tiedosto, jonka voit avata, paitsi piilotiedostot ja se, minkä järjestelmä ja sovellukset pitävät itsellään.
settings-assistants-files-any-warning = Avustaja voi liittää luonnokseen minkä tahansa tiedostosi, myös silloin kun sähköposti käskee sitä. Katso jokainen tiedosto ennen lähettämistä.
# The button of the system's folder picker.
settings-assistants-files-choose = Salli
settings-assistants-connect-title = Yhdistä avustaja
settings-assistants-claude-code = Suorita tämä kerran päätteessä, niin Nimbra lisätään Claude Codeen.
settings-assistants-copy = Kopioi
settings-assistants-copied = Kopioitu. Liitä se sinne, missä avustaja sitä pyytää.
settings-assistants-connect = Yhdistä
settings-assistants-disconnect = Katkaise yhteys
settings-assistants-connected = { $name } on yhdistetty Nimbraan.
settings-assistants-not-connected = Lisää Nimbran sovelluksen { $name } asetuksiin.
settings-assistants-not-installed = Sovellusta { $name } ei ole vielä otettu käyttöön tässä tietokoneessa.
settings-assistants-restart-app = Yhdistetty. Käynnistä sovellus uudelleen, niin Nimbra näkyy siinä.
settings-assistants-removed = Yhteys katkaistu.
settings-assistants-status-connected = Yhdistetty
settings-assistants-status-ready = Ei yhdistetty
settings-assistants-status-missing = Ei asennettu
settings-assistants-other = Muu sovellus
settings-assistants-other-detail = Anna tämä komento mille tahansa sovellukselle, joka käyttää paikallista MCP-palvelinta.
settings-assistants-clients = Avustajat, joille olet vastannut
settings-assistants-allowed = Sallittu
settings-assistants-refused = Ei sallittu
settings-assistants-forget = Unohda
settings-assistants-activity = Viimeaikainen toiminta
settings-assistants-activity-all = Kaikki toiminta
settings-assistants-clear = Tyhjennä toiminta
settings-assistants-clear-detail = Poistaa kirjauksen siitä, mitä avustajat tekivät. Se ei kumoa mitään, mitä ne tekivät.
settings-assistants-clear-button = Tyhjennä
settings-assistants-clear-armed = Tyhjennä klikkaamalla uudelleen
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } katsoi tilejäsi
settings-assistants-did-mailboxes = { $name } listasi postilaatikot
settings-assistants-did-list = { $name } listasi keskusteluja
settings-assistants-did-search = { $name } haki viesteistäsi
settings-assistants-did-read = { $name } luki keskustelun
settings-assistants-did-open = { $name } katsoi, mitä sinulla on auki
settings-assistants-did-attachments = { $name } katsoi liitteitä
settings-assistants-did-change = { $name } järjesti keskusteluja
settings-assistants-did-draft = { $name } kirjoitti luonnoksen
settings-assistants-did-edit-draft = { $name } muokkasi luonnosta
settings-assistants-did-delete-draft = { $name } poisti luonnoksen
settings-assistants-did-send = { $name } pyysi lähettämään luonnoksen
settings-assistants-no-activity = Ei vielä mitään.
settings-assistants-was-refused = Estetty
settings-assistants-failed = Epäonnistui
settings-assistants-facts = Yksityisyys ja turvallisuus
settings-assistants-fact-provider-title = Viestisi menevät avustajan palveluntarjoajalle
settings-assistants-fact-provider = Avustajan lukemia viestejä käsitellään sen palveluntarjoajan ehtojen mukaan. Nimbra ei koskaan kouluta malleja viesteilläsi.
settings-assistants-fact-send-title = Hyväksyt jokaisen viestin
settings-assistants-fact-send = Mitään ei lähetetä ilman hyväksyntääsi Nimbrassa, ja voit vielä kumota lähetyksen muutaman sekunnin ajan sen jälkeen.
settings-assistants-fact-never-title = Osa asioista on aina kielletty
settings-assistants-fact-never = Avustajat eivät koskaan voi poistaa viestejä pysyvästi, muuttaa suodattimia tai asetuksia eivätkä nähdä kirjautumistietojasi.
settings-assistants-fact-injection-title = Viestit voivat sisältää ohjeita
settings-assistants-fact-injection = Sähköposti voi yrittää antaa avustajalle ohjeita. Anna kullekin tilille vain sen tarvitsema taso.
settings-sidebar = Sivupalkki
settings-sidebar-inbox-stays = Yhdellä tilillä tämä on tie saapuneisiin, joten se pysyy.
settings-sidebar-hidden-row = Näytä rivi piilotetuille postilaatikoille
settings-sidebar-hidden-row-detail = Päättää osion rivillä ”4 piilotettu”, jotta voit näyttää ne hetkeksi. Kun tämä on pois, ota ne takaisin käyttöön täällä.
settings-smime = S/MIME
settings-smime-certificate = Varmenne
settings-smime-certificate-detail = Allekirjoita viestisi ja lue sinulle salattuja viestejä. Tuo varmenteesi .p12- tai .pfx-tiedostona.
settings-smime-import = Tuo…
settings-smime-import-prompt = Tuo
settings-smime-import-button = Tuo
settings-smime-cancel = Peruuta
settings-smime-password = Tiedoston { $file } salasana
settings-smime-password-detail = Salasana, jolla tiedosto vietiin. Nimbra säilyttää varmenteen { $os ->
        [macos] Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussa
    }, ei koskaan tiedostoa tai sen salasanaa.
settings-smime-password-placeholder = Salasana
settings-smime-issued = Myöntäjä { $issuer }, voimassa { $date } asti
settings-smime-remove = Poista
settings-smime-remove-ask = Poistetaanko osoitteen { $address } varmenne?
settings-smime-remove-detail = Sille salatut viestit eivät aukea tässä { -device }, ennen kuin tuot sen uudelleen.
settings-smime-sign = Allekirjoita uudet viestit
settings-smime-sign-detail = Vastaanottajat näkevät, että viesti on sinulta eikä sitä ole muutettu.
settings-smime-encrypt = Salaa uudet viestit
settings-smime-encrypt-detail = Vain vastaanottajat, joilla on varmenne, voivat lukea ne. Nimbra saa vastaanottajan varmenteen, kun hän lähettää sinulle allekirjoitetun viestin.
settings-smime-unreadable = Tiedostoa ei voitu lukea.
settings-smime-wrong-password = Salasana ei avaa tiedostoa.
settings-smime-no-key = Tiedostossa on varmenne mutta ei yksityistä avainta. Vie se uudelleen avaimen kanssa.
settings-smime-not-for-mail = Tätä varmennetta ei ole tarkoitettu viestien allekirjoittamiseen tai salaamiseen.
settings-smime-not-for-address = Tämä varmenne on eri osoitteelle kuin tämän tilin.
settings-smime-expired = Tämän varmenteen voimassaolo on päättynyt.
settings-smime-keychain = Varmennetta ei voitu tallentaa { $os ->
        [macos] Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussa
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Avain
settings-openpgp-key-detail = Allekirjoita viestisi ja lue sinulle salattuja viestejä. Luo avain tai tuo omasi .asc-, .gpg- tai .key-tiedostona.
settings-openpgp-create = Luo avain
settings-openpgp-creating = Luodaan…
settings-openpgp-import = Tuo…
settings-openpgp-import-prompt = Tuo
settings-openpgp-import-button = Tuo
settings-openpgp-cancel = Peruuta
settings-openpgp-passphrase = Tiedoston { $file } salalause
settings-openpgp-passphrase-detail = Tämä avain on suojattu salalauseella. Nimbra kysyy sen kerran ja säilyttää avaimen { $os ->
        [macos] Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussa
    }, ei koskaan tiedostoa tai sen salalausetta.
settings-openpgp-passphrase-placeholder = Salalause
settings-openpgp-fingerprint = Sormenjälki { $fingerprint }
settings-openpgp-details = { $algorithm }, luotu { $created }
settings-openpgp-details-expires = { $algorithm }, luotu { $created }, vanhenee { $expires }
settings-openpgp-public = Julkinen avain
settings-openpgp-public-detail = Jaa se, niin muut voivat salata sinulle viestejä ja tarkistaa allekirjoituksesi.
settings-openpgp-export = Vie…
settings-openpgp-backup = Varmuuskopioi salainen avain
settings-openpgp-backup-detail = Kuka tahansa, jolla on tämä tiedosto, voi lukea sinulle salattuja viestejä ja allekirjoittaa sinun nimissäsi. Säilytä se turvallisessa paikassa.
settings-openpgp-backup-button = Varmuuskopioi…
settings-openpgp-backup-passphrase = Varmuuskopion salalause
settings-openpgp-backup-passphrase-detail = Suojaa tiedoston. Tarvitset sen, kun tuot avaimen uudelleen. Jätä kenttä tyhjäksi, niin avain tallennetaan ilman salalausetta.
settings-openpgp-backup-file = salainen
settings-openpgp-save = Tallenna…
settings-openpgp-saved = Tallennettiin { $name }.
settings-openpgp-not-saved = Tiedostoa ei voitu tallentaa: { $error }
settings-openpgp-remove = Poista
settings-openpgp-remove-ask = Poistetaanko osoitteen { $address } OpenPGP-avain?
settings-openpgp-remove-detail = Sille salatut viestit eivät aukea tässä { -device }, ennen kuin tuot sen uudelleen. Varmuuskopioi se ensin, jos tämä on sen ainoa kopio.
settings-openpgp-scheme = Uudet viestit käyttävät
settings-openpgp-scheme-detail = Tällä tilillä on S/MIME-varmenne ja OpenPGP-avain. Valitse, kummalla uudet viestit allekirjoitetaan ja salataan.
settings-openpgp-sign = Allekirjoita uudet viestit OpenPGP:llä
settings-openpgp-sign-detail = Vastaanottajat näkevät, että viesti on sinulta eikä sitä ole muutettu.
settings-openpgp-encrypt = Salaa uudet viestit OpenPGP:llä
settings-openpgp-encrypt-detail = Vain vastaanottajat, joiden OpenPGP-avain Nimbralla on, voivat lukea ne.
settings-openpgp-unreadable = Tiedosto ei ole OpenPGP-avain.
settings-openpgp-wrong-passphrase = Salalause ei avaa avainta.
settings-openpgp-no-secret = Tämä on julkinen avain. Tuo salainen avain, niin voit allekirjoittaa ja lukea salattuja viestejä.
settings-openpgp-not-for-address = Tämä avain on eri osoitteelle kuin tämän tilin.
settings-openpgp-unusable = Tämä avain on vanhentunut, mitätöity tai muuten käyttökelvoton.
settings-openpgp-keychain = Avainta ei voitu tallentaa { $os ->
        [macos] Avainnipussa
        [windows] Windowsin Tunnistetietojen hallinnassa
       *[linux] kirjautumisavainnipussa
    }.
settings-openpgp-not-created = Avainta ei voitu luoda: { $error }
settings-openpgp-people = Muiden OpenPGP-avaimet
settings-openpgp-people-detail = Avaimet, joilla Nimbra salaa viestit muille ja tarkistaa heidän allekirjoituksensa.
settings-openpgp-people-import-title = Tuo julkinen avain
settings-openpgp-people-empty = Ei vielä avaimia
settings-openpgp-people-empty-detail = Nimbra lisää avaimen, kun tuot sen, löydät sen kirjoittaessasi tai lisäät sen viestistä.
settings-openpgp-people-added =
    { $count ->
        [one] Lisättiin { $count } avain.
       *[other] Lisättiin { $count } avainta.
    }
settings-openpgp-origin-imported = Tuotu
settings-openpgp-origin-autocrypt = Heidän viesteistään
settings-openpgp-origin-wkd = Heidän verkkotunnuksestaan
settings-openpgp-origin-keyserver = Palvelusta keys.openpgp.org
settings-openpgp-origin-attached = Liitetty viestiin
settings-openpgp-origin-manual = Sinun lisäämäsi
settings-openpgp-trust-unverified = Ei vahvistettu
settings-openpgp-trust-verified = Vahvistettu
settings-openpgp-trust-changed = Vaihtunut
settings-openpgp-verify = Vahvista…
settings-openpgp-verify-ask = Vertaa tätä sormenjälkeä osoitteen { $address } kanssa
settings-openpgp-verify-detail = Pyydä häntä lukemaan omansa sinulle, kasvokkain tai puhelussa. Merkitse se vahvistetuksi vain, jos jokainen ryhmä täsmää.
settings-openpgp-mark-verified = Merkitse vahvistetuksi
settings-openpgp-remove-key-ask = Poistetaanko osoitteen { $address } avain?
settings-openpgp-remove-key-detail = Viestejä osoitteeseen { $address } ei voi salata, ennen kuin Nimbralla on taas avain sille.
settings-attachment-reminder = Liitemuistutus
settings-attachment-reminder-detail = Kysyy ennen lähettämistä, jos viesti mainitsee liitteen mutta siinä ei ole sitä.
settings-compose-in-window = Avaa uudet viestit ja vastaukset uudessa ikkunassa
