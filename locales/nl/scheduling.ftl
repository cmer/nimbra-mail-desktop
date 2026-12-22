# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Over een uur
scheduling-this-evening = Vanavond
scheduling-tomorrow-morning = Morgenochtend
scheduling-monday-morning = Maandagochtend

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Gepland voor { $when }. Houd Nimbra open om het te versturen.
scheduling-sample-mode = Voorbeeldmodus: er wordt niets gepland.
scheduling-sample-mode-send = Voorbeeldmodus: er wordt niets verstuurd.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” is niet gepland. Het staat in Concepten.
scheduling-sent = Gepland bericht verstuurd: { $subject }
scheduling-sent-now = Verstuurd: { $subject }
scheduling-gone = “{ $subject }” staat niet meer in Concepten: kijk in Verstuurd of het weg is.
scheduling-not-sent = “{ $subject }” is niet verstuurd. Het blijft gepland en wordt op het geplande tijdstip opnieuw geprobeerd.
scheduling-maybe-sent =
    { $n ->
        [one] Een gepland bericht is misschien al verstuurd: kijk in Verstuurd voordat je het opnieuw verstuurt. Het staat in Concepten.
       *[other] { $n } geplande berichten zijn misschien al verstuurd: kijk in Verstuurd voordat je ze opnieuw verstuurt. Ze staan in Concepten.
    }
scheduling-not-saved = De planning kon niet worden bewaard.
scheduling-not-cancelled = De planning kon niet worden geannuleerd.
scheduling-cancelled = Planning geannuleerd. Het staat in Concepten.
scheduling-being-sent = Het wordt nu verstuurd.
scheduling-no-longer = Het is niet meer gepland.
scheduling-not-connected = Dit account is nu niet verbonden.
# { $when } is a full date and time.
scheduling-rescheduled = Opnieuw gepland voor { $when }.
scheduling-opened-draft = Dit bericht is gepland voor { $when }. Je wijzigingen houden dat tijdstip; Verstuur verstuurt het nu.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Verzending { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Aan: { $names }
scheduling-to-nobody = Aan: (geen ontvangers)
# Its recipients are not read yet.
scheduling-to-unknown = Aan: …
scheduling-send-now = Verstuur nu
scheduling-sending = Versturen…
scheduling-send-it-now = Verstuur het nu
scheduling-change-time = Wijzig tijdstip
scheduling-change-time-tip = Wijzig wanneer het verstuurd wordt
scheduling-cancel = Annuleer planning
scheduling-cancel-tip = Annuleer planning: het blijft in Concepten

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Stel uit
snooze-menu-title-send-later = Verstuur later
snooze-menu-title-reschedule = Wijzig tijdstip
# The button under the calendar.
snooze-menu-confirm = Stel uit
snooze-menu-confirm-send-later = Plan
snooze-menu-confirm-reschedule = Plan opnieuw
snooze-menu-pick-later = Kies een later tijdstip
snooze-menu-later-today = Later vandaag
snooze-menu-in-three-hours = Over drie uur
snooze-menu-tomorrow = Morgen
snooze-menu-tomorrow-evening = Morgenavond
snooze-menu-this-weekend = Dit weekend
snooze-menu-next-week = Volgende week
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Vandaag, { $time }
snooze-menu-pick-date = Kies een datum
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Alleen als niemand antwoordt
snooze-menu-quick-times = Snelle tijden
snooze-menu-time = Tijd
snooze-menu-time-placeholder = Elke tijd, zoals 16:45
snooze-menu-not-a-time = Geen geldige tijd
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Typ een tijd, zoals { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Typ een tijd
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Probeer { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Volgende week { $day }
snooze-guess-next-weekend = Volgend weekend
snooze-guess-next-month = Volgende maand
snooze-guess-next-year = Volgend jaar
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Morgen, { $time }
snooze-guess-tonight = Laat vanavond
snooze-guess-this-evening = Vanavond
snooze-guess-this-afternoon = Vanmiddag
snooze-guess-end-of-day = Einde van de dag
snooze-guess-end-of-week = Einde van de week
snooze-guess-end-of-month = Einde van de maand
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Over { $n } minuut
       *[other] Over { $n } minuten
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Over { $n } uur
       *[other] Over { $n } uur
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Over { $h } u { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Over { $n } dag
       *[other] Over { $n } dagen
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Over { $n } week
       *[other] Over { $n } weken
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Over { $n } maand
       *[other] Over { $n } maanden
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Over { $n } jaar
       *[other] Over { $n } jaar
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = M
snooze-menu-tuesday = D
snooze-menu-wednesday = W
snooze-menu-thursday = D
snooze-menu-friday = V
snooze-menu-saturday = Z
snooze-menu-sunday = Z
