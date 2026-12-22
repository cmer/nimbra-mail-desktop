# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = 一小時後
scheduling-this-evening = 今天晚上
scheduling-tomorrow-morning = 明天早上
scheduling-monday-morning = 星期一早上

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = 已排程於 { $when } 寄出。請保持 Nimbra 開啟以寄出。
scheduling-sample-mode = 範例模式：不會排程任何郵件。
scheduling-sample-mode-send = 範例模式：不會寄出任何郵件。
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = 「{ $subject }」未排程。它在草稿中。
scheduling-sent = 已寄出排程的郵件：{ $subject }
scheduling-sent-now = 已寄出：{ $subject }
scheduling-gone = 「{ $subject }」已不在草稿中：請查看寄件備份，確認是否已寄出。
scheduling-not-sent = 「{ $subject }」未寄出。它仍保持排程，並會在排定時間再次嘗試。
scheduling-maybe-sent =
    { $n ->
       *[other] { $n } 封排程郵件可能已經寄出：再次寄出前請先檢查寄件備份。它們在草稿中。
    }
scheduling-not-saved = 無法儲存排程。
scheduling-not-cancelled = 無法取消排程。
scheduling-cancelled = 已取消排程。它在草稿中。
scheduling-being-sent = 正在寄出。
scheduling-no-longer = 已不再排程。
scheduling-not-connected = 此帳號目前未連線。
# { $when } is a full date and time.
scheduling-rescheduled = 已重新排程至 { $when }。
scheduling-opened-draft = 此郵件已排程於 { $when } 寄出。你的編輯會保留該時間；按「寄出」會立即寄出。

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = { $when } 寄出
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = 收件人：{ $names }
scheduling-to-nobody = 收件人：（無收件人）
# Its recipients are not read yet.
scheduling-to-unknown = 收件人：…
scheduling-send-now = 立即寄出
scheduling-sending = 正在寄出…
scheduling-send-it-now = 立即寄出
scheduling-change-time = 更改時間
scheduling-change-time-tip = 更改寄出時間
scheduling-cancel = 取消排程
scheduling-cancel-tip = 取消排程：郵件會保留在草稿中

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = 延後
snooze-menu-title-send-later = 稍後寄出
snooze-menu-title-reschedule = 更改時間
# The button under the calendar.
snooze-menu-confirm = 延後
snooze-menu-confirm-send-later = 排程
snooze-menu-confirm-reschedule = 重新排程
snooze-menu-pick-later = 請選擇較晚的時間
snooze-menu-later-today = 今天稍晚
snooze-menu-in-three-hours = 三小時後
snooze-menu-tomorrow = 明天
snooze-menu-tomorrow-evening = 明天晚上
snooze-menu-this-weekend = 本週末
snooze-menu-next-week = 下週
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = 今天 { $time }
snooze-menu-pick-date = 選擇日期
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = 僅在沒有人回覆時
snooze-menu-quick-times = 快速時間
snooze-menu-time = 時間
snooze-menu-time-placeholder = 任何時間，例如 16:45
snooze-menu-not-a-time = 不是有效的時間
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = 輸入時間，例如 { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = 輸入時間
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = 試試 { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = 下週{ $day }
snooze-guess-next-weekend = 下個週末
snooze-guess-next-month = 下個月
snooze-guess-next-year = 明年
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = 明天 { $time }
snooze-guess-tonight = 今晚
snooze-guess-this-evening = 今天傍晚
snooze-guess-this-afternoon = 今天下午
snooze-guess-end-of-day = 今天結束前
snooze-guess-end-of-week = 本週結束前
snooze-guess-end-of-month = 本月結束前
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
       *[other] { $n } 分鐘後
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
       *[other] { $n } 小時後
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = { $h } 小時 { $m } 分鐘後
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
       *[other] { $n } 天後
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
       *[other] { $n } 週後
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
       *[other] { $n } 個月後
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
       *[other] { $n } 年後
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = 一
snooze-menu-tuesday = 二
snooze-menu-wednesday = 三
snooze-menu-thursday = 四
snooze-menu-friday = 五
snooze-menu-saturday = 六
snooze-menu-sunday = 日
