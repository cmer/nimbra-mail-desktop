# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Om en timme
scheduling-this-evening = I kväll
scheduling-tomorrow-morning = I morgon bitti
scheduling-monday-morning = Måndag morgon

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Schemalagt till { $when }. Låt Nimbra vara öppet för att skicka det.
scheduling-sample-mode = Exempelläge: inget schemaläggs.
scheduling-sample-mode-send = Exempelläge: inget skickas.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = ”{ $subject }” schemalades inte. Det ligger i Utkast.
scheduling-sent = Schemalagt meddelande skickat: { $subject }
scheduling-sent-now = Skickat: { $subject }
scheduling-gone = ”{ $subject }” finns inte längre i Utkast: titta i Skickat om det har gått iväg.
scheduling-not-sent = ”{ $subject }” skickades inte. Det är fortfarande schemalagt och försöks igen vid sin tid.
scheduling-maybe-sent =
    { $n ->
        [one] Ett schemalagt meddelande kan redan ha skickats: titta i Skickat innan du skickar det igen. Det ligger i Utkast.
       *[other] { $n } schemalagda meddelanden kan redan ha skickats: titta i Skickat innan du skickar dem igen. De ligger i Utkast.
    }
scheduling-not-saved = Schemat kunde inte sparas.
scheduling-not-cancelled = Schemat kunde inte avbrytas.
scheduling-cancelled = Schemat har avbrutits. Meddelandet ligger i Utkast.
scheduling-being-sent = Det skickas just nu.
scheduling-no-longer = Det är inte längre schemalagt.
scheduling-not-connected = Kontot är inte anslutet just nu.
# { $when } is a full date and time.
scheduling-rescheduled = Omplanerat till { $when }.
scheduling-opened-draft = Meddelandet är schemalagt till { $when }. Dina ändringar behåller den tiden; Skicka skickar det nu.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Skickas { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Till: { $names }
scheduling-to-nobody = Till: (inga mottagare)
# Its recipients are not read yet.
scheduling-to-unknown = Till: …
scheduling-send-now = Skicka nu
scheduling-sending = Skickar…
scheduling-send-it-now = Skicka det nu
scheduling-change-time = Ändra tid
scheduling-change-time-tip = Ändra när det skickas
scheduling-cancel = Avbryt schema
scheduling-cancel-tip = Avbryt schema: meddelandet ligger kvar i Utkast

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Snooza
snooze-menu-title-send-later = Skicka senare
snooze-menu-title-reschedule = Ändra tid
# The button under the calendar.
snooze-menu-confirm = Snooza
snooze-menu-confirm-send-later = Schemalägg
snooze-menu-confirm-reschedule = Planera om
snooze-menu-pick-later = Välj en senare tid
snooze-menu-later-today = Senare i dag
snooze-menu-in-three-hours = Om tre timmar
snooze-menu-tomorrow = I morgon
snooze-menu-tomorrow-evening = I morgon kväll
snooze-menu-this-weekend = I helgen
snooze-menu-next-week = Nästa vecka
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = I dag { $time }
snooze-menu-pick-date = Välj ett datum
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Bara om ingen svarar
snooze-menu-quick-times = Snabbval
snooze-menu-time = Tid
snooze-menu-time-placeholder = Valfri tid, t.ex. 16:45
snooze-menu-not-a-time = Ingen giltig tid
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Skriv en tid, t.ex. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Skriv en tid
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Prova { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Nästa vecka, { $day }
snooze-guess-next-weekend = Nästa helg
snooze-guess-next-month = Nästa månad
snooze-guess-next-year = Nästa år
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = I morgon { $time }
snooze-guess-tonight = Sent i kväll
snooze-guess-this-evening = I kväll
snooze-guess-this-afternoon = I eftermiddag
snooze-guess-end-of-day = Slutet av dagen
snooze-guess-end-of-week = Slutet av veckan
snooze-guess-end-of-month = Slutet av månaden
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Om { $n } minut
       *[other] Om { $n } minuter
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Om { $n } timme
       *[other] Om { $n } timmar
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Om { $h } tim { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Om { $n } dag
       *[other] Om { $n } dagar
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Om { $n } vecka
       *[other] Om { $n } veckor
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Om { $n } månad
       *[other] Om { $n } månader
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
