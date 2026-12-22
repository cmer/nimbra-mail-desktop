# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Peste o oră
scheduling-this-evening = Diseară
scheduling-tomorrow-morning = Mâine dimineață
scheduling-monday-morning = Luni dimineață

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Programat pentru { $when }. Lăsați Nimbra deschisă pentru a-l trimite.
scheduling-sample-mode = Mod demonstrativ: nu se programează nimic.
scheduling-sample-mode-send = Mod demonstrativ: nu se trimite nimic.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = „{ $subject }” nu a fost programat. Este în Ciorne.
scheduling-sent = Mesaj programat trimis: { $subject }
scheduling-sent-now = Trimis: { $subject }
scheduling-gone = „{ $subject }” nu mai este în Ciorne: verificați în Trimise dacă a plecat.
scheduling-not-sent = „{ $subject }” nu a fost trimis. Rămâne programat și se reîncearcă la ora stabilită.
scheduling-maybe-sent =
    { $n ->
        [one] Un mesaj programat poate a fost deja trimis: verificați Trimise înainte de a-l trimite din nou. Este în Ciorne.
        [few] { $n } mesaje programate poate au fost deja trimise: verificați Trimise înainte de a le trimite din nou. Sunt în Ciorne.
       *[other] { $n } de mesaje programate poate au fost deja trimise: verificați Trimise înainte de a le trimite din nou. Sunt în Ciorne.
    }
scheduling-not-saved = Programarea nu a putut fi salvată.
scheduling-not-cancelled = Programarea nu a putut fi anulată.
scheduling-cancelled = Programare anulată. Mesajul este în Ciorne.
scheduling-being-sent = Se trimite chiar acum.
scheduling-no-longer = Nu mai este programat.
scheduling-not-connected = Acest cont nu este conectat acum.
# { $when } is a full date and time.
scheduling-rescheduled = Reprogramat pentru { $when }.
scheduling-opened-draft = Acest mesaj este programat pentru { $when }. Modificările păstrează ora; Trimite îl trimite acum.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Se trimite { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Către: { $names }
scheduling-to-nobody = Către: (niciun destinatar)
# Its recipients are not read yet.
scheduling-to-unknown = Către: …
scheduling-send-now = Trimite acum
scheduling-sending = Se trimite…
scheduling-send-it-now = Trimite-l acum
scheduling-change-time = Schimbă ora
scheduling-change-time-tip = Schimbă momentul trimiterii
scheduling-cancel = Anulează programarea
scheduling-cancel-tip = Anulează programarea: rămâne în Ciorne

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Amână
snooze-menu-title-send-later = Trimite mai târziu
snooze-menu-title-reschedule = Schimbă ora
# The button under the calendar.
snooze-menu-confirm = Amână
snooze-menu-confirm-send-later = Programează
snooze-menu-confirm-reschedule = Reprogramează
snooze-menu-pick-later = Alegeți o oră mai târzie
snooze-menu-later-today = Mai târziu azi
snooze-menu-in-three-hours = Peste trei ore
snooze-menu-tomorrow = Mâine
snooze-menu-tomorrow-evening = Mâine seară
snooze-menu-this-weekend = Weekendul acesta
snooze-menu-next-week = Săptămâna viitoare
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Azi, { $time }
snooze-menu-pick-date = Alegeți o dată
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Doar dacă nu răspunde nimeni
snooze-menu-quick-times = Ore rapide
snooze-menu-time = Ora
snooze-menu-time-placeholder = Orice oră, de ex. 16:45
snooze-menu-not-a-time = Nu este o oră validă
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Scrieți o oră, de ex. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Scrieți o oră
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Încercați { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Săptămâna viitoare, { $day }
snooze-guess-next-weekend = Weekendul viitor
snooze-guess-next-month = Luna viitoare
snooze-guess-next-year = Anul viitor
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Mâine, { $time }
snooze-guess-tonight = Diseară târziu
snooze-guess-this-evening = Diseară
snooze-guess-this-afternoon = Azi după-amiază
snooze-guess-end-of-day = Sfârșitul zilei
snooze-guess-end-of-week = Sfârșitul săptămânii
snooze-guess-end-of-month = Sfârșitul lunii
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Peste { $n } minut
        [few] Peste { $n } minute
       *[other] Peste { $n } de minute
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Peste { $n } oră
        [few] Peste { $n } ore
       *[other] Peste { $n } de ore
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Peste { $h } h { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Peste { $n } zi
        [few] Peste { $n } zile
       *[other] Peste { $n } de zile
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Peste { $n } săptămână
        [few] Peste { $n } săptămâni
       *[other] Peste { $n } de săptămâni
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Peste { $n } lună
        [few] Peste { $n } luni
       *[other] Peste { $n } de luni
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Peste { $n } an
        [few] Peste { $n } ani
       *[other] Peste { $n } de ani
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = L
snooze-menu-tuesday = M
snooze-menu-wednesday = M
snooze-menu-thursday = J
snooze-menu-friday = V
snooze-menu-saturday = S
snooze-menu-sunday = D
