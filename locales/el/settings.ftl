# Settings › General

settings-language = Γλώσσα
settings-language-detail = Μενού, ρυθμίσεις και ειδοποιήσεις. Η επιλογή «Σύστημα» χρησιμοποιεί τη γλώσσα του { -device } σας.
settings-language-system = Σύστημα

# The sections, in the sidebar and as each page's title.
settings-tab-general = Γενικά
settings-tab-accounts = Λογαριασμοί
settings-tab-appearance = Εμφάνιση
settings-tab-reading = Ανάγνωση
settings-tab-composing = Σύνταξη
settings-tab-notifications = Γνωστοποιήσεις
settings-tab-privacy = Απόρρητο και ασφάλεια
settings-tab-assistants = Βοηθοί MCP
settings-tab-shortcuts = Συντομεύσεις
settings-tab-about = Πληροφορίες
settings-tab-diagnostics = Διαγνωστικά
settings-sections-a11y = Ενότητες ρυθμίσεων

settings-cancel = Ακύρωση

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Χωρίς τίτλο
settings-address-name-placeholder = Γιάννης Παπαδόπουλος
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = Όνομα
settings-search = Αναζήτηση ρυθμίσεων
settings-shortcuts-search = Αναζήτηση συντομεύσεων

# Settings search results.
settings-search-empty = Καμία ρύθμιση δεν ταιριάζει

# Settings › Diagnostics

settings-diagnostics-detail = Μια αναφορά για το πώς λειτουργεί το Nimbra, που βοηθά με προβλήματα όπως έναν λογαριασμό που δεν ολοκληρώνει τη φόρτωση. Δημιουργείται σε αυτόν τον υπολογιστή και δεν πηγαίνει πουθενά μέχρι να τη στείλετε ή να την αντιγράψετε. Οι διευθύνσεις, τα συνθηματικά και οι συνδέσεις αποκρύπτονται και δεν περιέχει κανένα μήνυμά σας.
settings-diagnostics-making = Δημιουργία αναφοράς…
settings-diagnostics-email = Email στην υποστήριξη
# { $address } is support's email address.
settings-diagnostics-emailed = Ένα μήνυμα προς { $address } είναι ανοιχτό στο κύριο παράθυρο, με την αναφορά συνημμένη. Προσθέστε τι συνέβη και στείλτε το.
settings-diagnostics-copy = Αντιγραφή
settings-diagnostics-copied = Αντιγράφηκε. Επικολλήστε το σε ένα μήνυμα προς { $address } ή σε μια αναφορά στο GitHub.
settings-diagnostics-log = Εμφάνιση αρχείου καταγραφής
settings-diagnostics-refresh = Ανανέωση
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Μια αναφορά για το πώς λειτουργεί το Nimbra, που βοηθά με προβλήματα όπως έναν λογαριασμό που δεν ολοκληρώνει τη φόρτωση. Δημιουργείται σε αυτόν τον υπολογιστή και δεν πηγαίνει πουθενά μέχρι να τη στείλετε ή να την αντιγράψετε.
settings-diagnostics-private = Οι διευθύνσεις, τα συνθηματικά και οι συνδέσεις αποκρύπτονται και δεν περιέχει κανένα μήνυμά σας.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Δημιουργία αναφοράς
settings-diagnostics-mailbox = Γραμματοκιβώτιο σε προβολή
settings-diagnostics-state-sample = Δείγμα αλληλογραφίας
settings-diagnostics-state-signed-out = Αποσυνδεδεμένο
settings-diagnostics-state-signing-in = Σύνδεση
settings-diagnostics-state-loading = Φόρτωση
settings-diagnostics-state-loaded = Φορτώθηκε
settings-diagnostics-state-failed = Απέτυχε
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Αναμονή για τον διακομιστή, 1 προσπάθεια
       *[other] Αναμονή για τον διακομιστή, { $count } προσπάθειες
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Δεν υπάρχουν ακόμα λογαριασμοί
settings-diagnostics-shown = Σε προβολή
settings-diagnostics-all-kept = Όλα φυλαγμένα
settings-diagnostics-downloading = Λήψη
settings-diagnostics-paused = Σε παύση
settings-diagnostics-stopped = Σταμάτησε
settings-diagnostics-not-started = Δεν ξεκίνησε
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } συζήτηση
       *[other] { $count } συζητήσεις
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = έως { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Τελευταίο σφάλμα: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Αναμένει αποστολή
settings-diagnostics-changes =
    { $n ->
        [one] { $count } αλλαγή
       *[other] { $count } αλλαγές
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Σταμάτησε μία φορά
       *[other] Σταμάτησε { $count } φορές στη σειρά
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Τελευταία προσπάθεια: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Αρχείο καταγραφής
settings-diagnostics-lines =
    { $n ->
        [one] { $count } γραμμή
       *[other] { $count } γραμμές
    }
settings-diagnostics-no-log = Δεν υπάρχει αρχείο καταγραφής σε αυτό το σύστημα.
settings-diagnostics-log-empty = Το αρχείο καταγραφής είναι κενό.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Αναδίπλωση γραμμών
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Εκκαθάριση αρχείου καταγραφής
settings-diagnostics-clear-title = Εκκαθάριση του αρχείου καταγραφής;
settings-diagnostics-clear-detail = Το αρχείο καταγραφής του Nimbra σε αυτόν τον υπολογιστή αδειάζει και οι νέες γραμμές ξεκινούν από τώρα. Αυτό δεν αναιρείται.
settings-diagnostics-clear-confirm = Εκκαθάριση
settings-diagnostics-clear-failed = Δεν ήταν δυνατή η εκκαθάριση του αρχείου καταγραφής.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Αποκλεισμένοι αποστολείς
settings-blocked-what = Τα μηνύματά τους πηγαίνουν κατευθείαν στην ετικέτα «Αποκλεισμένοι», σημειώνονται ως αναγνωσμένα και δεν δίνουν ποτέ γνωστοποίηση.
settings-blocked-how = Για να αποκλείσετε κάποιον, ανοίξτε το μήνυμά του και επιλέξτε «Αποκλεισμός» στο μενού ⋯ του μηνύματος.
settings-blocked-none = Δεν έχει αποκλειστεί κανείς
settings-blocked-unblock = Άρση αποκλεισμού
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Κανένας

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] Το macOS δεν όρισε το Nimbra ως προεπιλεγμένη εφαρμογή αλληλογραφίας. Δοκιμάστε ξανά σε λίγο.
        [windows] Τα Windows δεν όρισαν το Nimbra ως προεπιλεγμένη εφαρμογή αλληλογραφίας. Δοκιμάστε ξανά σε λίγο.
       *[linux] Το σύστημά σας δεν όρισε το Nimbra ως προεπιλεγμένη εφαρμογή αλληλογραφίας. Δοκιμάστε ξανά σε λίγο.
    }

# The dialog before removing an account.
settings-sign-out = Αποσύνδεση
# { $email } is the account's address.
settings-sign-out-title = Αποσύνδεση από το { $email };
settings-sign-out-detail = Το Nimbra αποσυνδέεται από αυτόν και διαγράφει τα μηνύματά του από αυτόν τον { -device }. Τα μηνύματά του στον διακομιστή και οι άλλοι λογαριασμοί σας μένουν όπως είναι.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Απενεργοποίηση λογαριασμού
settings-account-turn-on = Ενεργοποίηση λογαριασμού
# The switch's tip when the account is the only one on.
settings-account-last-on = Τουλάχιστον ένας λογαριασμός μένει ενεργοποιημένος

# Settings › General

settings-login = Άνοιγμα του Nimbra κατά τη σύνδεση
settings-check-every = Έλεγχος για νέα μηνύματα
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } δευτ.
settings-minutes = { $n } λεπ.
settings-save-to = Αποθήκευση συνημμένων σε
settings-save-downloads = Λήψεις
# The choice that picks a folder (before one is picked).
settings-save-other = Άλλος…
settings-save-ask = Ερώτηση κάθε φορά
# The button of the system's folder picker.
settings-save-choose = Επιλογή
# { $folder } is the folder's name.
settings-save-ask-detail = Ρωτά για κάθε αρχείο, ξεκινώντας από τον φάκελο { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Εμφάνιση του Nimbra στη γραμμή μενού
       *[other] Διατήρηση του Nimbra στην περιοχή ειδοποιήσεων
    }
settings-tray-detail =
    { $os ->
        [macos] Ανοίξτε το Nimbra, ελέγξτε για νέα μηνύματα ή κλείστε το από το εικονίδιό του στη γραμμή μενού.
       *[other] Όταν κλείνετε το παράθυρο, το Nimbra συνεχίζει να εκτελείται στην περιοχή ειδοποιήσεων, ελέγχει για νέα μηνύματα και σας ειδοποιεί. Για έξοδο, χρησιμοποιήστε το μενού του εικονιδίου.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Η επιφάνεια εργασίας σας δεν έχει περιοχή ειδοποιήσεων για το Nimbra, οπότε το κλείσιμο του παραθύρου κλείνει και το Nimbra.
settings-auto-update = Αυτόματη ενημέρωση
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Ελέγχει το nimbra.me για νέα έκδοση κάθε λίγες ώρες, τη λαμβάνει στο παρασκήνιο και σας ζητά επανεκκίνηση. Ο έλεγχος δεν στέλνει τίποτα πέρα από το αίτημα.
        [windows] Ελέγχει τις εκδόσεις του Nimbra στο GitHub για νέα έκδοση κάθε λίγες ώρες, τη λαμβάνει στο παρασκήνιο και σας ζητά επανεκκίνηση. Ο έλεγχος δεν στέλνει τίποτα πέρα από το αίτημα.
       *[linux] Ελέγχει το nimbra.me για νέα έκδοση κάθε λίγες ώρες και την προσφέρει. Το σύστημά σας την εγκαθιστά από την πηγή πακέτων του Nimbra και μετά κάνετε επανεκκίνηση. Ο έλεγχος δεν στέλνει τίποτα πέρα από το αίτημα.
    }
settings-mail-app = Προεπιλεγμένη εφαρμογή αλληλογραφίας
settings-mail-app-make-default = Ορισμός ως προεπιλογής
settings-mail-app-windows = Ανοίγει τις Ρυθμίσεις των Windows, όπου επιλέγετε το Nimbra για το email.

# Settings › Accounts

settings-account-add = Προσθήκη λογαριασμού
settings-no-account = Κανένας λογαριασμός ακόμη
settings-drag-to-reorder = Σύρετε για αναδιάταξη
# Tooltips of an account's photo.
settings-account-choose-picture = Επιλογή εικόνας
settings-account-remove-picture = Αφαίρεση εικόνας
settings-account-sign-in-again = Νέα σύνδεση
settings-account-sign-in-again-tip = Σύνδεση με νέο συνθηματικό ή κλειδί API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Νέο διακριτικό
settings-account-new-token-tip = Σύνδεση με νέο διακριτικό API
settings-account-photo-sign-in-tip = Για να εμφανιστεί η φωτογραφία σας από τη Microsoft
settings-account-photo-microsoft = Εμφάνιση της φωτογραφίας σας από τη Microsoft
settings-account-photo-microsoft-detail = Κάντε κλικ στο «Νέα σύνδεση» παραπάνω για να τη μοιραστεί η Microsoft. Μέχρι τότε, μπορείτε να επιλέξετε δική σας εικόνα.
settings-account-photo-google = Εμφάνιση της φωτογραφίας σας από την Google
settings-account-photo-google-detail = Επιτρέψτε μία φορά το βασικό σας προφίλ στο πρόγραμμα περιήγησης, με τον ίδιο λογαριασμό.
settings-account-photo-allow = Να επιτρέπεται
settings-account-photo-letter = Ένα γράμμα αντί για τη φωτογραφία σας;
settings-account-photo-letter-detail = Η Google δίνει αυτή την εικόνα σε κάθε εφαρμογή. Για τη δική σας χρειάζεται ενεργό το People API στο έργο Google Cloud του Nimbra.
settings-account-photo-check-again = Νέος έλεγχος
settings-account-photo-none = Η Google δεν έχει φωτογραφία για αυτόν τον λογαριασμό
settings-account-photo-none-detail = Αν έχετε ορίσει μία, ο διαχειριστής του Workspace ίσως την αποκρύπτει από τις εφαρμογές.

# Settings › Appearance

settings-theme = Θέμα
settings-theme-system = Σύστημα
settings-theme-light = Ανοιχτόχρωμο
settings-theme-dark = Σκουρόχρωμο
settings-colors = Χρώματα
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Προσαρμοσμένα
settings-custom-start = Έναρξη από
settings-custom-start-detail = Αντιγράφει τα φωτεινά και σκούρα χρώματα ενός σετ, για να τα αλλάξετε από εκεί
settings-custom-start-pick = Επιλογή…
settings-custom-editing = Επεξεργασία
settings-custom-editing-detail = Το φωτεινό και το σκούρο θέμα έχουν το καθένα τα δικά του χρώματα
settings-custom-background = Φόντο
settings-custom-text = Κείμενο
settings-custom-sidebar = Πλαϊνή στήλη
settings-custom-sidebar-text = Κείμενο πλαϊνής στήλης
settings-custom-icons = Εικονίδια πλαϊνής στήλης
settings-custom-icons-detail = Φάκελοι και ετικέτες ο καθένας στο δικό του χρώμα, ή όλοι στο χρώμα κειμένου της πλαϊνής στήλης
settings-custom-icons-color = Πολύχρωμα
settings-custom-icons-plain = Ένα χρώμα
settings-custom-accent = Έμφαση
settings-custom-gradient-end = Τέλος διαβάθμισης
settings-custom-alert = Διαγραφή και ειδοποιήσεις
settings-custom-star = Αστέρια και υπενθυμίσεις
settings-custom-done = Ολοκληρώθηκε
settings-custom-hex-detail = Ένα χρώμα hex, ή ένα από αυτά
settings-custom-low-contrast = Κάποιο κείμενο ίσως διαβάζεται δύσκολα στο φόντο του
settings-custom-send = Αποστολή
settings-interface-size = Μέγεθος περιβάλλοντος
settings-interface-size-detail = Όλα όσα υπάρχουν στα παράθυρα του Nimbra ({ -alt }{ -mod }+ και { -alt }{ -mod }−)
settings-follow-text-size = Ακολούθηση μεγέθους κειμένου συστήματος
settings-follow-text-size-detail = Το μέγεθος περιβάλλοντος μεγαλώνει με το μέγεθος κειμένου που ορίζεται στις ρυθμίσεις προσβασιμότητας του συστήματος
settings-text-size = Μέγεθος κειμένου μηνυμάτων
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Το κείμενο των email σας: { $size } ({ -mod }+ και { -mod }−)
settings-contrast = Αντίθεση
settings-contrast-detail = Η αυξημένη σχεδιάζει κείμενο και περιγράμματα πιο έντονα. Το Σύστημα ακολουθεί τις ρυθμίσεις προσβασιμότητας του συστήματος.
settings-contrast-system = Σύστημα
settings-contrast-increased = Αυξημένη
settings-scrollbars = Εμφάνιση γραμμών κύλισης
settings-scrollbars-detail = Μια γραμμή δίπλα σε κάθε λίστα και email που κυλά, για να βλέπετε πού βρίσκεστε και να τη σύρετε.
settings-app-icon = Εικονίδιο εφαρμογής
settings-inbox-type = Τύπος εισερχομένων
settings-inbox-default = Προεπιλογή
settings-inbox-starred-first = Πρώτα με αστέρι
settings-reading-pane = Πλαίσιο ανάγνωσης
settings-pane-right = Δεξιά της λίστας
settings-pane-no-split = Χωρίς διαχωρισμό
settings-density = Πυκνότητα
settings-density-default = Προεπιλογή
settings-density-comfortable = Άνετη
settings-density-compact = Συμπαγής
settings-separation = Ανάμεσα στα μηνύματα
settings-separation-none = Τίποτα
settings-separation-lines = Γραμμές
settings-separation-stripes = Ρίγες
settings-subject-own-line = Θέμα σε δική του γραμμή
settings-subject-own-line-detail = Στη λίστα μηνυμάτων, η αρχή του email εμφανίζεται κάτω από το θέμα.
settings-two-line-preview = Προεπισκόπηση σε δύο γραμμές
settings-two-line-preview-detail = Κάτω από το θέμα, η αρχή του email πιάνει δύο γραμμές, στο ύψος μίας.
settings-unread-stand-out = Ανάδειξη μη αναγνωσμένων email
settings-unread-stand-out-detail = Τα μη αναγνωσμένα με έντονα, τα αναγνωσμένα πιο διακριτικά.
settings-account-colors = Χρώματα λογαριασμών
settings-account-colors-detail = Σε λίστα πολλών λογαριασμών, όπως Όλα τα εισερχόμενα, μια λεπτή μπάρα στα αριστερά κάθε email δείχνει το χρώμα του λογαριασμού του.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Ήλιος και φεγγάρι
settings-inbox-zero-classic = Κλασικό
settings-row-buttons = Κουμπιά σε μια συζήτηση, έως τέσσερα
settings-row-button-done = Σήμανση ως ολοκληρωμένο
settings-row-button-snooze = Αναβολή
settings-row-button-remind = Υπενθύμιση αν δεν υπάρξει απάντηση
settings-row-button-read = Σήμανση ως αναγνωσμένο ή μη αναγνωσμένο
settings-row-button-star = Αστέρι
settings-row-button-trash = Μετακίνηση στον κάδο
settings-row-button-spam = Αναφορά ανεπιθύμητου
settings-newest-first = Πρώτα το νεότερο μήνυμα
settings-newest-first-detail = Οι συζητήσεις ανοίγουν με το πιο πρόσφατο μήνυμα στην κορυφή.
settings-conversations = Ομαδοποίηση μηνυμάτων σε συζητήσεις
settings-conversations-detail = Οι απαντήσεις μένουν μαζί σε μία γραμμή. Όταν είναι ανενεργό, η λίστα δείχνει κάθε email χωριστά.
settings-pictures = Εικόνες προφίλ

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Μικρό
settings-text-size-default = Προεπιλογή
settings-text-size-medium = Μεσαίο
settings-text-size-large = Μεγάλο
settings-text-size-extra-large = Πολύ μεγάλο
settings-text-size-huge = Τεράστιο
settings-text-size-largest = Μέγιστο
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Μέγεθος κειμένου: { $size }
settings-text-size-back-to-default = Επαναφορά στην προεπιλογή

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Αυτόματο
settings-app-icon-nimbra-light = Nimbra ανοιχτόχρωμο
settings-app-icon-nimbra-dark = Nimbra σκουρόχρωμο
settings-app-icon-daybreak = Daybreak
settings-app-icon-borealis = Borealis
settings-app-icon-ember = Ember
settings-app-icon-tide = Tide
settings-app-icon-graphite = Graphite
settings-app-icon-paper = Paper
settings-app-icon-full-moon = Full Moon
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spectrum
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Blue Moon
settings-app-icon-lunar-tide = Lunar Tide
settings-app-icon-starlight = Starlight
settings-app-icon-detail = Εμφανίζεται { -dock }, ακόμη και όταν το Nimbra είναι κλειστό.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Επαφές
settings-apple-contacts = Επαφές Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Δοκιμάστε ξανά
settings-contacts-allow = Παραχώρηση πρόσβασης
settings-contacts-open-settings = Άνοιγμα Ρυθμίσεων συστήματος
settings-encrypted-dns = Κρυπτογραφημένο DNS
settings-encrypted-dns-detail = Οι αναζητήσεις εικόνων γίνονται μέσω 1.1.1.1 με HTTPS.

# Settings › Reading

settings-mark-read = Σήμανση ως αναγνωσμένου
settings-mark-read-opened = Όταν ανοίγει
settings-mark-read-after =
    { $n ->
        [one] Μετά από { $n } δευτερόλεπτο
       *[other] Μετά από { $n } δευτερόλεπτα
    }
settings-mark-read-manually = Χειροκίνητα
settings-space-next-unread = Το διάστημα ανοίγει το επόμενο μη αναγνωσμένο
settings-space-next-unread-detail = Στο τέλος ενός μηνύματος, το πλήκτρο διαστήματος μεταβαίνει στην επόμενη μη αναγνωσμένη συνομιλία.
settings-original = Εμφάνιση αρχικής μορφοποίησης
settings-original-detail = Πατήστε ⇧V για εναλλαγή σε ένα μήνυμα.
settings-images = Φόρτωση απομακρυσμένων εικόνων
settings-images-detail = Οι εικόνες μπορούν να δείξουν στους αποστολείς ότι ανοίξατε το μήνυμά τους.
settings-images-from = Πάντα φόρτωση εικόνων από
settings-images-from-what = Οι απομακρυσμένες εικόνες τους φορτώνουν ακόμη κι όταν οι εικόνες είναι απενεργοποιημένες, όταν το μήνυμα αποδεικνύει ότι προέρχεται από αυτούς.
settings-images-from-how = Για να προσθέσετε αποστολέα ή τομέα, επιλέξτε «Πάντα από» κάτω από τη «Φόρτωση εικόνων» σε ένα μήνυμά τους.
settings-images-from-none = Κανείς ακόμη
settings-images-from-remove = Αφαίρεση
settings-reader-images = Εμφάνιση εικόνων στην προβολή ανάγνωσης
settings-reader-images-detail = Απενεργοποιήστε το για απλή ανάγνωση. Ένα email με εικόνες μπορεί και πάλι να τις εμφανίσει.
settings-dark-emails = Σκούρα email στο σκουρόχρωμο θέμα
settings-dark-emails-detail = Οι εικόνες διατηρούν τα χρώματά τους.

# Settings › Composing

settings-undo-send = Αναίρεση αποστολής
settings-undo-send-off = Ανενεργή
settings-quote = Συμπερίληψη του αρχικού στις απαντήσεις
settings-done-after-answer = Ολοκλήρωση μετά από απάντηση ή προώθηση
settings-done-after-answer-detail = Μόλις σταλεί, η συζήτηση φεύγει από τα Εισερχόμενα, όπως με την Ολοκλήρωση.
settings-send-from = Αποστολή νέων μηνυμάτων από
settings-send-from-detail = Χρησιμοποιείται στα «Όλα τα εισερχόμενα» και για συνδέσμους από άλλες εφαρμογές. Σε έναν μόνο λογαριασμό χρησιμοποιείται η δική του διεύθυνση.

# Settings › Composing › Addresses

settings-addresses = Διευθύνσεις
settings-addresses-no-account = Προσθέστε έναν λογαριασμό για να στέλνετε από τις άλλες διευθύνσεις του.
settings-addresses-account = Λογαριασμός
settings-addresses-account-gmail = Οι διευθύνσεις από τις οποίες μπορεί να στέλνει αυτός ο λογαριασμός, όπως τις αναφέρει το Gmail.
settings-addresses-account-jmap = Οι διευθύνσεις από τις οποίες μπορεί να στέλνει αυτός ο λογαριασμός, όπως τις αναφέρει ο διακομιστής του, και όσες προσθέσετε.
settings-addresses-account-other = Άλλες διευθύνσεις από τις οποίες στέλνει αυτός ο λογαριασμός. Μια απάντηση στέλνεται από τη διεύθυνση στην οποία είχε σταλεί το μήνυμα.
settings-addresses-name = Το όνομά σας
settings-addresses-name-detail = Τα μηνύματα από αυτή τη διεύθυνση στέλνονται με αυτό, όπως «Γιάννης Παπαδόπουλος <giannis@example.com>». Αφήστε το κενό για να στέλνεται μόνο η διεύθυνση.
settings-always-bcc = Πάντα κρυφή κοινοποίηση
settings-always-bcc-detail = Κάθε μήνυμα που στέλνει αυτός ο λογαριασμός, και οι απαντήσεις και οι προωθήσεις, πηγαίνει σε αυτές τις διευθύνσεις ως κρυφή κοινοποίηση. Χωρίστε τες με κόμματα. Αφαιρέστε μία από ένα μήνυμα στο πεδίο Κρυφή κοιν.
# { $address } is where replies go.
settings-addresses-reply-to = Οι απαντήσεις πηγαίνουν στο { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Από το Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Μέσω { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Από { $server }
settings-addresses-gmail-default = Τα νέα μηνύματα ξεκινούν από αυτή, όπως στο Gmail.
settings-addresses-remove = Αφαίρεση διεύθυνσης
settings-addresses-unaligned = Το Gmail τη στέλνει από τους δικούς του διακομιστές, οπότε κάποιοι παραλήπτες ίσως τη θεωρήσουν ανεπιθύμητη. Στο Gmail, στείλτε τη μέσω του δικού της διακομιστή SMTP ή προσθέστε το Gmail στα SPF και DKIM του τομέα της.
settings-addresses-add-gmail = Προσθήκη διεύθυνσης
settings-addresses-add-gmail-detail = Το Gmail ελέγχει πρώτα ότι είναι δική σας. Το Nimbra την εντοπίζει μόλις είναι έτοιμη.
settings-addresses-open-gmail = Άνοιγμα ρυθμίσεων Gmail
settings-addresses-add = Προσθήκη
# Under the card of addresses.
settings-addresses-caption-gmail = Αυτές προέρχονται από την «Αποστολή μηνυμάτων ως» στο Gmail και συγχρονίζονται με αυτό. Το Gmail στέλνει από μια διεύθυνση μόνο αφού επιβεβαιωθεί εκεί.
settings-addresses-caption-jmap = Προσθέστε πρώτα τη διεύθυνση ως ταυτότητα στις ρυθμίσεις του παρόχου σας. Το Nimbra την εντοπίζει μόλις είναι έτοιμη και στέλνει από πληκτρολογημένη διεύθυνση μόνο όταν την καλύπτει μια ταυτότητα.
settings-addresses-caption-other = Ρυθμίστε πρώτα τη διεύθυνση στον πάροχο αλληλογραφίας σας. Το Nimbra στέλνει από αυτή μέσω του διακομιστή αυτού του λογαριασμού και ένας διακομιστής που δεν τη γνωρίζει ίσως απορρίψει το μήνυμα ή το στείλει από τη δική σας διεύθυνση.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Αυτή δεν είναι διεύθυνση email.
settings-addresses-own-address = Αυτή είναι η διεύθυνση του ίδιου του λογαριασμού.
settings-addresses-already-there = Αυτή η διεύθυνση υπάρχει ήδη.

# Settings › Composing › Signatures

settings-signatures = Υπογραφές
settings-signatures-by-address = Υπογραφές ανά διεύθυνση
settings-signature-gmail-own = Το Gmail έχει υπογραφή για αυτή τη διεύθυνση. Χρησιμοποιήστε την ως προεπιλογή του λογαριασμού.
settings-signature-use-gmail = Χρήση του Gmail
settings-signature-use-gmail-tip = Προσθέτει την υπογραφή που έχει το Gmail για αυτή τη διεύθυνση
settings-signature-account-default = Προεπιλογή λογαριασμού
settings-signature-none = Χωρίς υπογραφή
settings-signatures-no-account = Προσθέστε έναν λογαριασμό για να του δώσετε υπογραφές.
settings-signatures-account = Κάθε λογαριασμός έχει τις υπογραφές του και όσες είναι κοινές για όλους.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Ένας λογαριασμός μπορεί να έχει { $n } υπογραφές.
settings-signature-new = Νέα υπογραφή
settings-signature-sent-with = Στάλθηκε με το Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Προεπιλογή
settings-signature-make-default = Ορισμός ως προεπιλογής
settings-signature-none-detail-empty = Τα μηνύματα από αυτόν τον λογαριασμό δεν έχουν υπογραφή. Δημιουργήστε μία με «Νέα υπογραφή».
settings-signature-none-detail = Τα μηνύματα από αυτόν τον λογαριασμό ξεκινούν χωρίς υπογραφή. Επιλέξτε μία στη σύνταξη όποτε τη θέλετε.
settings-signature-shared = Χρήση σε κάθε λογαριασμό
settings-signature-shared-detail = Η ίδια υπογραφή σε όλους τους λογαριασμούς σας. Μια αλλαγή εδώ εμφανίζεται σε όλους.
# Over the signature's name field (shown in capitals).
settings-signature-name = Όνομα
settings-signature-delete = Διαγραφή υπογραφής
# The editor's three forms.
settings-signature-text = Κείμενο
settings-signature-html = HTML
settings-signature-preview = Προεπισκόπηση
settings-signature-mode-a11y = Μορφή υπογραφής
settings-signature-text-hint = Μορφοποίηση όπως σε μήνυμα: { -mod }B, { -mod }I, { -mod }U και { -mod }K για συνδέσμους.
settings-signature-html-hint = Τα σενάρια, οι φόρμες και οι μη ασφαλείς σύνδεσμοι αφαιρούνται κατά την αποθήκευση.
settings-signature-preview-hint = Οι εικόνες φυλάσσονται σε αυτόν τον { -device }.
settings-signature-refresh-images = Ανανέωση εικόνων
settings-signature-ai-tip = Δημιουργία με τη βοήθεια γραφής
settings-signature-ai-placeholder = Περιγράψτε την υπογραφή σας: όνομα, τίτλος, τηλέφωνο, σύνδεσμοι…
settings-signature-ai-change = Ζητήστε μια αλλαγή: μικρότερη, ένας σύνδεσμος, δύο στήλες…
settings-signature-ai-hint = Πείτε τι πρέπει να έχει: όνομα, τίτλο, εταιρεία, τηλέφωνο, ιστότοπο και χρώματα. Για λογότυπο, δώστε τη διεύθυνση https:// του. Κάθε απάντηση αντικαθιστά την υπογραφή, και η Αναίρεση φέρνει πίσω την προηγούμενη.
settings-signature-ai-go = Δημιουργία
settings-signature-ai-stop = Διακοπή
settings-signature-ai-writing = Γράφεται η υπογραφή σας…
settings-signature-ai-notice = Αυτό στέλνει ό,τι ζητάτε, και την υπογραφή που έχετε, στο { $provider }, με τους όρους του. Θα ερωτηθείτε μόνο μία φορά.
settings-signature-ai-undo = Αναίρεση
settings-signature-ai-undo-tip = Πίσω στην υπογραφή πριν την αλλάξει η βοήθεια γραφής
settings-signature-html-only = Αυτή η υπογραφή έχει HTML που ο επεξεργαστής κειμένου δεν μπορεί να διατηρήσει. Επεξεργαστείτε την σε HTML.
settings-signature-edit-html = Επεξεργασία σε HTML
settings-signature-empty = Αυτή η υπογραφή είναι κενή.
settings-signature-placeholder = Γράψτε την υπογραφή σας…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Εικόνα
settings-signature-picture-detail = Ένα λογότυπο ή μια φωτογραφία: PNG, JPEG, GIF ή WebP. Μπαίνει μέσα σε κάθε μήνυμα, όχι ως συνημμένο. Μπαίνει στη θέση του δρομέα: σύρετέ το για να το μετακινήσετε και πατήστε το για να αλλάξετε το μέγεθός του.
settings-signature-picture-add = Προσθήκη εικόνας…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Προσθήκη…
# The Open dialog's button.
settings-signature-picture-prompt = Επιλογή
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Δεν ήταν δυνατή η ανάγνωση του αρχείου.
settings-signature-picture-too-large = Αυτό το αρχείο ξεπερνά τα 10 MB. Επιλέξτε ένα μικρότερο.
settings-signature-picture-not-picture = Το Nimbra δεν μπορεί να χρησιμοποιήσει αυτό το αρχείο. Επιλέξτε μια εικόνα PNG, JPEG, GIF ή WebP.
settings-signature-picture-too-detailed = Αυτή η εικόνα έχει πολλές λεπτομέρειες για υπογραφή. Ένα πιο απλό λογότυπο ταιριάζει καλύτερα.
settings-signature-picture-not-saved = Δεν ήταν δυνατή η αποθήκευση της εικόνας σε αυτόν τον { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Διαγραφή «{ $name }»;
settings-signature-delete-shared = Είναι κοινή, οπότε τη χάνουν όλοι οι λογαριασμοί. Τα μηνύματα που έχουν ήδη σταλεί και τα πρόχειρα την κρατούν όπως είναι.
settings-signature-delete-detail = Τα νέα μηνύματα δεν μπορούν πια να τη χρησιμοποιήσουν. Τα μηνύματα που έχουν ήδη σταλεί και τα πρόχειρα την κρατούν όπως είναι.
settings-signature-delete-confirm = Διαγραφή

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Πλήκτρα όπως
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Μία αλλαγή σε σχέση με το { $preset }
       *[other] { $n } αλλαγές σε σχέση με το { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Επαναφορά όλων των συντομεύσεων;
settings-shortcuts-reset-confirm = Επαναφορά
settings-shortcuts-reset-own =
    { $n ->
        [one] Η μία συντόμευση που αλλάξατε επιστρέφει στα δικά της πλήκτρα.
       *[other] Οι { $n } συντομεύσεις που αλλάξατε επιστρέφουν στα δικά τους πλήκτρα.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Η μία συντόμευση που αλλάξατε επιστρέφει στα πλήκτρα του { $preset }.
       *[other] Οι { $n } συντομεύσεις που αλλάξατε επιστρέφουν στα πλήκτρα του { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Χρήση των συντομεύσεων του { $preset };
settings-shortcuts-preset-confirm = Χρήση του { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Και η μία συντόμευση που αλλάξατε παίρνει τα πλήκτρα του { $preset }.
       *[other] Και οι { $n } συντομεύσεις που αλλάξατε παίρνουν τα πλήκτρα του { $preset }.
    }

# Settings › Notifications

settings-notify = Γνωστοποίηση για νέα μηνύματα
settings-mute-new-mail = Σίγαση ειδοποιήσεων για νέα μηνύματα
settings-mute-spaces = Σίγαση χώρων
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Απενεργοποιημένες για το Nimbra στις { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Αποστολή δοκιμής
settings-notification-testing = Αναμονή για το σύστημα…
settings-notification-failed = Δεν ήταν δυνατή η αποστολή γνωστοποίησης. Ελέγξτε τις ρυθμίσεις συστήματος.
settings-guide-ask = Να επιτρέπονται ειδοποιήσεις για νέα μηνύματα
settings-guide-ask-detail = Το { -device } θα ρωτήσει αν το Nimbra μπορεί να σας στέλνει γνωστοποιήσεις.
settings-guide-allow = Αίτημα άδειας
settings-guide-prompt = Αναμονή για άδεια
settings-guide-prompt-detail = Επιλέξτε «Αποδοχή» στο αίτημα του { -os }.
settings-guide-checking = Έλεγχος ρυθμίσεων γνωστοποιήσεων…
settings-guide-bundle = Ανοίξτε το Nimbra.app για να ρυθμίσετε τις γνωστοποιήσεις.
settings-guide-unavailable = Δεν ήταν δυνατή η πρόσβαση στις ρυθμίσεις γνωστοποιήσεων
settings-guide-manual = Ανοίξτε Ρυθμίσεις συστήματος › Γνωστοποιήσεις › Nimbra και επιστρέψτε εδώ.
settings-guide-blocked = Οι γνωστοποιήσεις του Nimbra είναι απενεργοποιημένες σε αυτό το { -device }
settings-guide-still-blocked = Οι γνωστοποιήσεις είναι ακόμη απενεργοποιημένες στις Ρυθμίσεις συστήματος
settings-guide-still-quiet = Τα πλαίσια είναι ακόμη απενεργοποιημένα στις Ρυθμίσεις συστήματος
settings-guide-allow-detail = Στις Ρυθμίσεις συστήματος › Γνωστοποιήσεις › Nimbra, ενεργοποιήστε το «Να επιτρέπονται οι γνωστοποιήσεις». Επιστρέψτε εδώ για δοκιμή.
settings-guide-quiet = Τα πλαίσια είναι απενεργοποιημένα
settings-guide-banner-detail = Στις Ρυθμίσεις συστήματος › Γνωστοποιήσεις › Nimbra, επιλέξτε «Πλαίσια» ή «Ειδοποιήσεις». Επιστρέψτε εδώ για δοκιμή.
settings-guide-open = Άνοιγμα Ρυθμίσεων συστήματος
settings-guide-check = Νέος έλεγχος
settings-guide-ready = Οι γνωστοποιήσεις επιτρέπονται
settings-guide-sample = Αυτή είναι μια δοκιμαστική γνωστοποίηση από το Nimbra.
settings-guide-test-detail = Στείλτε ένα δοκιμαστικό πλαίσιο χωρίς να χρησιμοποιηθεί η αλληλογραφία σας.
settings-guide-confirm = Είδατε το δοκιμαστικό πλαίσιο;
settings-guide-seen = Ναι, το είδα
settings-guide-not-seen = Όχι
settings-guide-done = Οι γνωστοποιήσεις λειτουργούν
settings-guide-missing = Ελέγξτε την Εστίαση και τα πλαίσια
settings-guide-focus = Στο Κέντρο ελέγχου, ελέγξτε αν μια Εστίαση σιγάζει το Nimbra. Στις Ρυθμίσεις συστήματος › Γνωστοποιήσεις › Nimbra, επιλέξτε «Πλαίσια» ή «Ειδοποιήσεις». Μετά δοκιμάστε ξανά.
settings-notify-about = Γνωστοποίηση για
settings-notify-inbox = Εισερχόμενα
settings-notify-all-folders = Όλους τους φακέλους
settings-notify-all-folders-detail = Και τους δικούς σας φακέλους και ετικέτες. Ποτέ τα Ανεπιθύμητα, τον Κάδο ή τα Απεσταλμένα.
settings-sound = Αναπαραγωγή ήχου
settings-sound-hear = Ακρόαση
settings-notification-pictures = Εμφάνιση εικόνων αποστολέων
settings-notification-buttons = Κουμπιά γνωστοποιήσεων
settings-badge = Σήμα στο εικονίδιο εφαρμογής
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Εμφάνιση αδιάβαστων στη γραμμή μενού
settings-menu-bar-count-off = Ενεργοποιήστε την Εμφάνιση του Nimbra στη γραμμή μενού, στα Γενικά, για να το χρησιμοποιήσετε.
settings-badge-counts = Πλήθος στο σήμα
settings-badge-spaces = Χώροι στο σήμα

# Settings › Privacy & Security

settings-mail-here = Μηνύματα σε αυτόν τον { -device }
settings-keep-mail = Διατήρηση μηνυμάτων σε αυτόν τον { -device } για
settings-keep-mail-every = Για όλους τους λογαριασμούς. Ένας λογαριασμός μπορεί να έχει τη δική του επιλογή στη σελίδα του, στους Λογαριασμούς.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } εβδομάδα
       *[other] { $n } εβδομάδες
    }
settings-keep-months =
    { $n ->
        [one] { $n } μήνα
       *[other] { $n } μήνες
    }
settings-keep-years =
    { $n ->
        [one] { $n } έτος
       *[other] { $n } έτη
    }
settings-keep-everything = Όλα
settings-clear = Διαγραφή μηνυμάτων που φυλάσσονται σε αυτόν τον { -device }
settings-clear-detail = Τα μηνύματά σας μένουν στον διακομιστή και λαμβάνονται ξανά όταν χρειαστεί.
settings-clear-detail-contacts = Τα μηνύματά σας μένουν στον διακομιστή και λαμβάνονται ξανά όταν χρειαστεί. Όσα κρατά το Nimbra από τις Επαφές Apple διαγράφονται επίσης και οι Επαφές Apple απενεργοποιούνται.
settings-clear-button = Διαγραφή
# Privacy's Clear: every account's mail.
settings-clear-all-button = Διαγραφή όλων
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Κάντε ξανά κλικ για διαγραφή
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Σε χρήση σε αυτόν τον { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } σε 1 λογαριασμό
       *[other] { $messages } σε { $accounts } λογαριασμούς
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } μήνυμα
       *[other] { $count } μηνύματα
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Αυτός ο λογαριασμός · { $size }
settings-storage-other-accounts = Άλλοι λογαριασμοί · { $size }
settings-storage-other-apps = Άλλες εφαρμογές · { $size }
settings-storage-free = Ελεύθερα · { $free } από { $total }
settings-usage-counts = Ανώνυμες μετρήσεις χρήσης
settings-usage-counts-detail = Κάθε εκκίνηση στέλνει μία μέτρηση με τις εκδόσεις της εφαρμογής και του { -os }: χωρίς αναγνωριστικό, χωρίς διεύθυνση, τίποτα για τα μηνύματά σας. Μας λέει πόσοι χρησιμοποιούν το Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Κρυπτογραφημένα στον δίσκο
settings-fact-encrypted-detail =
    { $os ->
        [macos] Τα μηνύματα σε αυτόν τον { -device } κλειδώνονται με ένα κλειδί που φυλάσσεται μόνο στην Κλειδοθήκη σας.
        [windows] Τα μηνύματα σε αυτόν τον { -device } κλειδώνονται με ένα κλειδί που φυλάσσεται μόνο στη Διαχείριση διαπιστευτηρίων των Windows.
       *[linux] Τα μηνύματα σε αυτόν τον { -device } κλειδώνονται με ένα κλειδί που φυλάσσεται μόνο στην κλειδοθήκη σύνδεσής σας.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Συνδέσεις στην Κλειδοθήκη
        [windows] Συνδέσεις στη Διαχείριση διαπιστευτηρίων
       *[linux] Συνδέσεις στην κλειδοθήκη
    }
settings-fact-sign-ins-detail = Τα συνθηματικά και οι συνδέσεις δεν γράφονται ποτέ σε αρχείο.
settings-fact-scopes = Μόνο όσα χρειάζεται
settings-fact-scopes-detail = Το Nimbra ζητά να διαβάζει, να οργανώνει και να στέλνει. Για οριστική διαγραφή ρωτά μία φορά.
settings-fact-safe = Ασφαλής εμφάνιση μηνυμάτων
settings-fact-safe-detail = Τα σενάρια δεν εκτελούνται ποτέ και οι σύνδεσμοι ανοίγουν στο πρόγραμμα περιήγησης. Οι απομακρυσμένες εικόνες, που μπορούν να δείξουν στους αποστολείς ότι ανοίξατε το μήνυμά τους, είναι δική σας επιλογή στις Ρυθμίσεις › Ανάγνωση.
settings-shortcuts-how = Κάντε κλικ σε μια συντόμευση για να την αλλάξετε. Το Esc ακυρώνει.
settings-shortcuts-search-clear = Απαλοιφή
settings-shortcuts-no-match = Καμία συντόμευση δεν ταιριάζει
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Τίποτα δεν ονομάζεται «{ $query }». Δοκιμάστε άλλη λέξη.
settings-shortcuts-reset-all = Επαναφορά όλων των συντομεύσεων
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Πληκτρολογήστε συντόμευση
settings-shortcuts-no-key = Χωρίς πλήκτρο
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Επαναφορά
settings-shortcuts-replace = Αντικατάσταση
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } και { $two }
settings-shortcuts-more = { $one }, { $two } και { $n } ακόμη
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Τα πλήκτρα της ({ $key }) χρησιμοποιούνται τώρα από: { $names }. Να επιστραφούν;
settings-shortcuts-replace-question = Το { $key } χρησιμοποιείται από: { $names }. Αντικατάσταση;
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Χρησιμοποιήστε εδώ ένα πλήκτρο με ⌘ ή ⌃, ώστε να μη γράφει ποτέ μέσα στο μήνυμά σας.
       *[other] Χρησιμοποιήστε εδώ ένα πλήκτρο με Ctrl, ώστε να μη γράφει ποτέ μέσα στο μήνυμά σας.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = Το { $key } είναι «{ $name }» και δεν μπορεί να αλλάξει.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Έκδοση { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Έκδοση { $version } · { $status }
settings-about-restart = Επανεκκίνηση για ενημέρωση
settings-about-update-now = Ενημέρωση τώρα
settings-about-updating = Ενημέρωση…
settings-about-check = Έλεγχος για ενημερώσεις
settings-about-checking = Έλεγχος…
settings-about-website = Επίσκεψη ιστότοπου
# Opens the newsletter question again.
settings-about-news = Νέα από το Nimbra
settings-about-privacy = Απόρρητο
settings-about-terms = Όροι

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Η φωτογραφία στην κάρτα ενός ατόμου στις επαφές σας. Διαβάζεται σε αυτόν τον { -device } και δεν στέλνεται ποτέ πουθενά.
settings-source-business = Λογότυπα επιχειρήσεων
settings-source-business-detail = Το λογότυπο μιας εταιρείας, μόνο σε μηνύματα που αποδεδειγμένα προέρχονται από αυτήν.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Η εικόνα που έχουν ορίσει τα άτομα στο Gravatar. Το Gravatar λαμβάνει έναν κατακερματισμό της διεύθυνσής τους, που μπορεί να αντιστοιχιστεί σε αυτήν, και τη διεύθυνση IP σας.
settings-source-website = Εικονίδια ιστότοπων
settings-source-website-detail = Το εικονίδιο του ιστότοπου της εταιρείας του αποστολέα. Ο ιστότοπος βλέπει τη διεύθυνση IP σας.
settings-source-google = Εικονίδια Google
settings-source-google-detail = Το ίδιο εικονίδιο όπως το κρατά η Google, για ιστότοπους που απορρίπτουν τις εφαρμογές. Η Google βλέπει τον τομέα του αποστολέα και τη διεύθυνση IP σας.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Εικόνα
settings-signature-image-alt = Εικόνα: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Επεξεργασία λογαριασμού
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Όνομα
settings-account-nickname-detail = Εμφανίζεται στην πλαϊνή στήλη αντί για τη διεύθυνση. Δεν αποστέλλεται ποτέ.
settings-account-color = Χρώμα
settings-account-color-detail = Χρωματίζει την επιλογή στην πλαϊνή στήλη όσο εμφανίζεται αυτός ο λογαριασμός.
settings-account-avatar-color = Χρώμα avatar
settings-account-avatar-color-detail = Πίσω από τα αρχικά σας όπου δεν υπάρχει φωτογραφία, και στα δικά σας μηνύματα.
settings-mailbox-behaviors = Συμπεριφορές γραμματοκιβωτίου
settings-mailbox-behavior = Συμπεριφορά γραμματοκιβωτίου
settings-mailbox-archive = Αρχείο
settings-mailbox-trash = Κάδος
settings-mailbox-spam = Ανεπιθύμητα
settings-mailbox-sent = Απεσταλμένα
settings-mailbox-drafts = Πρόχειρα
settings-mailbox-server = Προεπιλογή διακομιστή
settings-mailbox-default = { $name } (προεπιλογή)
settings-mailbox-all-mail = Όλα τα μηνύματα
settings-mailbox-gmail-detail = Η αρχειοθέτηση μπορεί να προσθέσει και ετικέτα. Το Gmail κρατά τα δικά του Κάδο, Ανεπιθύμητα, Απεσταλμένα και Πρόχειρα.
settings-mailbox-missing = Ο φάκελος που επιλέχθηκε δεν υπάρχει πια στον διακομιστή, οπότε χρησιμοποιείται η προεπιλογή.
settings-mailbox-emptied = Το άδειασμα διαγράφει οριστικά ό,τι υπάρχει σε αυτόν τον φάκελο.
settings-mailbox-trash-title = Να χρησιμοποιηθεί το «{ $folder }» ως Κάδος;
settings-mailbox-spam-title = Να χρησιμοποιηθεί το «{ $folder }» για Ανεπιθύμητα;
settings-mailbox-use-trash = Χρήση ως Κάδος
settings-mailbox-use-spam = Χρήση για Ανεπιθύμητα
# The group title above signing in again.
settings-account-sign-in = Σύνδεση
settings-account-change-servers = Αλλαγή διακομιστών
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Εισερχόμενα { $incoming }, εξερχόμενα { $outgoing }. Αλλάξτε τους ή τον κωδικό: το Nimbra τους ελέγχει πριν τους κρατήσει.
settings-account-token-detail = Συνδέεται με διακριτικό API από το Fastmail. Δημιουργήστε νέο αν το παλιό σταμάτησε να λειτουργεί.
settings-account-password-detail = Συνδέεται με τον κωδικό του ή ένα κλειδί API.
settings-account-sign-in-microsoft = Συνδέεται με τη Microsoft, στο πρόγραμμα περιήγησης.
settings-account-sign-in-google = Συνδέεται με τη Google, στο πρόγραμμα περιήγησης.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Κοινόχρηστα γραμματοκιβώτια
settings-account-shared-detail = Γραμματοκιβώτια στα οποία έχετε πλήρη πρόσβαση στο Microsoft 365, όπως το support@. Εμφανίζονται στα Κοινόχρηστα στην πλαϊνή στήλη.
settings-account-shared-add = Προσθήκη
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Έλεγχος…
settings-account-shared-remove = Αφαίρεση κοινόχρηστου γραμματοκιβωτίου
# The group title above the account's mail on this device.
settings-account-storage = Αποθηκευτικός χώρος
settings-account-storage-here = Σε αυτόν τον { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, από { $date }
settings-account-storage-nothing = Δεν φυλάσσεται τίποτα ακόμη
settings-account-clear = Διαγραφή μηνυμάτων αυτού του λογαριασμού
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Απελευθερώνει περίπου { $size }. Τα μηνύματά του μένουν στον διακομιστή και κατεβαίνουν ξανά όταν χρειάζεται. Ο λογαριασμός παραμένει συνδεδεμένος.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Φόρτωση…
settings-assistants-on = Να επιτρέπεται στους βοηθούς να χρησιμοποιούν το Nimbra
settings-assistants-on-detail = Το Claude, το Cursor και άλλες εφαρμογές που μιλούν MCP έχουν πρόσβαση στους λογαριασμούς που επιτρέπετε παρακάτω. Τίποτα δεν κοινοποιείται μέχρι να επιλέξετε το επίπεδο ενός λογαριασμού.
settings-assistants-accounts = Λογαριασμοί
settings-assistants-live = Χρησιμοποιούν τώρα το Nimbra
settings-assistants-off = Ανενεργό
settings-assistants-read = Ανάγνωση
settings-assistants-triage = Διαλογή
settings-assistants-drafts = Πρόχειρα
settings-assistants-send = Αποστολή
settings-assistants-off-detail = Οι βοηθοί δεν βλέπουν αυτόν τον λογαριασμό.
settings-assistants-read-detail = Οι βοηθοί μπορούν να αναζητούν και να διαβάζουν τα μηνύματα και τα συνημμένα του.
settings-assistants-triage-detail = Επίσης αρχειοθέτηση, μετακίνηση στον κάδο, αστέρι, ετικέτες και σήμανση ως αναγνωσμένων ή μη αναγνωσμένων.
settings-assistants-drafts-detail = Επίσης σύνταξη πρόχειρων. Αποθηκεύονται μόνο στα Πρόχειρα.
settings-assistants-send-detail = Επίσης αίτημα αποστολής πρόχειρου. Το Nimbra σάς δείχνει κάθε μήνυμα και μόνο το δικό σας «ναι» το στέλνει.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Αρχεία σε αυτόν τον { -device }
settings-assistants-files-label = Επισύναψη σε πρόχειρα
settings-assistants-files-none = Τίποτα
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Επιλογή φακέλου…
settings-assistants-files-any = Οποιοδήποτε αρχείο
settings-assistants-files-none-detail = Οι βοηθοί μπορούν να επισυνάπτουν μόνο αρχεία από τα μηνύματά σας και αρχεία κειμένου που γράφουν οι ίδιοι.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Αρχεία στον φάκελο { $folder } και στους φακέλους του.
settings-assistants-files-any-detail = Οποιοδήποτε αρχείο μπορείτε να ανοίξετε, εκτός από κρυφά αρχεία και όσα κρατούν για τον εαυτό τους το σύστημα και οι εφαρμογές.
settings-assistants-files-any-warning = Ένας βοηθός μπορεί να επισυνάψει οποιοδήποτε αρχείο σας σε ένα πρόχειρο, ακόμη κι όταν του το ζητά ένα μήνυμα. Ελέγξτε κάθε αρχείο πριν από την αποστολή.
# The button of the system's folder picker.
settings-assistants-files-choose = Να επιτρέπεται
settings-assistants-connect-title = Σύνδεση βοηθού
settings-assistants-claude-code = Εκτελέστε αυτό μία φορά σε ένα τερματικό για να προσθέσετε το Nimbra στο Claude Code.
settings-assistants-copy = Αντιγραφή
settings-assistants-copied = Αντιγράφηκε. Επικολλήστε το εκεί που το ζητά ο βοηθός.
settings-assistants-connect = Σύνδεση
settings-assistants-disconnect = Αποσύνδεση
settings-assistants-connected = Το { $name } είναι συνδεδεμένο στο Nimbra.
settings-assistants-not-connected = Προσθέτει το Nimbra στις ρυθμίσεις του { $name }.
settings-assistants-not-installed = Το { $name } δεν έχει ρυθμιστεί ακόμη σε αυτόν τον υπολογιστή.
settings-assistants-restart-app = Συνδέθηκε. Επανεκκινήστε την εφαρμογή για να δείτε το Nimbra σε αυτήν.
settings-assistants-removed = Αποσυνδέθηκε.
settings-assistants-status-connected = Συνδεδεμένο
settings-assistants-status-ready = Μη συνδεδεμένο
settings-assistants-status-missing = Μη εγκατεστημένο
settings-assistants-other = Άλλη εφαρμογή
settings-assistants-other-detail = Για οποιαδήποτε εφαρμογή εκτελεί τοπικό διακομιστή MCP, δώστε της αυτή την εντολή.
settings-assistants-clients = Βοηθοί στους οποίους απαντήσατε
settings-assistants-allowed = Επιτρέπεται
settings-assistants-refused = Δεν επιτρέπεται
settings-assistants-forget = Αφαίρεση
settings-assistants-activity = Πρόσφατη δραστηριότητα
settings-assistants-activity-all = Όλη η δραστηριότητα
settings-assistants-clear = Διαγραφή δραστηριότητας
settings-assistants-clear-detail = Αφαιρεί το ιστορικό με ό,τι έκαναν οι βοηθοί. Δεν αναιρεί τίποτα από όσα έκαναν.
settings-assistants-clear-button = Διαγραφή
settings-assistants-clear-armed = Κάντε ξανά κλικ για διαγραφή
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = Το { $name } είδε τους λογαριασμούς σας
settings-assistants-did-mailboxes = Το { $name } εμφάνισε τα γραμματοκιβώτια
settings-assistants-did-list = Το { $name } εμφάνισε συζητήσεις
settings-assistants-did-search = Το { $name } έκανε αναζήτηση στα μηνύματά σας
settings-assistants-did-read = Το { $name } διάβασε μια συζήτηση
settings-assistants-did-open = Το { $name } είδε τι έχετε ανοιχτό
settings-assistants-did-attachments = Το { $name } είδε συνημμένα
settings-assistants-did-change = Το { $name } οργάνωσε συζητήσεις
settings-assistants-did-draft = Το { $name } έγραψε ένα πρόχειρο
settings-assistants-did-edit-draft = Το { $name } επεξεργάστηκε ένα πρόχειρο
settings-assistants-did-delete-draft = Το { $name } διέγραψε ένα πρόχειρο
settings-assistants-did-send = Το { $name } ζήτησε να σταλεί ένα πρόχειρο
settings-assistants-no-activity = Τίποτα ακόμη.
settings-assistants-was-refused = Απορρίφθηκε
settings-assistants-failed = Απέτυχε
settings-assistants-facts = Απόρρητο και ασφάλεια
settings-assistants-fact-provider-title = Τα μηνύματά σας πηγαίνουν στον πάροχο του βοηθού
settings-assistants-fact-provider = Τα μηνύματα που διαβάζει ένας βοηθός διέπονται από τους όρους αυτού του παρόχου. Το Nimbra δεν εκπαιδεύεται ποτέ με τα μηνύματά σας.
settings-assistants-fact-send-title = Εγκρίνετε κάθε μήνυμα
settings-assistants-fact-send = Τίποτα δεν στέλνεται χωρίς το «ναι» σας στο Nimbra, και μπορείτε ακόμη να το αναιρέσετε για λίγα δευτερόλεπτα μετά.
settings-assistants-fact-never-title = Ορισμένα πράγματα μένουν εκτός ορίων
settings-assistants-fact-never = Οι βοηθοί δεν μπορούν ποτέ να διαγράψουν οριστικά μηνύματα, να αλλάξουν φίλτρα ή ρυθμίσεις, ούτε να δουν τις συνδέσεις σας.
settings-assistants-fact-injection-title = Τα μηνύματα μπορεί να περιέχουν οδηγίες
settings-assistants-fact-injection = Ένα μήνυμα μπορεί να προσπαθήσει να δώσει οδηγίες σε έναν βοηθό. Δώστε σε κάθε λογαριασμό μόνο το επίπεδο που χρειάζεται.
settings-sidebar = Πλαϊνή στήλη
settings-sidebar-inbox-stays = Με έναν λογαριασμό, αυτός είναι ο δρόμος προς τα εισερχόμενά σας, γι’ αυτό μένει.
settings-sidebar-hidden-row = Εμφάνιση γραμμής για κρυμμένα γραμματοκιβώτια
settings-sidebar-hidden-row-detail = Κλείνει μια ενότητα με «Κρυμμένα: 4», για να τα εμφανίσετε προσωρινά. Όταν είναι ανενεργό, τα ενεργοποιείτε ξανά εδώ.
settings-smime = S/MIME
settings-smime-certificate = Πιστοποιητικό
settings-smime-certificate-detail = Υπογράφετε την αλληλογραφία σας και διαβάζετε μηνύματα κρυπτογραφημένα για εσάς. Εισαγάγετε το πιστοποιητικό σας ως αρχείο .p12 ή .pfx.
settings-smime-import = Εισαγωγή…
settings-smime-import-prompt = Εισαγωγή
settings-smime-import-button = Εισαγωγή
settings-smime-cancel = Ακύρωση
settings-smime-password = Συνθηματικό για { $file }
settings-smime-password-detail = Το συνθηματικό με το οποίο εξήχθη το αρχείο. Το Nimbra φυλάσσει το πιστοποιητικό { $os ->
        [macos] στην Κλειδοθήκη
        [windows] στη Διαχείριση διαπιστευτηρίων των Windows
       *[linux] στην κλειδοθήκη σύνδεσης
    }, ποτέ το αρχείο ή το συνθηματικό του.
settings-smime-password-placeholder = Συνθηματικό
settings-smime-issued = Εκδόθηκε από { $issuer }, ισχύει έως { $date }
settings-smime-remove = Αφαίρεση
settings-smime-remove-ask = Αφαίρεση του πιστοποιητικού για { $address };
settings-smime-remove-detail = Τα μηνύματα που κρυπτογραφήθηκαν για αυτό δεν θα ανοίγουν σε αυτόν τον { -device } μέχρι να το εισαγάγετε ξανά.
settings-smime-sign = Υπογραφή νέων μηνυμάτων
settings-smime-sign-detail = Οι παραλήπτες βλέπουν ότι το μήνυμα είναι από εσάς και ότι δεν έχει αλλάξει.
settings-smime-encrypt = Κρυπτογράφηση νέων μηνυμάτων
settings-smime-encrypt-detail = Μόνο παραλήπτες με πιστοποιητικό μπορούν να τα διαβάσουν. Το Nimbra έχει το πιστοποιητικό ενός παραλήπτη μόλις σας στείλει υπογεγραμμένο μήνυμα.
settings-smime-unreadable = Δεν ήταν δυνατή η ανάγνωση του αρχείου.
settings-smime-wrong-password = Αυτό το συνθηματικό δεν ανοίγει το αρχείο.
settings-smime-no-key = Το αρχείο έχει πιστοποιητικό αλλά όχι ιδιωτικό κλειδί. Εξαγάγετέ το ξανά μαζί με το κλειδί του.
settings-smime-not-for-mail = Αυτό το πιστοποιητικό δεν προορίζεται για υπογραφή ή κρυπτογράφηση αλληλογραφίας.
settings-smime-not-for-address = Αυτό το πιστοποιητικό είναι για άλλη διεύθυνση από αυτή του λογαριασμού.
settings-smime-expired = Αυτό το πιστοποιητικό έχει λήξει.
settings-smime-keychain = Δεν ήταν δυνατή η αποθήκευση του πιστοποιητικού { $os ->
        [macos] στην Κλειδοθήκη
        [windows] στη Διαχείριση διαπιστευτηρίων των Windows
       *[linux] στην κλειδοθήκη σύνδεσης
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Κλειδί
settings-openpgp-key-detail = Υπογράφετε την αλληλογραφία σας και διαβάζετε μηνύματα κρυπτογραφημένα για εσάς. Δημιουργήστε ένα κλειδί ή εισαγάγετε το δικό σας ως αρχείο .asc, .gpg ή .key.
settings-openpgp-create = Δημιουργία κλειδιού
settings-openpgp-creating = Δημιουργία…
settings-openpgp-import = Εισαγωγή…
settings-openpgp-import-prompt = Εισαγωγή
settings-openpgp-import-button = Εισαγωγή
settings-openpgp-cancel = Ακύρωση
settings-openpgp-passphrase = Φράση πρόσβασης για { $file }
settings-openpgp-passphrase-detail = Αυτό το κλειδί προστατεύεται με φράση πρόσβασης. Το Nimbra τη ζητά μία φορά και φυλάσσει το κλειδί { $os ->
        [macos] στην Κλειδοθήκη
        [windows] στη Διαχείριση διαπιστευτηρίων των Windows
       *[linux] στην κλειδοθήκη σύνδεσης
    }, ποτέ το αρχείο ή τη φράση πρόσβασής του.
settings-openpgp-passphrase-placeholder = Φράση πρόσβασης
settings-openpgp-fingerprint = Αποτύπωμα { $fingerprint }
settings-openpgp-details = { $algorithm }, δημιουργήθηκε { $created }
settings-openpgp-details-expires = { $algorithm }, δημιουργήθηκε { $created }, λήγει { $expires }
settings-openpgp-public = Δημόσιο κλειδί
settings-openpgp-public-detail = Μοιραστείτε το, ώστε άλλοι να μπορούν να σας στέλνουν κρυπτογραφημένα μηνύματα και να ελέγχουν την υπογραφή σας.
settings-openpgp-export = Εξαγωγή…
settings-openpgp-backup = Αντίγραφο ασφαλείας του μυστικού κλειδιού
settings-openpgp-backup-detail = Όποιος έχει αυτό το αρχείο μπορεί να διαβάζει μηνύματα κρυπτογραφημένα για εσάς και να υπογράφει ως εσείς. Φυλάξτε το σε ασφαλές μέρος.
settings-openpgp-backup-button = Αντίγραφο ασφαλείας…
settings-openpgp-backup-passphrase = Φράση πρόσβασης για το αντίγραφο ασφαλείας
settings-openpgp-backup-passphrase-detail = Προστατεύει το αρχείο. Θα τη χρειαστείτε για να εισαγάγετε ξανά το κλειδί. Αφήστε την κενή για να αποθηκεύσετε το κλειδί χωρίς φράση πρόσβασης.
settings-openpgp-backup-file = secret
settings-openpgp-save = Αποθήκευση…
settings-openpgp-saved = Αποθηκεύτηκε το { $name }.
settings-openpgp-not-saved = Δεν ήταν δυνατή η αποθήκευση του αρχείου: { $error }
settings-openpgp-remove = Αφαίρεση
settings-openpgp-remove-ask = Αφαίρεση του κλειδιού OpenPGP για { $address };
settings-openpgp-remove-detail = Τα μηνύματα που κρυπτογραφήθηκαν για αυτό δεν θα ανοίγουν σε αυτόν τον { -device } μέχρι να το εισαγάγετε ξανά. Δημιουργήστε πρώτα αντίγραφο ασφαλείας, αν αυτό είναι το μοναδικό του αντίγραφο.
settings-openpgp-scheme = Τα νέα μηνύματα χρησιμοποιούν
settings-openpgp-scheme-detail = Αυτός ο λογαριασμός έχει πιστοποιητικό S/MIME και κλειδί OpenPGP. Επιλέξτε με ποιο υπογράφονται και κρυπτογραφούνται τα νέα μηνύματα.
settings-openpgp-sign = Υπογραφή νέων μηνυμάτων με OpenPGP
settings-openpgp-sign-detail = Οι παραλήπτες βλέπουν ότι το μήνυμα είναι από εσάς και ότι δεν έχει αλλάξει.
settings-openpgp-encrypt = Κρυπτογράφηση νέων μηνυμάτων με OpenPGP
settings-openpgp-encrypt-detail = Μόνο οι παραλήπτες των οποίων το κλειδί OpenPGP έχει το Nimbra μπορούν να τα διαβάσουν.
settings-openpgp-unreadable = Αυτό το αρχείο δεν είναι κλειδί OpenPGP.
settings-openpgp-wrong-passphrase = Αυτή η φράση πρόσβασης δεν ξεκλειδώνει το κλειδί.
settings-openpgp-no-secret = Αυτό είναι δημόσιο κλειδί. Εισαγάγετε το μυστικό κλειδί για να υπογράφετε και να διαβάζετε κρυπτογραφημένα μηνύματα.
settings-openpgp-not-for-address = Αυτό το κλειδί είναι για άλλη διεύθυνση από αυτή του λογαριασμού.
settings-openpgp-unusable = Αυτό το κλειδί έχει λήξει, έχει ανακληθεί ή δεν μπορεί να χρησιμοποιηθεί.
settings-openpgp-keychain = Δεν ήταν δυνατή η αποθήκευση του κλειδιού { $os ->
        [macos] στην Κλειδοθήκη
        [windows] στη Διαχείριση διαπιστευτηρίων των Windows
       *[linux] στην κλειδοθήκη σύνδεσης
    }.
settings-openpgp-not-created = Δεν ήταν δυνατή η δημιουργία του κλειδιού: { $error }
settings-openpgp-people = Κλειδιά OpenPGP άλλων
settings-openpgp-people-detail = Τα κλειδιά με τα οποία το Nimbra κρυπτογραφεί μηνύματα προς άλλους και ελέγχει τις υπογραφές τους.
settings-openpgp-people-import-title = Εισαγωγή δημόσιου κλειδιού
settings-openpgp-people-empty = Δεν υπάρχουν ακόμα κλειδιά
settings-openpgp-people-empty-detail = Το Nimbra προσθέτει ένα όταν το εισαγάγετε, το βρείτε ενώ γράφετε ή το προσθέσετε από ένα μήνυμα.
settings-openpgp-people-added =
    { $count ->
        [one] Προστέθηκε { $count } κλειδί.
       *[other] Προστέθηκαν { $count } κλειδιά.
    }
settings-openpgp-origin-imported = Εισαγμένο
settings-openpgp-origin-autocrypt = Από τα μηνύματά τους
settings-openpgp-origin-wkd = Από τον τομέα τους
settings-openpgp-origin-keyserver = Από το keys.openpgp.org
settings-openpgp-origin-attached = Συνημμένο σε μήνυμα
settings-openpgp-origin-manual = Προστέθηκε από εσάς
settings-openpgp-trust-unverified = Μη επαληθευμένο
settings-openpgp-trust-verified = Επαληθευμένο
settings-openpgp-trust-changed = Άλλαξε
settings-openpgp-verify = Επαλήθευση…
settings-openpgp-verify-ask = Συγκρίνετε αυτό το αποτύπωμα με { $address }
settings-openpgp-verify-detail = Ζητήστε από τον κάτοχο να σας διαβάσει το δικό του, από κοντά ή σε κλήση. Επισημάνετέ το ως επαληθευμένο μόνο αν ταιριάζει κάθε ομάδα.
settings-openpgp-mark-verified = Επισήμανση ως επαληθευμένο
settings-openpgp-remove-key-ask = Αφαίρεση του κλειδιού για { $address };
settings-openpgp-remove-key-detail = Τα μηνύματα προς { $address } δεν μπορούν να κρυπτογραφηθούν μέχρι το Nimbra να έχει ξανά κλειδί για αυτή τη διεύθυνση.
settings-attachment-reminder = Υπενθύμιση συνημμένου
settings-attachment-reminder-detail = Πριν την αποστολή, ρωτά όταν το μήνυμα αναφέρει συνημμένο αλλά δεν έχει.
settings-compose-in-window = Άνοιγμα νέων μηνυμάτων και απαντήσεων σε νέο παράθυρο
