# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Bir saat sonra
scheduling-this-evening = Bu akşam
scheduling-tomorrow-morning = Yarın sabah
scheduling-monday-morning = Pazartesi sabahı

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Planlandı: { $when }. Gönderilmesi için Nimbra’yı açık tutun.
scheduling-sample-mode = Örnek mod: hiçbir şey planlanmaz.
scheduling-sample-mode-send = Örnek mod: hiçbir şey gönderilmez.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” planlanmadı. Taslaklarda duruyor.
scheduling-sent = Planlanan ileti gönderildi: { $subject }
scheduling-sent-now = Gönderildi: { $subject }
scheduling-gone = “{ $subject }” artık Taslaklarda değil: gidip gitmediğini görmek için Gönderilenler’e bakın.
scheduling-not-sent = “{ $subject }” gönderilmedi. Planlı kalır ve zamanı gelince yeniden denenir.
scheduling-maybe-sent =
    { $n ->
        [one] Planlanan bir ileti gönderilmiş olabilir: yeniden göndermeden önce Gönderilenler’e bakın. Taslaklarda duruyor.
       *[other] Planlanan { $n } ileti gönderilmiş olabilir: yeniden göndermeden önce Gönderilenler’e bakın. Taslaklarda duruyorlar.
    }
scheduling-not-saved = Plan kaydedilemedi.
scheduling-not-cancelled = Plan iptal edilemedi.
scheduling-cancelled = Plan iptal edildi. İleti Taslaklarda.
scheduling-being-sent = Şu anda gönderiliyor.
scheduling-no-longer = Artık planlı değil.
scheduling-not-connected = Bu hesap şu anda bağlı değil.
# { $when } is a full date and time.
scheduling-rescheduled = Yeniden planlandı: { $when }.
scheduling-opened-draft = Bu ileti şu zamana planlandı: { $when }. Düzenlemeleriniz bu zamanı korur; Gönder şimdi gönderir.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Gönderim: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Kime: { $names }
scheduling-to-nobody = Kime: (alıcı yok)
# Its recipients are not read yet.
scheduling-to-unknown = Kime: …
scheduling-send-now = Şimdi gönder
scheduling-sending = Gönderiliyor…
scheduling-send-it-now = Hemen gönder
scheduling-change-time = Zamanı değiştir
scheduling-change-time-tip = Gönderim zamanını değiştir
scheduling-cancel = Planı iptal et
scheduling-cancel-tip = Planı iptal et: Taslaklarda kalır

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Ertele
snooze-menu-title-send-later = Daha sonra gönder
snooze-menu-title-reschedule = Zamanı değiştir
# The button under the calendar.
snooze-menu-confirm = Ertele
snooze-menu-confirm-send-later = Planla
snooze-menu-confirm-reschedule = Yeniden planla
snooze-menu-pick-later = Daha ileri bir zaman seçin
snooze-menu-later-today = Bugün daha sonra
snooze-menu-in-three-hours = Üç saat sonra
snooze-menu-tomorrow = Yarın
snooze-menu-tomorrow-evening = Yarın akşam
snooze-menu-this-weekend = Bu hafta sonu
snooze-menu-next-week = Gelecek hafta
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Bugün, { $time }
snooze-menu-pick-date = Tarih seç
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Yalnızca kimse yanıt vermezse
snooze-menu-quick-times = Hızlı seçenekler
snooze-menu-time = Saat
snooze-menu-time-placeholder = Herhangi bir saat, örneğin 16:45
snooze-menu-not-a-time = Geçerli bir saat değil
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Bir saat yazın, örneğin { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Bir saat yazın
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Şunu deneyin: { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Gelecek hafta { $day }
snooze-guess-next-weekend = Gelecek hafta sonu
snooze-guess-next-month = Gelecek ay
snooze-guess-next-year = Gelecek yıl
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Yarın, { $time }
snooze-guess-tonight = Bu gece
snooze-guess-this-evening = Bu akşam
snooze-guess-this-afternoon = Bu öğleden sonra
snooze-guess-end-of-day = Günün sonunda
snooze-guess-end-of-week = Haftanın sonunda
snooze-guess-end-of-month = Ayın sonunda
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] { $n } dakika sonra
       *[other] { $n } dakika sonra
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] { $n } saat sonra
       *[other] { $n } saat sonra
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = { $h } sa { $m } dk sonra
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] { $n } gün sonra
       *[other] { $n } gün sonra
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] { $n } hafta sonra
       *[other] { $n } hafta sonra
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] { $n } ay sonra
       *[other] { $n } ay sonra
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] { $n } yıl sonra
       *[other] { $n } yıl sonra
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = P
snooze-menu-tuesday = S
snooze-menu-wednesday = Ç
snooze-menu-thursday = P
snooze-menu-friday = C
snooze-menu-saturday = C
snooze-menu-sunday = P
