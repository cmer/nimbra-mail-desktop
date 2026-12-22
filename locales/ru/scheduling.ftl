# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Через час
scheduling-this-evening = Сегодня вечером
scheduling-tomorrow-morning = Завтра утром
scheduling-monday-morning = В понедельник утром

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Запланировано: { $when }. Не закрывайте Nimbra, чтобы письмо ушло.
scheduling-sample-mode = Деморежим: ничего не планируется.
scheduling-sample-mode-send = Деморежим: ничего не отправляется.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = Письмо «{ $subject }» не запланировано. Оно в черновиках.
scheduling-sent = Запланированное письмо отправлено: { $subject }
scheduling-sent-now = Отправлено: { $subject }
scheduling-gone = Письма «{ $subject }» больше нет в черновиках: проверьте «Отправленные», ушло ли оно.
scheduling-not-sent = Письмо «{ $subject }» не отправлено. Оно остаётся запланированным, и отправка повторится в назначенное время.
scheduling-maybe-sent =
    { $n ->
        [one] { $n } запланированное письмо, возможно, уже отправлено: проверьте «Отправленные», прежде чем отправлять его снова. Оно в черновиках.
        [few] { $n } запланированных письма, возможно, уже отправлены: проверьте «Отправленные», прежде чем отправлять их снова. Они в черновиках.
        [many] { $n } запланированных писем, возможно, уже отправлены: проверьте «Отправленные», прежде чем отправлять их снова. Они в черновиках.
       *[other] { $n } запланированного письма, возможно, уже отправлены: проверьте «Отправленные», прежде чем отправлять их снова. Они в черновиках.
    }
scheduling-not-saved = Не удалось сохранить расписание.
scheduling-not-cancelled = Не удалось отменить расписание.
scheduling-cancelled = Отправка отменена. Письмо в черновиках.
scheduling-being-sent = Письмо отправляется прямо сейчас.
scheduling-no-longer = Письмо больше не запланировано.
scheduling-not-connected = Этот аккаунт сейчас не подключён.
# { $when } is a full date and time.
scheduling-rescheduled = Перенесено: { $when }.
scheduling-opened-draft = Это письмо запланировано: { $when }. Правки сохраняют это время; «Отправить» отправит его сейчас.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Отправка: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Кому: { $names }
scheduling-to-nobody = Кому: (нет получателей)
# Its recipients are not read yet.
scheduling-to-unknown = Кому: …
scheduling-send-now = Отправить сейчас
scheduling-sending = Отправка…
scheduling-send-it-now = Отправить сейчас
scheduling-change-time = Изменить время
scheduling-change-time-tip = Изменить время отправки
scheduling-cancel = Отменить отправку
scheduling-cancel-tip = Отменить отправку: письмо останется в черновиках

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Отложить
snooze-menu-title-send-later = Отправить позже
snooze-menu-title-reschedule = Изменить время
# The button under the calendar.
snooze-menu-confirm = Отложить
snooze-menu-confirm-send-later = Запланировать
snooze-menu-confirm-reschedule = Перенести
snooze-menu-pick-later = Выберите более позднее время
snooze-menu-later-today = Сегодня позже
snooze-menu-in-three-hours = Через три часа
snooze-menu-tomorrow = Завтра
snooze-menu-tomorrow-evening = Завтра вечером
snooze-menu-this-weekend = В эти выходные
snooze-menu-next-week = На следующей неделе
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Сегодня, { $time }
snooze-menu-pick-date = Выбрать дату
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Только если никто не ответит
snooze-menu-quick-times = Быстрый выбор
snooze-menu-time = Время
snooze-menu-time-placeholder = Любое время, например 16:45
snooze-menu-not-a-time = Это не время
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Введите время, например { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Введите время
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Попробуйте { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = На следующей неделе, { $day }
snooze-guess-next-weekend = В следующие выходные
snooze-guess-next-month = В следующем месяце
snooze-guess-next-year = В следующем году
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Завтра, { $time }
snooze-guess-tonight = Сегодня ночью
snooze-guess-this-evening = Сегодня вечером
snooze-guess-this-afternoon = Сегодня днём
snooze-guess-end-of-day = В конце дня
snooze-guess-end-of-week = В конце недели
snooze-guess-end-of-month = В конце месяца
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Через { $n } минуту
        [few] Через { $n } минуты
        [many] Через { $n } минут
       *[other] Через { $n } минуты
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Через { $n } час
        [few] Через { $n } часа
        [many] Через { $n } часов
       *[other] Через { $n } часа
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Через { $h } ч { $m } мин
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Через { $n } день
        [few] Через { $n } дня
        [many] Через { $n } дней
       *[other] Через { $n } дня
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Через { $n } неделю
        [few] Через { $n } недели
        [many] Через { $n } недель
       *[other] Через { $n } недели
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Через { $n } месяц
        [few] Через { $n } месяца
        [many] Через { $n } месяцев
       *[other] Через { $n } месяца
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Через { $n } год
        [few] Через { $n } года
        [many] Через { $n } лет
       *[other] Через { $n } года
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = Пн
snooze-menu-tuesday = Вт
snooze-menu-wednesday = Ср
snooze-menu-thursday = Чт
snooze-menu-friday = Пт
snooze-menu-saturday = Сб
snooze-menu-sunday = Вс
