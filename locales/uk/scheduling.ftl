# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = За годину
scheduling-this-evening = Сьогодні ввечері
scheduling-tomorrow-morning = Завтра вранці
scheduling-monday-morning = У понеділок уранці

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Заплановано на { $when }. Не закривайте Nimbra, щоб лист надіслався.
scheduling-sample-mode = Демо-режим: нічого не заплановано.
scheduling-sample-mode-send = Демо-режим: нічого не надсилається.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = «{ $subject }» не заплановано. Лист у «Чернетках».
scheduling-sent = Запланований лист надіслано: { $subject }
scheduling-sent-now = Надіслано: { $subject }
scheduling-gone = «{ $subject }» уже немає в «Чернетках»: перевірте «Надіслані», чи лист пішов.
scheduling-not-sent = «{ $subject }» не надіслано. Він залишається запланованим, і спроба повториться в призначений час.
scheduling-maybe-sent =
    { $n ->
        [one] { $n } запланований лист, можливо, уже надіслано: перевірте «Надіслані», перш ніж надсилати знову. Лист у «Чернетках».
        [few] { $n } заплановані листи, можливо, уже надіслано: перевірте «Надіслані», перш ніж надсилати знову. Листи в «Чернетках».
        [many] { $n } запланованих листів, можливо, уже надіслано: перевірте «Надіслані», перш ніж надсилати знову. Листи в «Чернетках».
       *[other] { $n } запланованого листа, можливо, уже надіслано: перевірте «Надіслані», перш ніж надсилати знову. Листи в «Чернетках».
    }
scheduling-not-saved = Не вдалося зберегти розклад.
scheduling-not-cancelled = Не вдалося скасувати розклад.
scheduling-cancelled = Розклад скасовано. Лист у «Чернетках».
scheduling-being-sent = Лист уже надсилається.
scheduling-no-longer = Лист більше не заплановано.
scheduling-not-connected = Цей обліковий запис зараз не підключено.
# { $when } is a full date and time.
scheduling-rescheduled = Перенесено на { $when }.
scheduling-opened-draft = Цей лист заплановано на { $when }. Після ваших змін час не зміниться; «Надіслати» надішле його зараз.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Надсилання: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Кому: { $names }
scheduling-to-nobody = Кому: (немає одержувачів)
# Its recipients are not read yet.
scheduling-to-unknown = Кому: …
scheduling-send-now = Надіслати зараз
scheduling-sending = Надсилання…
scheduling-send-it-now = Надіслати зараз
scheduling-change-time = Змінити час
scheduling-change-time-tip = Змінити час надсилання
scheduling-cancel = Скасувати розклад
scheduling-cancel-tip = Скасувати розклад: лист залишиться в «Чернетках»

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Відкласти
snooze-menu-title-send-later = Надіслати пізніше
snooze-menu-title-reschedule = Змінити час
# The button under the calendar.
snooze-menu-confirm = Відкласти
snooze-menu-confirm-send-later = Запланувати
snooze-menu-confirm-reschedule = Перенести
snooze-menu-pick-later = Виберіть пізніший час
snooze-menu-later-today = Пізніше сьогодні
snooze-menu-in-three-hours = За три години
snooze-menu-tomorrow = Завтра
snooze-menu-tomorrow-evening = Завтра ввечері
snooze-menu-this-weekend = Цими вихідними
snooze-menu-next-week = Наступного тижня
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Сьогодні, { $time }
snooze-menu-pick-date = Вибрати дату
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Лише якщо ніхто не відповість
snooze-menu-quick-times = Швидкий вибір
snooze-menu-time = Час
snooze-menu-time-placeholder = Будь-який час, напр. 16:45
snooze-menu-not-a-time = Це не час
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Введіть час, напр. { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Введіть час
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Спробуйте { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Наступного тижня, { $day }
snooze-guess-next-weekend = Наступних вихідних
snooze-guess-next-month = Наступного місяця
snooze-guess-next-year = Наступного року
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Завтра, { $time }
snooze-guess-tonight = Сьогодні вночі
snooze-guess-this-evening = Сьогодні ввечері
snooze-guess-this-afternoon = Сьогодні по обіді
snooze-guess-end-of-day = Наприкінці дня
snooze-guess-end-of-week = Наприкінці тижня
snooze-guess-end-of-month = Наприкінці місяця
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] За { $n } хвилину
        [few] За { $n } хвилини
        [many] За { $n } хвилин
       *[other] За { $n } хвилини
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] За { $n } годину
        [few] За { $n } години
        [many] За { $n } годин
       *[other] За { $n } години
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = За { $h } год { $m } хв
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] За { $n } день
        [few] За { $n } дні
        [many] За { $n } днів
       *[other] За { $n } дня
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] За { $n } тиждень
        [few] За { $n } тижні
        [many] За { $n } тижнів
       *[other] За { $n } тижня
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] За { $n } місяць
        [few] За { $n } місяці
        [many] За { $n } місяців
       *[other] За { $n } місяця
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] За { $n } рік
        [few] За { $n } роки
        [many] За { $n } років
       *[other] За { $n } року
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = П
snooze-menu-tuesday = В
snooze-menu-wednesday = С
snooze-menu-thursday = Ч
snooze-menu-friday = П
snooze-menu-saturday = С
snooze-menu-sunday = Н
