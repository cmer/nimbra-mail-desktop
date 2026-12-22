# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Om en time
scheduling-this-evening = I kveld
scheduling-tomorrow-morning = I morgen tidlig
scheduling-monday-morning = Mandag morgen

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Planlagt { $when }. La Nimbra være åpen for å sende den.
scheduling-sample-mode = Eksempelmodus: ingenting planlegges.
scheduling-sample-mode-send = Eksempelmodus: ingenting sendes.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = «{ $subject }» ble ikke planlagt. Den ligger i Utkast.
scheduling-sent = Planlagt melding sendt: { $subject }
scheduling-sent-now = Sendt: { $subject }
scheduling-gone = «{ $subject }» er ikke lenger i Utkast: sjekk Sendt for å se om den ble sendt.
scheduling-not-sent = «{ $subject }» ble ikke sendt. Den forblir planlagt og prøves igjen til sin tid.
scheduling-maybe-sent =
    { $n ->
        [one] En planlagt melding kan allerede være sendt: sjekk Sendt før du sender den igjen. Den ligger i Utkast.
       *[other] { $n } planlagte meldinger kan allerede være sendt: sjekk Sendt før du sender dem igjen. De ligger i Utkast.
    }
scheduling-not-saved = Planen kunne ikke lagres.
scheduling-not-cancelled = Planen kunne ikke avbrytes.
scheduling-cancelled = Planlagt sending avbrutt. Den ligger i Utkast.
scheduling-being-sent = Den sendes nå.
scheduling-no-longer = Den er ikke lenger planlagt.
scheduling-not-connected = Denne kontoen er ikke tilkoblet akkurat nå.
# { $when } is a full date and time.
scheduling-rescheduled = Flyttet til { $when }.
scheduling-opened-draft = Denne meldingen er planlagt { $when }. Endringene dine beholder det tidspunktet; Send sender den nå.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Sendes { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Til: { $names }
scheduling-to-nobody = Til: (ingen mottakere)
# Its recipients are not read yet.
scheduling-to-unknown = Til: …
scheduling-send-now = Send nå
scheduling-sending = Sender…
scheduling-send-it-now = Send den nå
scheduling-change-time = Endre tid
scheduling-change-time-tip = Endre når den sendes
scheduling-cancel = Avbryt planlegging
scheduling-cancel-tip = Avbryt planlegging: den blir i Utkast

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Slumre
snooze-menu-title-send-later = Send senere
snooze-menu-title-reschedule = Endre tid
# The button under the calendar.
snooze-menu-confirm = Slumre
snooze-menu-confirm-send-later = Planlegg
snooze-menu-confirm-reschedule = Flytt
snooze-menu-pick-later = Velg et senere tidspunkt
snooze-menu-later-today = Senere i dag
snooze-menu-in-three-hours = Om tre timer
snooze-menu-tomorrow = I morgen
snooze-menu-tomorrow-evening = I morgen kveld
snooze-menu-this-weekend = Denne helgen
snooze-menu-next-week = Neste uke
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = I dag, { $time }
snooze-menu-pick-date = Velg en dato
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Bare hvis ingen svarer
snooze-menu-quick-times = Hurtigvalg
snooze-menu-time = Tid
snooze-menu-time-placeholder = Et hvilket som helst klokkeslett, f.eks. 16:45
snooze-menu-not-a-time = Ikke et klokkeslett
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Skriv et klokkeslett, f.eks. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Skriv et klokkeslett
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Prøv { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Neste uke, { $day }
snooze-guess-next-weekend = Neste helg
snooze-guess-next-month = Neste måned
snooze-guess-next-year = Neste år
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = I morgen, { $time }
snooze-guess-tonight = Sent i kveld
snooze-guess-this-evening = I kveld
snooze-guess-this-afternoon = I ettermiddag
snooze-guess-end-of-day = Slutten av dagen
snooze-guess-end-of-week = Slutten av uken
snooze-guess-end-of-month = Slutten av måneden
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Om { $n } minutt
       *[other] Om { $n } minutter
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Om { $n } time
       *[other] Om { $n } timer
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Om { $h } t { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Om { $n } dag
       *[other] Om { $n } dager
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Om { $n } uke
       *[other] Om { $n } uker
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Om { $n } måned
       *[other] Om { $n } måneder
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Om { $n } år
       *[other] Om { $n } år
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = M
snooze-menu-tuesday = T
snooze-menu-wednesday = O
snooze-menu-thursday = T
snooze-menu-friday = F
snooze-menu-saturday = L
snooze-menu-sunday = S
