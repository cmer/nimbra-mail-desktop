# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Za godzinę
scheduling-this-evening = Dziś wieczorem
scheduling-tomorrow-morning = Jutro rano
scheduling-monday-morning = W poniedziałek rano

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Zaplanowano na { $when }. Nie zamykaj Nimbry, aby ją wysłać.
scheduling-sample-mode = Tryb przykładowy: nic nie jest planowane.
scheduling-sample-mode-send = Tryb przykładowy: nic nie jest wysyłane.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = Nie zaplanowano wiadomości „{ $subject }”. Jest w wersjach roboczych.
scheduling-sent = Wysłano zaplanowaną wiadomość: { $subject }
scheduling-sent-now = Wysłano: { $subject }
scheduling-gone = Wiadomości „{ $subject }” nie ma już w wersjach roboczych: sprawdź Wysłane, czy wyszła.
scheduling-not-sent = Wiadomość „{ $subject }” nie została wysłana. Pozostaje zaplanowana i zostanie wysłana ponownie o swojej porze.
scheduling-maybe-sent =
    { $n ->
        [one] Zaplanowana wiadomość mogła już zostać wysłana: sprawdź Wysłane, zanim wyślesz ją ponownie. Jest w wersjach roboczych.
        [few] { $n } zaplanowane wiadomości mogły już zostać wysłane: sprawdź Wysłane, zanim wyślesz je ponownie. Są w wersjach roboczych.
        [many] { $n } zaplanowanych wiadomości mogło już zostać wysłanych: sprawdź Wysłane, zanim wyślesz je ponownie. Są w wersjach roboczych.
       *[other] { $n } zaplanowanej wiadomości mogło już zostać wysłane: sprawdź Wysłane, zanim wyślesz je ponownie. Są w wersjach roboczych.
    }
scheduling-not-saved = Nie udało się zapisać harmonogramu.
scheduling-not-cancelled = Nie udało się anulować harmonogramu.
scheduling-cancelled = Anulowano harmonogram. Wiadomość jest w wersjach roboczych.
scheduling-being-sent = Jest właśnie wysyłana.
scheduling-no-longer = Nie jest już zaplanowana.
scheduling-not-connected = To konto nie jest teraz połączone.
# { $when } is a full date and time.
scheduling-rescheduled = Nowy termin: { $when }.
scheduling-opened-draft = Ta wiadomość jest zaplanowana na { $when }. Twoje zmiany zachowają ten termin; Wyślij wysyła ją teraz.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Wysyłka: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Do: { $names }
scheduling-to-nobody = Do: (brak odbiorców)
# Its recipients are not read yet.
scheduling-to-unknown = Do: …
scheduling-send-now = Wyślij teraz
scheduling-sending = Wysyłanie…
scheduling-send-it-now = Wyślij ją teraz
scheduling-change-time = Zmień termin
scheduling-change-time-tip = Zmień, kiedy zostanie wysłana
scheduling-cancel = Anuluj harmonogram
scheduling-cancel-tip = Anuluj harmonogram: wiadomość zostanie w wersjach roboczych

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Odłóż
snooze-menu-title-send-later = Wyślij później
snooze-menu-title-reschedule = Zmień termin
# The button under the calendar.
snooze-menu-confirm = Odłóż
snooze-menu-confirm-send-later = Zaplanuj
snooze-menu-confirm-reschedule = Zmień termin
snooze-menu-pick-later = Wybierz późniejszą porę
snooze-menu-later-today = Później dzisiaj
snooze-menu-in-three-hours = Za trzy godziny
snooze-menu-tomorrow = Jutro
snooze-menu-tomorrow-evening = Jutro wieczorem
snooze-menu-this-weekend = W ten weekend
snooze-menu-next-week = W przyszłym tygodniu
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Dzisiaj, { $time }
snooze-menu-pick-date = Wybierz datę
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Tylko jeśli nikt nie odpowie
snooze-menu-quick-times = Szybki wybór
snooze-menu-time = Godzina
snooze-menu-time-placeholder = Dowolna godzina, np. 16:45
snooze-menu-not-a-time = To nie jest godzina
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Wpisz godzinę, np. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Wpisz godzinę
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Spróbuj { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = W przyszłym tygodniu, { $day }
snooze-guess-next-weekend = W przyszły weekend
snooze-guess-next-month = W przyszłym miesiącu
snooze-guess-next-year = W przyszłym roku
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Jutro, { $time }
snooze-guess-tonight = Dzisiaj w nocy
snooze-guess-this-evening = Dzisiaj wieczorem
snooze-guess-this-afternoon = Dzisiaj po południu
snooze-guess-end-of-day = Koniec dnia
snooze-guess-end-of-week = Koniec tygodnia
snooze-guess-end-of-month = Koniec miesiąca
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Za { $n } minutę
        [few] Za { $n } minuty
        [many] Za { $n } minut
       *[other] Za { $n } minuty
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Za { $n } godzinę
        [few] Za { $n } godziny
        [many] Za { $n } godzin
       *[other] Za { $n } godziny
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Za { $h } godz. { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Za { $n } dzień
        [few] Za { $n } dni
        [many] Za { $n } dni
       *[other] Za { $n } dnia
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Za { $n } tydzień
        [few] Za { $n } tygodnie
        [many] Za { $n } tygodni
       *[other] Za { $n } tygodnia
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Za { $n } miesiąc
        [few] Za { $n } miesiące
        [many] Za { $n } miesięcy
       *[other] Za { $n } miesiąca
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Za { $n } rok
        [few] Za { $n } lata
        [many] Za { $n } lat
       *[other] Za { $n } roku
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = P
snooze-menu-tuesday = W
snooze-menu-wednesday = Ś
snooze-menu-thursday = C
snooze-menu-friday = P
snooze-menu-saturday = S
snooze-menu-sunday = N
