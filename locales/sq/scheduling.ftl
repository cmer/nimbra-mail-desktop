# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Pas një ore
scheduling-this-evening = Sonte
scheduling-tomorrow-morning = Nesër në mëngjes
scheduling-monday-morning = Të hënën në mëngjes

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Planifikuar për { $when }. Mbajeni Nimbra të hapur që të dërgohet.
scheduling-sample-mode = Modalitet shembull: asgjë nuk planifikohet.
scheduling-sample-mode-send = Modalitet shembull: asgjë nuk dërgohet.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” nuk u planifikua. Është te Skicat.
scheduling-sent = Mesazhi i planifikuar u dërgua: { $subject }
scheduling-sent-now = U dërgua: { $subject }
scheduling-gone = “{ $subject }” nuk është më te Skicat: kontrolloni Të dërguarat për të parë nëse u nis.
scheduling-not-sent = “{ $subject }” nuk u dërgua. Mbetet i planifikuar dhe provohet sërish në kohën e vet.
scheduling-maybe-sent =
    { $n ->
        [one] Një mesazh i planifikuar mund të jetë dërguar tashmë: kontrolloni Të dërguarat para se ta dërgoni sërish. Është te Skicat.
       *[other] { $n } mesazhe të planifikuara mund të jenë dërguar tashmë: kontrolloni Të dërguarat para se t’i dërgoni sërish. Janë te Skicat.
    }
scheduling-not-saved = Planifikimi nuk u ruajt dot.
scheduling-not-cancelled = Planifikimi nuk u anulua dot.
scheduling-cancelled = Planifikimi u anulua. Mesazhi është te Skicat.
scheduling-being-sent = Po dërgohet tani.
scheduling-no-longer = Nuk është më i planifikuar.
scheduling-not-connected = Kjo llogari nuk është e lidhur tani.
# { $when } is a full date and time.
scheduling-rescheduled = Riplanifikuar për { $when }.
scheduling-opened-draft = Ky mesazh është planifikuar për { $when }. Ndryshimet tuaja e ruajnë atë kohë; Dërgo e dërgon tani.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Dërgohet { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Për: { $names }
scheduling-to-nobody = Për: (pa marrës)
# Its recipients are not read yet.
scheduling-to-unknown = Për: …
scheduling-send-now = Dërgo tani
scheduling-sending = Po dërgohet…
scheduling-send-it-now = Dërgoje tani
scheduling-change-time = Ndrysho kohën
scheduling-change-time-tip = Ndrysho kur dërgohet
scheduling-cancel = Anulo planifikimin
scheduling-cancel-tip = Anulo planifikimin: mbetet te Skicat

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Shtyj
snooze-menu-title-send-later = Dërgo më vonë
snooze-menu-title-reschedule = Ndrysho kohën
# The button under the calendar.
snooze-menu-confirm = Shtyj
snooze-menu-confirm-send-later = Planifiko
snooze-menu-confirm-reschedule = Riplanifiko
snooze-menu-pick-later = Zgjidhni një kohë më të vonë
snooze-menu-later-today = Më vonë sot
snooze-menu-in-three-hours = Pas tri orësh
snooze-menu-tomorrow = Nesër
snooze-menu-tomorrow-evening = Nesër në mbrëmje
snooze-menu-this-weekend = Këtë fundjavë
snooze-menu-next-week = Javën e ardhshme
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Sot, { $time }
snooze-menu-pick-date = Zgjidhni një datë
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Vetëm nëse nuk përgjigjet askush
snooze-menu-quick-times = Kohë të shpejta
snooze-menu-time = Ora
snooze-menu-time-placeholder = Çdo orë, p.sh. 16:45
snooze-menu-not-a-time = Nuk është orë
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Shkruani një orë, p.sh. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Shkruani një orë
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Provoni { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Javën e ardhshme, { $day }
snooze-guess-next-weekend = Fundjavën e ardhshme
snooze-guess-next-month = Muajin e ardhshëm
snooze-guess-next-year = Vitin e ardhshëm
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Nesër, { $time }
snooze-guess-tonight = Sonte vonë
snooze-guess-this-evening = Sot në mbrëmje
snooze-guess-this-afternoon = Sot pasdite
snooze-guess-end-of-day = Në fund të ditës
snooze-guess-end-of-week = Në fund të javës
snooze-guess-end-of-month = Në fund të muajit
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Pas { $n } minute
       *[other] Pas { $n } minutash
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Pas { $n } ore
       *[other] Pas { $n } orësh
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Pas { $h } orë { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Pas { $n } dite
       *[other] Pas { $n } ditësh
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Pas { $n } jave
       *[other] Pas { $n } javësh
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Pas { $n } muaji
       *[other] Pas { $n } muajsh
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Pas { $n } viti
       *[other] Pas { $n } vitesh
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = H
snooze-menu-tuesday = M
snooze-menu-wednesday = M
snooze-menu-thursday = E
snooze-menu-friday = P
snooze-menu-saturday = Sh
snooze-menu-sunday = D
