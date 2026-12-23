# Settings › General

settings-language = Sprache
settings-language-detail = Menüs, Einstellungen und Hinweise. System nutzt die auf deinem { -device } eingestellte Sprache.
settings-language-system = System

# The sections, in the sidebar and as each page's title.
settings-tab-general = Allgemein
settings-tab-accounts = Konten
settings-tab-appearance = Darstellung
settings-tab-reading = Lesen
settings-tab-composing = Verfassen
settings-tab-notifications = Benachrichtigungen
settings-tab-privacy = Datenschutz & Sicherheit
settings-tab-assistants = Assistenten MCP
settings-tab-shortcuts = Kurzbefehle
settings-tab-about = Über
settings-tab-diagnostics = Diagnose
settings-sections-a11y = Bereiche der Einstellungen

settings-cancel = Abbrechen

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Ohne Titel
settings-address-name-placeholder = Max Mustermann
settings-always-bcc-placeholder = archiv@example.com
settings-alias-name-placeholder = Name
settings-search = Einstellungen suchen
settings-shortcuts-search = Kurzbefehle suchen

# Settings search results.
settings-search-empty = Keine passenden Einstellungen

# Settings › Diagnostics

settings-diagnostics-detail = Ein Bericht darüber, wie es Nimbra geht, als Hilfe bei einem Problem, etwa einem Konto, das nicht fertig lädt. Er entsteht auf diesem Computer und geht nirgendwohin, bis du ihn sendest oder kopierst. Adressen, Passwörter und Anmeldungen sind verborgen, und keine deiner E-Mails ist darin.
settings-diagnostics-making = Bericht wird erstellt …
settings-diagnostics-email = Per E-Mail an den Support
# { $address } is support's email address.
settings-diagnostics-emailed = Eine Nachricht an { $address } ist im Hauptfenster geöffnet, mit dem Bericht im Anhang. Schreib dazu, was passiert ist, und sende sie dann.
settings-diagnostics-copy = Kopieren
settings-diagnostics-copied = Kopiert. Füge ihn in eine Nachricht an { $address } oder in einen Bericht auf GitHub ein.
settings-diagnostics-log = Protokolldatei zeigen
settings-diagnostics-refresh = Aktualisieren
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Ein Bericht darüber, wie es Nimbra geht, als Hilfe bei einem Problem, etwa einem Konto, das nicht fertig lädt. Er entsteht auf diesem Computer und geht nirgendwohin, bis du ihn sendest oder kopierst.
settings-diagnostics-private = Adressen, Passwörter und Anmeldungen sind verborgen, und keine deiner E-Mails ist darin.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Bericht erstellt
settings-diagnostics-mailbox = Gezeigtes Postfach
settings-diagnostics-state-sample = Beispiel-E-Mails
settings-diagnostics-state-signed-out = Abgemeldet
settings-diagnostics-state-signing-in = Anmeldung läuft
settings-diagnostics-state-loading = Wird geladen
settings-diagnostics-state-loaded = Geladen
settings-diagnostics-state-failed = Fehlgeschlagen
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Wartet auf den Server, ein Versuch
       *[other] Wartet auf den Server, { $count } Versuche
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Noch keine Konten
settings-diagnostics-shown = Gezeigt
settings-diagnostics-all-kept = Alles aufbewahrt
settings-diagnostics-downloading = Wird geladen
settings-diagnostics-paused = Pausiert
settings-diagnostics-stopped = Gestoppt
settings-diagnostics-not-started = Nicht begonnen
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } Konversation
       *[other] { $count } Konversationen
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = ab { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Letzter Fehler: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Wartet auf Versand
settings-diagnostics-changes =
    { $n ->
        [one] { $count } Änderung
       *[other] { $count } Änderungen
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Einmal angehalten
       *[other] { $count }-mal in Folge angehalten
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Letzter Versuch: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Protokoll
settings-diagnostics-lines =
    { $n ->
        [one] { $count } Zeile
       *[other] { $count } Zeilen
    }
settings-diagnostics-no-log = Auf diesem System gibt es kein Protokoll.
settings-diagnostics-log-empty = Das Protokoll ist leer.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Zeilen umbrechen
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Protokoll leeren
settings-diagnostics-clear-title = Protokoll leeren?
settings-diagnostics-clear-detail = Das Protokoll von Nimbra auf diesem Computer wird geleert, neue Zeilen beginnen ab jetzt. Das kann nicht rückgängig gemacht werden.
settings-diagnostics-clear-confirm = Leeren
settings-diagnostics-clear-failed = Das Protokoll konnte nicht geleert werden.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Blockierte Absender
settings-blocked-what = Ihre E-Mails landen direkt im Label „Blockiert“, als gelesen markiert und ohne Benachrichtigung.
settings-blocked-how = Um jemanden zu blockieren, öffne eine Nachricht der Person und wähle „Blockieren“ im Menü ⋯ dieser Nachricht.
settings-blocked-none = Niemand ist blockiert
settings-blocked-unblock = Freigeben
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Keine

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS hat Nimbra nicht zur Standard-Mail-App gemacht. Versuch es gleich noch einmal.
        [windows] Windows hat Nimbra nicht zur Standard-Mail-App gemacht. Versuch es gleich noch einmal.
       *[linux] Dein System hat Nimbra nicht zur Standard-Mail-App gemacht. Versuch es gleich noch einmal.
    }

# The dialog before removing an account.
settings-sign-out = Abmelden
# { $email } is the account's address.
settings-sign-out-title = Von { $email } abmelden?
settings-sign-out-detail = Nimbra meldet sich ab und löscht die E-Mails des Kontos von diesem { -device }. Die E-Mails auf dem Server und deine anderen Konten bleiben, wie sie sind.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Konto ausschalten
settings-account-turn-on = Konto einschalten
# The switch's tip when the account is the only one on.
settings-account-last-on = Mindestens ein Konto bleibt eingeschaltet

# Settings › General

settings-login = Nimbra bei der Anmeldung öffnen
settings-check-every = Nach neuen E-Mails sehen
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Anhänge speichern in
settings-save-downloads = Downloads
# The choice that picks a folder (before one is picked).
settings-save-other = Andere …
settings-save-ask = Jedes Mal fragen
# The button of the system's folder picker.
settings-save-choose = Auswählen
# { $folder } is the folder's name.
settings-save-ask-detail = Fragt bei jeder Datei, beginnend in { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Nimbra in der Menüleiste zeigen
       *[other] Nimbra im Infobereich behalten
    }
settings-tray-detail =
    { $os ->
        [macos] Öffne Nimbra, sieh nach neuen E-Mails oder beende Nimbra über das Symbol in der Menüleiste.
       *[other] Wenn du das Fenster schließt, läuft Nimbra im Infobereich weiter, sieht nach neuen E-Mails und benachrichtigt dich. Beenden kannst du es über das Menü des Symbols.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Dein Desktop hat keinen Infobereich, in dem Nimbra bleiben kann. Wenn du das Fenster schließt, wird Nimbra beendet.
settings-auto-update = Automatisch aktualisieren
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Sieht alle paar Stunden auf nimbra.me nach einer neuen Version, lädt sie im Hintergrund und bittet dich um einen Neustart. Die Prüfung sendet nichts außer der Anfrage.
        [windows] Sieht alle paar Stunden in Nimbras Releases auf GitHub nach einer neuen Version, lädt sie im Hintergrund und bittet dich um einen Neustart. Die Prüfung sendet nichts außer der Anfrage.
       *[linux] Sieht alle paar Stunden auf nimbra.me nach einer neuen Version und bietet sie an. Dein System installiert sie aus Nimbras Paketquelle, dann startest du neu. Die Prüfung sendet nichts außer der Anfrage.
    }
settings-mail-app = Standard-Mail-App
settings-mail-app-make-default = Als Standard
settings-mail-app-windows = Öffnet die Windows-Einstellungen, in denen du Nimbra für E-Mail wählst.

# Settings › Accounts

settings-account-add = Konto hinzufügen
settings-no-account = Noch kein Konto
settings-drag-to-reorder = Zum Sortieren ziehen
# Tooltips of an account's photo.
settings-account-choose-picture = Bild auswählen
settings-account-remove-picture = Bild entfernen
settings-account-sign-in-again = Erneut anmelden
settings-account-sign-in-again-tip = Mit neuem Passwort oder API-Schlüssel anmelden
# A Fastmail account's button, for a new API token.
settings-account-new-token = Neues Token
settings-account-new-token-tip = Mit neuem API-Token anmelden
settings-account-photo-sign-in-tip = Um dein Microsoft-Foto zu zeigen
settings-account-photo-microsoft = Dein Microsoft-Foto zeigen
settings-account-photo-microsoft-detail = Klicke oben auf „Erneut anmelden“, damit Microsoft es freigibt. Bis dahin kannst du ein eigenes Bild auswählen.
settings-account-photo-google = Dein Google-Foto zeigen
settings-account-photo-google-detail = Erlaube einmal in deinem Browser dein Basisprofil, mit genau diesem Konto.
settings-account-photo-allow = Erlauben
settings-account-photo-letter = Ein Buchstabe statt deines Fotos?
settings-account-photo-letter-detail = Google gibt jeder App dieses Bild. Dein eigenes braucht die People API, eingeschaltet in Nimbras Google-Cloud-Projekt.
settings-account-photo-check-again = Erneut prüfen
settings-account-photo-none = Google hat kein Foto für dieses Konto
settings-account-photo-none-detail = Falls du eines festgelegt hast, hält es dein Workspace-Admin vielleicht von Apps fern.

# Settings › Appearance

settings-theme = Erscheinungsbild
settings-theme-system = System
settings-theme-light = Hell
settings-theme-dark = Dunkel
settings-colors = Farben
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Eigene
settings-custom-start = Ausgehend von
settings-custom-start-detail = Übernimmt die hellen und dunklen Farben eines Sets, um sie von dort aus anzupassen
settings-custom-start-pick = Auswählen…
settings-custom-editing = Bearbeiten
settings-custom-editing-detail = Das helle und das dunkle Design haben jeweils eigene Farben
settings-custom-background = Hintergrund
settings-custom-text = Text
settings-custom-sidebar = Seitenleiste
settings-custom-sidebar-text = Text der Seitenleiste
settings-custom-icons = Symbole der Seitenleiste
settings-custom-icons-detail = Ordner und Labels jeweils in eigener Farbe oder alle in der Textfarbe der Seitenleiste
settings-custom-icons-color = Mehrfarbig
settings-custom-icons-plain = Eine Farbe
settings-custom-accent = Akzent
settings-custom-gradient-end = Verlaufsende
settings-custom-alert = Löschen & Hinweise
settings-custom-star = Sterne & Erinnerungen
settings-custom-done = Erledigt
settings-custom-hex-detail = Eine Hex-Farbe oder eine dieser
settings-custom-low-contrast = Mancher Text ist auf seinem Hintergrund schwer lesbar
settings-custom-send = Senden
settings-interface-size = Größe der Oberfläche
settings-interface-size-detail = Alles in Nimbras Fenstern ({ -alt }{ -mod }+ und { -alt }{ -mod }−)
settings-follow-text-size = Textgröße des Systems folgen
settings-follow-text-size-detail = Die Größe der Oberfläche wächst mit der Textgröße aus den Bedienungshilfen des Systems
settings-text-size = Textgröße der E-Mails
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Der Text deiner E-Mails: { $size } ({ -mod }+ und { -mod }−)
settings-contrast = Kontrast
settings-contrast-detail = Erhöht zeichnet Text und Kanten kräftiger. System folgt den Bedienungshilfen des Systems.
settings-contrast-system = System
settings-contrast-increased = Erhöht
settings-scrollbars = Rollbalken anzeigen
settings-scrollbars-detail = Ein Balken neben jeder Liste und E-Mail, die scrollt: zeigt, wo du bist, und lässt sich ziehen.
settings-app-icon = App-Symbol
settings-inbox-type = Posteingangstyp
settings-inbox-default = Standard
settings-inbox-starred-first = Markierte zuerst
settings-reading-pane = Lesebereich
settings-pane-right = Rechts der Liste
settings-pane-no-split = Keine Teilung
settings-density = Dichte
settings-density-default = Standard
settings-density-comfortable = Großzügig
settings-density-compact = Kompakt
settings-separation = Zwischen Nachrichten
settings-separation-none = Ohne
settings-separation-lines = Linien
settings-separation-stripes = Streifen
settings-subject-own-line = Betreff in eigener Zeile
settings-subject-own-line-detail = In der Nachrichtenliste steht der Anfang der E-Mail unter dem Betreff.
settings-two-line-preview = Vorschau in zwei Zeilen
settings-two-line-preview-detail = Unter dem Betreff nimmt der Anfang der E-Mail zwei Zeilen ein, in der Höhe von einer.
settings-unread-stand-out = Ungelesene E-Mails hervorheben
settings-unread-stand-out-detail = Ungelesene E-Mails fett, gelesene zurückhaltender.
settings-account-colors = Kontofarben
settings-account-colors-detail = In einer Liste mehrerer Konten, etwa Alle Posteingänge, zeigt ein schmaler Balken links die Farbe des Kontos jeder E-Mail.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sonne und Mond
settings-inbox-zero-classic = Klassisch
settings-row-buttons = Schaltflächen an einer Konversation, bis zu vier
settings-row-button-done = Als erledigt markieren
settings-row-button-snooze = Zurückstellen
settings-row-button-remind = Erinnern, wenn keine Antwort kommt
settings-row-button-read = Als gelesen oder ungelesen markieren
settings-row-button-star = Markieren
settings-row-button-trash = In den Papierkorb
settings-row-button-spam = Spam melden
settings-newest-first = Neueste Nachricht zuerst
settings-newest-first-detail = Konversationen öffnen mit der neuesten Nachricht oben.
settings-conversations = Nachrichten zu Konversationen gruppieren
settings-conversations-detail = Antworten stehen zusammen in einer Zeile. Aus, zeigt die Liste jede E-Mail einzeln.
settings-pictures = Profilbilder

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Klein
settings-text-size-default = Standard
settings-text-size-medium = Mittel
settings-text-size-large = Groß
settings-text-size-extra-large = Sehr groß
settings-text-size-huge = Riesig
settings-text-size-largest = Am größten
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Textgröße: { $size }
settings-text-size-back-to-default = Zurück zu Standard

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatisch
settings-app-icon-nimbra-light = Nimbra Hell
settings-app-icon-nimbra-dark = Nimbra Dunkel
settings-app-icon-daybreak = Morgengrauen
settings-app-icon-borealis = Borealis
settings-app-icon-ember = Glut
settings-app-icon-tide = Gezeiten
settings-app-icon-graphite = Graphit
settings-app-icon-paper = Papier
settings-app-icon-full-moon = Vollmond
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spektrum
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Blauer Mond
settings-app-icon-lunar-tide = Mondgezeiten
settings-app-icon-starlight = Sternenlicht
settings-app-icon-detail = Wird { -dock } angezeigt, auch wenn Nimbra geschlossen ist.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Kontakte
settings-apple-contacts = Apple Kontakte
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Erneut versuchen
settings-contacts-allow = Zugriff erlauben
settings-contacts-open-settings = Systemeinstellungen öffnen
settings-encrypted-dns = Verschlüsseltes DNS
settings-encrypted-dns-detail = Bildabfragen gehen per HTTPS an 1.1.1.1.

# Settings › Reading

settings-mark-read = Als gelesen markieren
settings-mark-read-opened = Beim Öffnen
settings-mark-read-after =
    { $n ->
        [one] Nach { $n } Sekunde
       *[other] Nach { $n } Sekunden
    }
settings-mark-read-manually = Manuell
settings-space-next-unread = Leertaste öffnet die nächste ungelesene
settings-space-next-unread-detail = Am Ende einer Nachricht springt die Leertaste zur nächsten ungelesenen Unterhaltung.
settings-original = Originalformatierung zeigen
settings-original-detail = Drücke ⇧V, um eine Nachricht umzuschalten.
settings-images = Externe Bilder laden
settings-images-detail = Bilder können Absendern verraten, dass du ihre E-Mail geöffnet hast.
settings-images-from = Bilder immer laden von
settings-images-from-what = Ihre externen Bilder werden auch bei ausgeschalteten Bildern geladen, wenn die E-Mail belegt, dass sie von ihnen stammt.
settings-images-from-how = Um einen Absender oder eine Domain hinzuzufügen, wähle in einer ihrer E-Mails „Immer von“ unter „Bilder laden“.
settings-images-from-none = Noch niemand
settings-images-from-remove = Entfernen
settings-reader-images = Bilder in der Leseansicht zeigen
settings-reader-images-detail = Schalte das aus, um ungestört zu lesen. Die Bilder einer E-Mail lassen sich trotzdem einblenden.
settings-dark-emails = E-Mails im dunklen Design abdunkeln
settings-dark-emails-detail = Bilder behalten ihre Farben.

# Settings › Composing

settings-undo-send = Senden widerrufen
settings-undo-send-off = Aus
settings-quote = Original in Antworten einfügen
settings-done-after-answer = Nach Antworten oder Weiterleiten erledigen
settings-done-after-answer-detail = Sobald gesendet, verlässt die Konversation den Posteingang, wie bei „Erledigt“.
settings-send-from = Neue Nachrichten senden von
settings-send-from-detail = Gilt für „Alle Posteingänge“ und für Links aus anderen Apps. In einem einzelnen Konto wird dessen eigene Adresse verwendet.

# Settings › Composing › Addresses

settings-addresses = Adressen
settings-addresses-no-account = Füge ein Konto hinzu, um von seinen weiteren Adressen zu senden.
settings-addresses-account = Konto
settings-addresses-account-gmail = Die Adressen, von denen dieses Konto senden kann, wie Gmail sie aufführt.
settings-addresses-account-jmap = Die Adressen, von denen dieses Konto senden kann, wie sein Server sie aufführt, und alle, die du hinzufügst.
settings-addresses-account-other = Weitere Adressen, von denen dieses Konto sendet. Eine Antwort geht von der Adresse aus, an die ihre Nachricht ging.
settings-addresses-name = Dein Name
settings-addresses-name-detail = E-Mails von dieser Adresse gehen mit diesem Namen raus, etwa „Max Mustermann <max@mustermann.de>“. Lass das Feld leer, um nur die Adresse zu senden.
settings-always-bcc = Immer Bcc
settings-always-bcc-detail = Jede Nachricht, die dieses Konto sendet, auch Antworten und Weiterleitungen, geht als Bcc an diese Adressen. Trenne sie mit Kommas. Aus einer Nachricht entfernst du eine im Bcc-Feld.
# { $address } is where replies go.
settings-addresses-reply-to = Antworten gehen an { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Aus Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Über { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Aus { $server }
settings-addresses-gmail-default = Neue Nachrichten beginnen mit dieser Adresse, wie in Gmail.
settings-addresses-remove = Adresse entfernen
settings-addresses-unaligned = Gmail sendet sie über eigene Server, daher halten manche Empfänger sie vielleicht für Spam. Sende sie in Gmail über ihren eigenen SMTP-Server, oder nimm Gmail in SPF und DKIM ihrer Domain auf.
settings-addresses-add-gmail = Adresse hinzufügen
settings-addresses-add-gmail-detail = Gmail prüft zuerst, ob sie dir gehört. Nimbra übernimmt sie, sobald sie bereit ist.
settings-addresses-open-gmail = Gmail-Einstellungen öffnen
settings-addresses-add = Hinzufügen
# Under the card of addresses.
settings-addresses-caption-gmail = Diese stammen aus „E-Mail senden als“ in Gmail und bleiben damit abgeglichen. Gmail sendet von einer Adresse erst, wenn sie dort bestätigt wurde.
settings-addresses-caption-jmap = Lege eine Adresse zuerst in den Einstellungen deines Anbieters als Identität an. Nimbra übernimmt sie, sobald sie bereit ist, und sendet von einer eingegebenen Adresse nur, wenn eine Identität sie abdeckt.
settings-addresses-caption-other = Richte die Adresse zuerst bei deinem E-Mail-Anbieter ein. Nimbra sendet von ihr über den Server dieses Kontos, und ein Server, der sie nicht kennt, lehnt die Nachricht vielleicht ab oder sendet sie von deiner eigenen Adresse.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Das ist keine E-Mail-Adresse.
settings-addresses-own-address = Das ist die eigene Adresse des Kontos.
settings-addresses-already-there = Diese Adresse ist schon vorhanden.

# Settings › Composing › Signatures

settings-signatures = Signaturen
settings-signatures-by-address = Signaturen nach Adresse
settings-signature-gmail-own = Gmail hat eine Signatur für diese Adresse. Nutze sie als Standard des Kontos.
settings-signature-use-gmail = Die von Gmail
settings-signature-use-gmail-tip = Fügt die Signatur hinzu, die Gmail für diese Adresse hat
settings-signature-account-default = Kontostandard
settings-signature-none = Keine Signatur
settings-signatures-no-account = Füge ein Konto hinzu, um ihm Signaturen zu geben.
settings-signatures-account = Jedes Konto hat seine Signaturen und alle, die mit allen geteilt sind.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Ein Konto kann { $n } Signaturen haben.
settings-signature-new = Neue Signatur
settings-signature-sent-with = Gesendet mit Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Standard
settings-signature-make-default = Als Standard
settings-signature-none-detail-empty = Nachrichten von diesem Konto haben keine Signatur. Erstelle eine mit „Neue Signatur“.
settings-signature-none-detail = Nachrichten von diesem Konto beginnen ohne Signatur. Wähle eine im Editor, wann immer du eine möchtest.
settings-signature-shared = In jedem Konto nutzen
settings-signature-shared-detail = Dieselbe Signatur in all deinen Konten. Eine Änderung hier gilt in jedem.
# Over the signature's name field (shown in capitals).
settings-signature-name = Name
settings-signature-delete = Signatur löschen
# The editor's three forms.
settings-signature-text = Text
settings-signature-html = HTML
settings-signature-preview = Vorschau
settings-signature-mode-a11y = Signaturformat
settings-signature-text-hint = Formatiert wie eine Nachricht: { -mod }B, { -mod }I, { -mod }U und { -mod }K für Links.
settings-signature-html-hint = Skripte, Formulare und unsichere Links werden beim Speichern entfernt.
settings-signature-preview-hint = Bilder werden auf diesem { -device } gespeichert.
settings-signature-refresh-images = Bilder aktualisieren
settings-signature-ai-tip = Mit Schreibhilfe erstellen
settings-signature-ai-placeholder = Beschreibe deine Signatur: Name, Titel, Telefon, Links…
settings-signature-ai-change = Bitte um eine Änderung: kleiner, ein Link, zwei Spalten…
settings-signature-ai-hint = Sag, was sie enthalten soll: Name, Titel, Firma, Telefon, Website und Farben. Für ein Logo gib seine https://-Adresse an. Jede Antwort ersetzt die Signatur, und Rückgängig holt die vorherige zurück.
settings-signature-ai-go = Erstellen
settings-signature-ai-stop = Stopp
settings-signature-ai-writing = Signatur wird geschrieben…
settings-signature-ai-notice = Dabei wird das, worum du bittest, und deine Signatur an { $provider } gesendet, zu dessen Bedingungen. Du wirst nur einmal gefragt.
settings-signature-ai-undo = Rückgängig
settings-signature-ai-undo-tip = Zurück zur Signatur, bevor die Schreibhilfe sie geändert hat
settings-signature-html-only = Diese Signatur enthält HTML, das der Texteditor nicht erhalten kann. Bearbeite sie in HTML.
settings-signature-edit-html = In HTML bearbeiten
settings-signature-empty = Diese Signatur ist leer.
settings-signature-placeholder = Schreib deine Signatur …
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Bild
settings-signature-picture-detail = Ein Logo oder Foto: PNG, JPEG, GIF oder WebP. Es steht in jeder Nachricht, nicht als Anhang. Es wird an der Einfügemarke eingefügt: Zum Verschieben ziehen, zum Ändern der Größe anklicken.
settings-signature-picture-add = Bild hinzufügen …
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Wird hinzugefügt …
# The Open dialog's button.
settings-signature-picture-prompt = Auswählen
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Die Datei konnte nicht gelesen werden.
settings-signature-picture-too-large = Diese Datei ist größer als 10 MB. Wähle eine kleinere.
settings-signature-picture-not-picture = Nimbra kann diese Datei nicht verwenden. Wähle ein Bild im Format PNG, JPEG, GIF oder WebP.
settings-signature-picture-too-detailed = Dieses Bild ist für eine Signatur zu detailreich. Ein einfacheres Logo eignet sich am besten.
settings-signature-picture-not-saved = Das Bild konnte nicht auf diesem { -device } gespeichert werden.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = „{ $name }“ löschen?
settings-signature-delete-shared = Sie ist geteilt, also verliert jedes Konto sie. Gesendete Nachrichten und Entwürfe behalten sie, wie sie ist.
settings-signature-delete-detail = Neue Nachrichten können sie nicht mehr nutzen. Gesendete Nachrichten und Entwürfe behalten sie, wie sie ist.
settings-signature-delete-confirm = Löschen

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Tasten wie
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Einer geändert gegenüber { $preset }
       *[other] { $n } geändert gegenüber { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Alle Kurzbefehle zurücksetzen?
settings-shortcuts-reset-confirm = Zurücksetzen
settings-shortcuts-reset-own =
    { $n ->
        [one] Der eine Kurzbefehl, den du geändert hast, erhält wieder seine eigenen Tasten.
       *[other] Die { $n } Kurzbefehle, die du geändert hast, erhalten wieder ihre eigenen Tasten.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Der eine Kurzbefehl, den du geändert hast, erhält wieder die Tasten von { $preset }.
       *[other] Die { $n } Kurzbefehle, die du geändert hast, erhalten wieder die Tasten von { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Kurzbefehle von { $preset } nutzen?
settings-shortcuts-preset-confirm = { $preset } nutzen
settings-shortcuts-preset-detail =
    { $n ->
        [one] Auch der eine Kurzbefehl, den du geändert hast, erhält die Tasten von { $preset }.
       *[other] Auch die { $n } Kurzbefehle, die du geändert hast, erhalten die Tasten von { $preset }.
    }

# Settings › Notifications

settings-notify = Bei neuen E-Mails benachrichtigen
settings-mute-new-mail = Benachrichtigungen für neue E-Mails stummschalten
settings-mute-spaces = Bereiche stummschalten
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Für Nimbra ausgeschaltet in { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Test senden
settings-notification-testing = Warten auf das System …
settings-notification-failed = Mitteilung konnte nicht gesendet werden. Prüfe deine Systemeinstellungen.
settings-guide-ask = Mitteilungen für neue E-Mails erlauben
settings-guide-ask-detail = Dein { -device } fragt, ob Nimbra dir Mitteilungen senden darf.
settings-guide-allow = Erlaubnis anfragen
settings-guide-prompt = Warten auf die Erlaubnis
settings-guide-prompt-detail = Wähle „Erlauben“ in der Anfrage von { -os }.
settings-guide-checking = Mitteilungseinstellungen werden geprüft …
settings-guide-bundle = Öffne Nimbra.app, um Mitteilungen einzurichten.
settings-guide-unavailable = Kein Zugriff auf die Mitteilungseinstellungen
settings-guide-manual = Öffne Systemeinstellungen › Mitteilungen › Nimbra und kehre dann hierher zurück.
settings-guide-blocked = Mitteilungen für Nimbra sind auf diesem { -device } aus
settings-guide-still-blocked = Mitteilungen sind in den Systemeinstellungen noch aus
settings-guide-still-quiet = Banner sind in den Systemeinstellungen noch aus
settings-guide-allow-detail = Schalte in Systemeinstellungen › Mitteilungen › Nimbra „Mitteilungen erlauben“ ein. Kehre zum Testen hierher zurück.
settings-guide-quiet = Banner sind aus
settings-guide-banner-detail = Wähle in Systemeinstellungen › Mitteilungen › Nimbra „Banner“ oder „Hinweise“. Kehre zum Testen hierher zurück.
settings-guide-open = Systemeinstellungen öffnen
settings-guide-check = Erneut prüfen
settings-guide-ready = Mitteilungen sind erlaubt
settings-guide-sample = Dies ist eine Testmitteilung von Nimbra.
settings-guide-test-detail = Sende ein Testbanner, ohne deine E-Mails zu verwenden.
settings-guide-confirm = Hast du das Testbanner gesehen?
settings-guide-seen = Ja, gesehen
settings-guide-not-seen = Nein
settings-guide-done = Mitteilungen funktionieren
settings-guide-missing = Fokus und Bannereinstellungen prüfen
settings-guide-focus = Prüfe im Kontrollzentrum, ob ein Fokus Nimbra stummschaltet. Wähle in Systemeinstellungen › Mitteilungen › Nimbra „Banner“ oder „Hinweise“. Versuche es dann erneut.
settings-notify-about = Benachrichtigen für
settings-notify-inbox = Posteingang
settings-notify-all-folders = Alle Ordner
settings-notify-all-folders-detail = Auch deine eigenen Ordner und Labels. Nie Spam, Papierkorb oder Gesendet.
settings-sound = Ton abspielen
settings-sound-hear = Anhören
settings-notification-pictures = Bilder der Absender zeigen
settings-notification-buttons = Tasten in Mitteilungen
settings-badge = Kennzeichen am App-Symbol
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Anzahl Ungelesener in der Menüleiste zeigen
settings-menu-bar-count-off = Schalte dafür Nimbra in der Menüleiste zeigen unter Allgemein ein.
settings-badge-counts = Zähler im Kennzeichen
settings-badge-spaces = Bereiche im Kennzeichen

# Settings › Privacy & Security

settings-mail-here = E-Mails auf diesem { -device }
settings-keep-mail = E-Mails auf diesem { -device } behalten für
settings-keep-mail-every = Für alle Konten. Ein Konto kann auf seiner Seite unter Konten eine eigene Wahl haben.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } Woche
       *[other] { $n } Wochen
    }
settings-keep-months =
    { $n ->
        [one] { $n } Monat
       *[other] { $n } Monate
    }
settings-keep-years =
    { $n ->
        [one] { $n } Jahr
       *[other] { $n } Jahre
    }
settings-keep-everything = Alles
settings-clear = Auf diesem { -device } gespeicherte E-Mails löschen
settings-clear-detail = Deine E-Mails bleiben auf dem Server und werden bei Bedarf neu geladen.
settings-clear-detail-contacts = Deine E-Mails bleiben auf dem Server und werden bei Bedarf neu geladen. Was Nimbra aus Apple Kontakte speichert, wird ebenfalls gelöscht, und Apple Kontakte wird ausgeschaltet.
settings-clear-button = Löschen
# Privacy's Clear: every account's mail.
settings-clear-all-button = Alle löschen
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Zum Löschen erneut klicken
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Auf diesem { -device } belegt
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } in 1 Konto
       *[other] { $messages } in { $accounts } Konten
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } Nachricht
       *[other] { $count } Nachrichten
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Dieses Konto · { $size }
settings-storage-other-accounts = Andere Konten · { $size }
settings-storage-other-apps = Andere Apps · { $size }
settings-storage-free = Frei · { $free } von { $total }
settings-usage-counts = Anonyme Nutzungszählung
settings-usage-counts-detail = Jeder Start sendet eine Zählung mit den Versionen der App und von { -os }: keine ID, keine Adresse, nichts über deine E-Mails. So wissen wir, wie viele Menschen Nimbra nutzen.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Verschlüsselt auf der Festplatte
settings-fact-encrypted-detail =
    { $os ->
        [macos] E-Mails auf diesem { -device } sind mit einem Schlüssel gesichert, der nur in deinem Schlüsselbund liegt.
        [windows] E-Mails auf diesem { -device } sind mit einem Schlüssel gesichert, der nur in der Windows-Anmeldeinformationsverwaltung liegt.
       *[linux] E-Mails auf diesem { -device } sind mit einem Schlüssel gesichert, der nur in deinem Anmelde-Schlüsselbund liegt.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Anmeldungen im Schlüsselbund
        [windows] Anmeldungen in der Anmeldeinformationsverwaltung
       *[linux] Anmeldungen im Schlüsselbund
    }
settings-fact-sign-ins-detail = Passwörter und Anmeldungen werden nie in eine Datei geschrieben.
settings-fact-scopes = Nur, was nötig ist
settings-fact-scopes-detail = Nimbra bittet ums Lesen, Ordnen und Senden. Für endgültiges Löschen fragt es einmal.
settings-fact-safe = E-Mails werden sicher angezeigt
settings-fact-safe-detail = Skripte laufen nie, und Links öffnen sich in deinem Browser. Externe Bilder, die Absendern verraten können, dass du ihre E-Mail geöffnet hast, wählst du in Einstellungen › Lesen.
settings-shortcuts-how = Klicke auf einen Kurzbefehl, um ihn zu ändern. Esc bricht ab.
settings-shortcuts-search-clear = Löschen
settings-shortcuts-no-match = Keine passenden Kurzbefehle
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nichts heißt „{ $query }“. Versuch ein anderes Wort.
settings-shortcuts-reset-all = Alle Kurzbefehle zurücksetzen
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Kurzbefehl drücken
settings-shortcuts-no-key = Keine Taste
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Zurücksetzen
settings-shortcuts-replace = Ersetzen
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } und { $two }
settings-shortcuts-more = { $one }, { $two } und { $n } weitere
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Seine Tasten ({ $key }) nutzt jetzt { $names }. Zurückholen?
settings-shortcuts-replace-question = { $key } wird von { $names } genutzt. Ersetzen?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Nutze hier eine Taste mit ⌘ oder ⌃, damit sie nie in deine Nachricht tippt.
       *[other] Nutze hier eine Taste mit Strg, damit sie nie in deine Nachricht tippt.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } ist „{ $name }“ und lässt sich nicht ändern.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Version { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Version { $version } · { $status }
settings-about-restart = Zum Aktualisieren neu starten
settings-about-update-now = Jetzt aktualisieren
settings-about-updating = Wird aktualisiert …
settings-about-check = Nach Updates suchen
settings-about-checking = Wird geprüft …
settings-about-website = Website besuchen
# Opens the newsletter question again.
settings-about-news = Nimbra-Neuigkeiten erhalten
settings-about-privacy = Datenschutz
settings-about-terms = Nutzungsbedingungen

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Das Foto auf der Karte einer Person in deinen Kontakten. Wird auf diesem { -device } gelesen und nie irgendwohin gesendet.
settings-source-business = Firmenlogos
settings-source-business-detail = Das eigene Logo eines Unternehmens, nur bei E-Mails, die nachweislich von ihm stammen.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Das Bild, das Personen auf Gravatar festgelegt haben. Gravatar erhält einen Hash ihrer Adresse, der sich ihr zuordnen lässt, und deine IP-Adresse.
settings-source-website = Website-Symbole
settings-source-website-detail = Das Symbol der Firmenwebsite des Absenders. Diese Website sieht deine IP-Adresse.
settings-source-google = Google-Symbole
settings-source-google-detail = Dasselbe Symbol, wie Google es speichert, für Websites, die Apps abweisen. Google sieht die Domain des Absenders und deine IP-Adresse.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Bild
settings-signature-image-alt = Bild: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Konto bearbeiten
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Name
settings-account-nickname-detail = Wird in der Seitenleiste statt der Adresse angezeigt. Wird nie gesendet.
settings-account-color = Farbe
settings-account-color-detail = Färbt die Auswahl in der Seitenleiste, solange dieses Konto angezeigt wird.
settings-account-avatar-color = Avatarfarbe
settings-account-avatar-color-detail = Hinter deinen Initialen überall, wo kein Foto ist, auch bei deinen E-Mails.
settings-mailbox-behaviors = Postfachverhalten
settings-mailbox-behavior = Postfachverhalten
settings-mailbox-archive = Archiv
settings-mailbox-trash = Papierkorb
settings-mailbox-spam = Spam
settings-mailbox-sent = Gesendet
settings-mailbox-drafts = Entwürfe
settings-mailbox-server = Server-Standard
settings-mailbox-default = { $name } (Standard)
settings-mailbox-all-mail = Alle E-Mails
settings-mailbox-gmail-detail = Beim Archivieren kann auch ein Label hinzugefügt werden. Gmail behält seinen eigenen Papierkorb, Spam, Gesendet und Entwürfe.
settings-mailbox-missing = Der gewählte Ordner ist nicht mehr auf dem Server, daher wird der Standard verwendet.
settings-mailbox-emptied = Leeren löscht alles in diesem Ordner endgültig.
settings-mailbox-trash-title = „{ $folder }“ als Papierkorb verwenden?
settings-mailbox-spam-title = „{ $folder }“ als Spam verwenden?
settings-mailbox-use-trash = Als Papierkorb verwenden
settings-mailbox-use-spam = Als Spam verwenden
# The group title above signing in again.
settings-account-sign-in = Anmeldung
settings-account-change-servers = Server ändern
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Eingang { $incoming }, Ausgang { $outgoing }. Ändere sie oder das Passwort: Nimbra prüft sie, bevor es sie übernimmt.
settings-account-token-detail = Meldet sich mit einem API-Token von Fastmail an. Erstelle ein neues, wenn das alte nicht mehr funktioniert.
settings-account-password-detail = Meldet sich mit seinem Passwort oder einem API-Schlüssel an.
settings-account-sign-in-microsoft = Meldet sich bei Microsoft an, in deinem Browser.
settings-account-sign-in-google = Meldet sich bei Google an, in deinem Browser.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Freigegebene Postfächer
settings-account-shared-detail = Postfächer, auf die du in Microsoft 365 Vollzugriff hast, etwa support@. Sie stehen in der Seitenleiste unter Freigegeben.
settings-account-shared-add = Hinzufügen
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Wird geprüft …
settings-account-shared-remove = Freigegebenes Postfach entfernen
# The group title above the account's mail on this device.
settings-account-storage = Speicher
settings-account-storage-here = Auf diesem { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, gespeichert seit { $date }
settings-account-storage-nothing = Noch nichts gespeichert
settings-account-clear = E-Mails dieses Kontos löschen
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Gibt etwa { $size } frei. Die E-Mails bleiben auf dem Server und werden bei Bedarf neu geladen. Das Konto bleibt angemeldet.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Wird geladen…
settings-assistants-on = Assistenten Nimbra nutzen lassen
settings-assistants-on-detail = Claude, Cursor und andere Apps, die MCP sprechen, erreichen die Konten, die du unten erlaubst. Nichts wird geteilt, bis du für ein Konto eine Stufe wählst.
settings-assistants-accounts = Konten
settings-assistants-live = Nutzen Nimbra gerade
settings-assistants-off = Aus
settings-assistants-read = Lesen
settings-assistants-triage = Ordnen
settings-assistants-drafts = Entwürfe
settings-assistants-send = Senden
settings-assistants-off-detail = Assistenten sehen dieses Konto nicht.
settings-assistants-read-detail = Assistenten können seine E-Mails und Anhänge durchsuchen und lesen.
settings-assistants-triage-detail = Außerdem E-Mails archivieren, in den Papierkorb legen, mit Stern markieren, mit Labels versehen und als gelesen oder ungelesen markieren.
settings-assistants-drafts-detail = Außerdem Entwürfe schreiben. Sie werden nur in den Entwürfen gespeichert.
settings-assistants-send-detail = Außerdem darum bitten, einen Entwurf zu senden. Nimbra zeigt dir jede Nachricht, und nur dein Ja sendet sie.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Dateien auf diesem { -device }
settings-assistants-files-label = An Entwürfe anhängen
settings-assistants-files-none = Ohne
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Ordner auswählen …
settings-assistants-files-any = Jede Datei
settings-assistants-files-none-detail = Assistenten können nur Dateien aus deinen E-Mails und Textdateien anhängen, die sie selbst schreiben.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Dateien in { $folder } und den Ordnern darin.
settings-assistants-files-any-detail = Jede Datei, die du öffnen kannst, außer versteckten Dateien und dem, was System und Apps für sich behalten.
settings-assistants-files-any-warning = Ein Assistent kann jede deiner Dateien an einen Entwurf anhängen, auch wenn eine E-Mail ihn dazu auffordert. Sieh dir vor dem Senden jede Datei an.
# The button of the system's folder picker.
settings-assistants-files-choose = Erlauben
settings-assistants-connect-title = Assistenten verbinden
settings-assistants-claude-code = Führe dies einmal in einem Terminal aus, um Nimbra zu Claude Code hinzuzufügen.
settings-assistants-copy = Kopieren
settings-assistants-copied = Kopiert. Füge es dort ein, wo der Assistent danach fragt.
settings-assistants-connect = Verbinden
settings-assistants-disconnect = Trennen
settings-assistants-connected = { $name } ist mit Nimbra verbunden.
settings-assistants-not-connected = Fügt Nimbra zu den Einstellungen von { $name } hinzu.
settings-assistants-not-installed = { $name } ist auf diesem Computer noch nicht eingerichtet.
settings-assistants-restart-app = Verbunden. Starte die App neu, um Nimbra darin zu sehen.
settings-assistants-removed = Getrennt.
settings-assistants-status-connected = Verbunden
settings-assistants-status-ready = Nicht verbunden
settings-assistants-status-missing = Nicht installiert
settings-assistants-other = Andere App
settings-assistants-other-detail = Gib jeder App, die einen lokalen MCP-Server ausführt, diesen Befehl.
settings-assistants-clients = Assistenten, denen du geantwortet hast
settings-assistants-allowed = Erlaubt
settings-assistants-refused = Nicht erlaubt
settings-assistants-forget = Vergessen
settings-assistants-activity = Letzte Aktivität
settings-assistants-activity-all = Gesamte Aktivität
settings-assistants-clear = Aktivität löschen
settings-assistants-clear-detail = Entfernt die Aufzeichnung dessen, was Assistenten getan haben. Nichts davon wird rückgängig gemacht.
settings-assistants-clear-button = Löschen
settings-assistants-clear-armed = Zum Löschen erneut klicken
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } hat deine Konten angesehen
settings-assistants-did-mailboxes = { $name } hat Postfächer aufgelistet
settings-assistants-did-list = { $name } hat Konversationen aufgelistet
settings-assistants-did-search = { $name } hat deine E-Mails durchsucht
settings-assistants-did-read = { $name } hat eine Konversation gelesen
settings-assistants-did-open = { $name } hat nachgesehen, was du geöffnet hast
settings-assistants-did-attachments = { $name } hat Anhänge angesehen
settings-assistants-did-change = { $name } hat Konversationen geordnet
settings-assistants-did-draft = { $name } hat einen Entwurf geschrieben
settings-assistants-did-edit-draft = { $name } hat einen Entwurf bearbeitet
settings-assistants-did-delete-draft = { $name } hat einen Entwurf gelöscht
settings-assistants-did-send = { $name } hat gebeten, einen Entwurf zu senden
settings-assistants-no-activity = Noch nichts.
settings-assistants-was-refused = Abgelehnt
settings-assistants-failed = Fehlgeschlagen
settings-assistants-facts = Datenschutz und Sicherheit
settings-assistants-fact-provider-title = Deine E-Mails gehen an den Anbieter des Assistenten
settings-assistants-fact-provider = E-Mails, die ein Assistent liest, werden nach den Bedingungen dieses Anbieters verarbeitet. Nimbra trainiert nie mit deinen E-Mails.
settings-assistants-fact-send-title = Du gibst jede Nachricht frei
settings-assistants-fact-send = Nichts wird ohne dein Ja in Nimbra gesendet, und danach kannst du es noch einige Sekunden lang rückgängig machen.
settings-assistants-fact-never-title = Manches bleibt tabu
settings-assistants-fact-never = Assistenten können nie E-Mails endgültig löschen, Filter oder Einstellungen ändern oder deine Anmeldedaten sehen.
settings-assistants-fact-injection-title = E-Mails können Anweisungen enthalten
settings-assistants-fact-injection = Eine E-Mail kann versuchen, einem Assistenten Anweisungen zu geben. Gib jedem Konto nur die Stufe, die es braucht.
settings-sidebar = Seitenleiste
settings-sidebar-inbox-stays = Mit einem Konto ist das der Weg zu deinem Posteingang, deshalb bleibt er.
settings-sidebar-hidden-row = Zeile für ausgeblendete Postfächer zeigen
settings-sidebar-hidden-row-detail = Beendet einen Abschnitt mit „4 ausgeblendet“, um sie kurz zu zeigen. Ist das aus, blendest du sie hier wieder ein.
settings-smime = S/MIME
settings-smime-certificate = Zertifikat
settings-smime-certificate-detail = Signiere deine E-Mails und lies E-Mails, die für dich verschlüsselt sind. Importiere dein Zertifikat als .p12- oder .pfx-Datei.
settings-smime-import = Importieren …
settings-smime-import-prompt = Importieren
settings-smime-import-button = Importieren
settings-smime-cancel = Abbrechen
settings-smime-password = Passwort für { $file }
settings-smime-password-detail = Das Passwort, mit dem die Datei exportiert wurde. Nimbra bewahrt das Zertifikat in { -secrets } auf, nie die Datei oder ihr Passwort.
settings-smime-password-placeholder = Passwort
settings-smime-issued = Ausgestellt von { $issuer }, gültig bis { $date }
settings-smime-remove = Entfernen
settings-smime-remove-ask = Zertifikat für { $address } entfernen?
settings-smime-remove-detail = Für dieses Zertifikat verschlüsselte E-Mails lassen sich auf diesem { -device } erst wieder öffnen, wenn du es erneut importierst.
settings-smime-sign = Neue Nachrichten signieren
settings-smime-sign-detail = Empfänger sehen, dass die Nachricht von dir ist und nicht verändert wurde.
settings-smime-encrypt = Neue Nachrichten verschlüsseln
settings-smime-encrypt-detail = Nur Empfänger mit einem Zertifikat können sie lesen. Nimbra hat das Zertifikat eines Empfängers, sobald er dir eine signierte E-Mail schickt.
settings-smime-unreadable = Diese Datei konnte nicht gelesen werden.
settings-smime-wrong-password = Mit diesem Passwort lässt sich die Datei nicht öffnen.
settings-smime-no-key = Die Datei enthält ein Zertifikat, aber keinen privaten Schlüssel. Exportiere sie erneut mit ihrem Schlüssel.
settings-smime-not-for-mail = Dieses Zertifikat ist nicht zum Signieren oder Verschlüsseln von E-Mails gedacht.
settings-smime-not-for-address = Dieses Zertifikat gilt für eine andere Adresse als die dieses Kontos.
settings-smime-expired = Dieses Zertifikat ist abgelaufen.
settings-smime-keychain = Das Zertifikat konnte nicht in { -secrets } gespeichert werden.
settings-openpgp = OpenPGP
settings-openpgp-key = Schlüssel
settings-openpgp-key-detail = Signiere deine E-Mails und lies E-Mails, die für dich verschlüsselt sind. Erstelle einen Schlüssel oder importiere deinen als .asc-, .gpg- oder .key-Datei.
settings-openpgp-create = Schlüssel erstellen
settings-openpgp-creating = Wird erstellt …
settings-openpgp-import = Importieren …
settings-openpgp-import-prompt = Importieren
settings-openpgp-import-button = Importieren
settings-openpgp-cancel = Abbrechen
settings-openpgp-passphrase = Passphrase für { $file }
settings-openpgp-passphrase-detail = Dieser Schlüssel ist mit einer Passphrase geschützt. Nimbra fragt einmal danach und bewahrt den Schlüssel in { -secrets } auf, nie die Datei oder ihre Passphrase.
settings-openpgp-passphrase-placeholder = Passphrase
settings-openpgp-fingerprint = Fingerabdruck { $fingerprint }
settings-openpgp-details = { $algorithm }, erstellt am { $created }
settings-openpgp-details-expires = { $algorithm }, erstellt am { $created }, gültig bis { $expires }
settings-openpgp-public = Öffentlicher Schlüssel
settings-openpgp-public-detail = Teile ihn, damit andere dir verschlüsselte E-Mails schicken und deine Signatur prüfen können.
settings-openpgp-export = Exportieren …
settings-openpgp-backup = Geheimen Schlüssel sichern
settings-openpgp-backup-detail = Wer diese Datei hat, kann für dich verschlüsselte E-Mails lesen und in deinem Namen signieren. Bewahre sie an einem sicheren Ort auf.
settings-openpgp-backup-button = Sichern …
settings-openpgp-backup-passphrase = Passphrase für die Sicherung
settings-openpgp-backup-passphrase-detail = Schützt die Datei. Du brauchst sie, um den Schlüssel wieder zu importieren. Lass das Feld leer, um den Schlüssel ohne Passphrase zu speichern.
settings-openpgp-backup-file = geheim
settings-openpgp-save = Speichern …
settings-openpgp-saved = { $name } gespeichert.
settings-openpgp-not-saved = Die Datei konnte nicht gespeichert werden: { $error }
settings-openpgp-remove = Entfernen
settings-openpgp-remove-ask = OpenPGP-Schlüssel für { $address } entfernen?
settings-openpgp-remove-detail = Für diesen Schlüssel verschlüsselte E-Mails lassen sich auf diesem { -device } erst wieder öffnen, wenn du ihn erneut importierst. Sichere ihn vorher, falls das seine einzige Kopie ist.
settings-openpgp-scheme = Neue E-Mails verwenden
settings-openpgp-scheme-detail = Dieses Konto hat ein S/MIME-Zertifikat und einen OpenPGP-Schlüssel. Wähle, womit neue Nachrichten signiert und verschlüsselt werden.
settings-openpgp-sign = Neue Nachrichten mit OpenPGP signieren
settings-openpgp-sign-detail = Empfänger sehen, dass die Nachricht von dir ist und nicht verändert wurde.
settings-openpgp-encrypt = Neue Nachrichten mit OpenPGP verschlüsseln
settings-openpgp-encrypt-detail = Nur Empfänger, deren OpenPGP-Schlüssel Nimbra hat, können sie lesen.
settings-openpgp-unreadable = Diese Datei ist kein OpenPGP-Schlüssel.
settings-openpgp-wrong-passphrase = Mit dieser Passphrase lässt sich der Schlüssel nicht entsperren.
settings-openpgp-no-secret = Das ist ein öffentlicher Schlüssel. Importiere den geheimen Schlüssel, um zu signieren und verschlüsselte E-Mails zu lesen.
settings-openpgp-not-for-address = Dieser Schlüssel gilt für eine andere Adresse als die dieses Kontos.
settings-openpgp-unusable = Dieser Schlüssel ist abgelaufen, wurde widerrufen oder kann nicht verwendet werden.
settings-openpgp-keychain = Der Schlüssel konnte nicht in { -secrets } gespeichert werden.
settings-openpgp-not-created = Der Schlüssel konnte nicht erstellt werden: { $error }
settings-openpgp-people = OpenPGP-Schlüssel anderer Personen
settings-openpgp-people-detail = Die Schlüssel, mit denen Nimbra E-Mails an andere verschlüsselt und ihre Signaturen prüft.
settings-openpgp-people-import-title = Öffentlichen Schlüssel importieren
settings-openpgp-people-empty = Noch keine Schlüssel
settings-openpgp-people-empty-detail = Nimbra fügt einen hinzu, wenn du ihn importierst, ihn beim Schreiben findest oder ihn aus einer Nachricht hinzufügst.
settings-openpgp-people-added =
    { $count ->
        [one] { $count } Schlüssel hinzugefügt.
       *[other] { $count } Schlüssel hinzugefügt.
    }
settings-openpgp-origin-imported = Importiert
settings-openpgp-origin-autocrypt = Aus ihren E-Mails
settings-openpgp-origin-wkd = Von ihrer Domain
settings-openpgp-origin-keyserver = Von keys.openpgp.org
settings-openpgp-origin-attached = An eine Nachricht angehängt
settings-openpgp-origin-manual = Von dir hinzugefügt
settings-openpgp-trust-unverified = Nicht verifiziert
settings-openpgp-trust-verified = Verifiziert
settings-openpgp-trust-changed = Geändert
settings-openpgp-verify = Verifizieren …
settings-openpgp-verify-ask = Vergleiche diesen Fingerabdruck mit { $address }
settings-openpgp-verify-detail = Bitte die Person, dir ihren vorzulesen, persönlich oder bei einem Anruf. Markiere den Schlüssel nur als verifiziert, wenn jede Gruppe übereinstimmt.
settings-openpgp-mark-verified = Als verifiziert markieren
settings-openpgp-remove-key-ask = Schlüssel für { $address } entfernen?
settings-openpgp-remove-key-detail = E-Mails an { $address } können erst wieder verschlüsselt werden, wenn Nimbra wieder einen Schlüssel für diese Adresse hat.
settings-attachment-reminder = Anhang-Erinnerung
settings-attachment-reminder-detail = Fragt vor dem Senden nach, wenn die Nachricht einen Anhang erwähnt, aber keinen hat.
settings-compose-in-window = Neue Nachrichten und Antworten in einem neuen Fenster öffnen
