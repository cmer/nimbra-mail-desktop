# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Tra un’ora
scheduling-this-evening = Stasera
scheduling-tomorrow-morning = Domattina
scheduling-monday-morning = Lunedì mattina

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Programmato per { $when }. Tieni Nimbra aperto per inviarlo.
scheduling-sample-mode = Modalità di esempio: non viene programmato nulla.
scheduling-sample-mode-send = Modalità di esempio: non viene inviato nulla.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = «{ $subject }» non è stato programmato. È in Bozze.
scheduling-sent = Messaggio programmato inviato: { $subject }
scheduling-sent-now = Inviato: { $subject }
scheduling-gone = «{ $subject }» non è più in Bozze: controlla Inviati per vedere se è partito.
scheduling-not-sent = «{ $subject }» non è stato inviato. Resta programmato e verrà ritentato all’orario previsto.
scheduling-maybe-sent =
    { $n ->
        [one] Un messaggio programmato potrebbe essere già partito: controlla Inviati prima di inviarlo di nuovo. È in Bozze.
       *[other] { $n } messaggi programmati potrebbero essere già partiti: controlla Inviati prima di inviarli di nuovo. Sono in Bozze.
    }
scheduling-not-saved = Impossibile salvare la programmazione.
scheduling-not-cancelled = Impossibile annullare la programmazione.
scheduling-cancelled = Programmazione annullata. Il messaggio è in Bozze.
scheduling-being-sent = È in invio proprio ora.
scheduling-no-longer = Non è più programmato.
scheduling-not-connected = Questo account non è connesso in questo momento.
# { $when } is a full date and time.
scheduling-rescheduled = Riprogrammato per { $when }.
scheduling-opened-draft = Questo messaggio è programmato per { $when }. Le tue modifiche mantengono quell’orario; Invia lo manda subito.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Invio { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = A: { $names }
scheduling-to-nobody = A: (nessun destinatario)
# Its recipients are not read yet.
scheduling-to-unknown = A: …
scheduling-send-now = Invia ora
scheduling-sending = Invio…
scheduling-send-it-now = Invialo ora
scheduling-change-time = Cambia orario
scheduling-change-time-tip = Cambia quando viene inviato
scheduling-cancel = Annulla programmazione
scheduling-cancel-tip = Annulla programmazione: resta in Bozze

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Posticipa
snooze-menu-title-send-later = Invia più tardi
snooze-menu-title-reschedule = Cambia orario
# The button under the calendar.
snooze-menu-confirm = Posticipa
snooze-menu-confirm-send-later = Programma
snooze-menu-confirm-reschedule = Riprogramma
snooze-menu-pick-later = Scegli un orario successivo
snooze-menu-later-today = Più tardi oggi
snooze-menu-in-three-hours = Tra tre ore
snooze-menu-tomorrow = Domani
snooze-menu-tomorrow-evening = Domani sera
snooze-menu-this-weekend = Questo fine settimana
snooze-menu-next-week = Settimana prossima
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Oggi, { $time }
snooze-menu-pick-date = Scegli una data
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Solo se nessuno risponde
snooze-menu-quick-times = Orari rapidi
snooze-menu-time = Ora
snooze-menu-time-placeholder = Un orario qualsiasi, come 16:45
snooze-menu-not-a-time = Non è un orario
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Scrivi un orario, come { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Scrivi un orario
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Prova { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Settimana prossima, { $day }
snooze-guess-next-weekend = Prossimo fine settimana
snooze-guess-next-month = Mese prossimo
snooze-guess-next-year = Anno prossimo
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Domani, { $time }
snooze-guess-tonight = Stasera tardi
snooze-guess-this-evening = Stasera
snooze-guess-this-afternoon = Oggi pomeriggio
snooze-guess-end-of-day = Fine della giornata
snooze-guess-end-of-week = Fine della settimana
snooze-guess-end-of-month = Fine del mese
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Tra { $n } minuto
       *[other] Tra { $n } minuti
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Tra { $n } ora
       *[other] Tra { $n } ore
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Tra { $h } h { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Tra { $n } giorno
       *[other] Tra { $n } giorni
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Tra { $n } settimana
       *[other] Tra { $n } settimane
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Tra { $n } mese
       *[other] Tra { $n } mesi
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Tra { $n } anno
       *[other] Tra { $n } anni
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = L
snooze-menu-tuesday = M
snooze-menu-wednesday = M
snooze-menu-thursday = G
snooze-menu-friday = V
snooze-menu-saturday = S
snooze-menu-sunday = D
