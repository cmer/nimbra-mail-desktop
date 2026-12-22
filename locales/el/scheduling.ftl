# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Σε μία ώρα
scheduling-this-evening = Απόψε
scheduling-tomorrow-morning = Αύριο το πρωί
scheduling-monday-morning = Δευτέρα πρωί

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Προγραμματίστηκε για { $when }. Κρατήστε το Nimbra ανοιχτό για να σταλεί.
scheduling-sample-mode = Λειτουργία δείγματος: δεν προγραμματίζεται τίποτα.
scheduling-sample-mode-send = Λειτουργία δείγματος: δεν στέλνεται τίποτα.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = Το «{ $subject }» δεν προγραμματίστηκε. Βρίσκεται στα Πρόχειρα.
scheduling-sent = Το προγραμματισμένο μήνυμα στάλθηκε: { $subject }
scheduling-sent-now = Στάλθηκε: { $subject }
scheduling-gone = Το «{ $subject }» δεν βρίσκεται πια στα Πρόχειρα: ελέγξτε τα Απεσταλμένα για να δείτε αν στάλθηκε.
scheduling-not-sent = Το «{ $subject }» δεν στάλθηκε. Παραμένει προγραμματισμένο και θα δοκιμαστεί ξανά την ώρα του.
scheduling-maybe-sent =
    { $n ->
        [one] Ένα προγραμματισμένο μήνυμα ίσως έχει ήδη σταλεί: ελέγξτε τα Απεσταλμένα πριν το στείλετε ξανά. Βρίσκεται στα Πρόχειρα.
       *[other] { $n } προγραμματισμένα μηνύματα ίσως έχουν ήδη σταλεί: ελέγξτε τα Απεσταλμένα πριν τα στείλετε ξανά. Βρίσκονται στα Πρόχειρα.
    }
scheduling-not-saved = Δεν ήταν δυνατή η αποθήκευση του προγραμματισμού.
scheduling-not-cancelled = Δεν ήταν δυνατή η ακύρωση του προγραμματισμού.
scheduling-cancelled = Ο προγραμματισμός ακυρώθηκε. Βρίσκεται στα Πρόχειρα.
scheduling-being-sent = Στέλνεται τώρα.
scheduling-no-longer = Δεν είναι πια προγραμματισμένο.
scheduling-not-connected = Αυτός ο λογαριασμός δεν είναι συνδεδεμένος αυτή τη στιγμή.
# { $when } is a full date and time.
scheduling-rescheduled = Επαναπρογραμματίστηκε για { $when }.
scheduling-opened-draft = Αυτό το μήνυμα είναι προγραμματισμένο για { $when }. Οι αλλαγές σας κρατούν αυτή την ώρα· η «Αποστολή» το στέλνει τώρα.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Αποστολή: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Προς: { $names }
scheduling-to-nobody = Προς: (χωρίς παραλήπτες)
# Its recipients are not read yet.
scheduling-to-unknown = Προς: …
scheduling-send-now = Αποστολή τώρα
scheduling-sending = Αποστολή…
scheduling-send-it-now = Αποστολή τώρα
scheduling-change-time = Αλλαγή ώρας
scheduling-change-time-tip = Αλλαγή της ώρας αποστολής
scheduling-cancel = Ακύρωση προγραμματισμού
scheduling-cancel-tip = Ακύρωση προγραμματισμού: μένει στα Πρόχειρα

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Αναβολή
snooze-menu-title-send-later = Αποστολή αργότερα
snooze-menu-title-reschedule = Αλλαγή ώρας
# The button under the calendar.
snooze-menu-confirm = Αναβολή
snooze-menu-confirm-send-later = Προγραμματισμός
snooze-menu-confirm-reschedule = Επαναπρογραμματισμός
snooze-menu-pick-later = Επιλέξτε μεταγενέστερη ώρα
snooze-menu-later-today = Αργότερα σήμερα
snooze-menu-in-three-hours = Σε τρεις ώρες
snooze-menu-tomorrow = Αύριο
snooze-menu-tomorrow-evening = Αύριο το βράδυ
snooze-menu-this-weekend = Αυτό το Σαββατοκύριακο
snooze-menu-next-week = Την επόμενη εβδομάδα
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Σήμερα, { $time }
snooze-menu-pick-date = Επιλογή ημερομηνίας
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Μόνο αν δεν απαντήσει κανείς
snooze-menu-quick-times = Γρήγορες επιλογές
snooze-menu-time = Ώρα
snooze-menu-time-placeholder = Οποιαδήποτε ώρα, π.χ. 16:45
snooze-menu-not-a-time = Μη έγκυρη ώρα
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Πληκτρολογήστε ώρα, π.χ. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Πληκτρολογήστε ώρα
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Δοκιμάστε { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = { $day } την επόμενη εβδομάδα
snooze-guess-next-weekend = Το επόμενο Σαββατοκύριακο
snooze-guess-next-month = Τον επόμενο μήνα
snooze-guess-next-year = Τον επόμενο χρόνο
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Αύριο, { $time }
snooze-guess-tonight = Απόψε
snooze-guess-this-evening = Σήμερα το βράδυ
snooze-guess-this-afternoon = Σήμερα το απόγευμα
snooze-guess-end-of-day = Στο τέλος της ημέρας
snooze-guess-end-of-week = Στο τέλος της εβδομάδας
snooze-guess-end-of-month = Στο τέλος του μήνα
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Σε { $n } λεπτό
       *[other] Σε { $n } λεπτά
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Σε { $n } ώρα
       *[other] Σε { $n } ώρες
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Σε { $h } ώ. { $m } λ.
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Σε { $n } ημέρα
       *[other] Σε { $n } ημέρες
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Σε { $n } εβδομάδα
       *[other] Σε { $n } εβδομάδες
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Σε { $n } μήνα
       *[other] Σε { $n } μήνες
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Σε { $n } χρόνο
       *[other] Σε { $n } χρόνια
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = Δ
snooze-menu-tuesday = Τ
snooze-menu-wednesday = Τ
snooze-menu-thursday = Π
snooze-menu-friday = Π
snooze-menu-saturday = Σ
snooze-menu-sunday = Κ
