# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = 一小时后
scheduling-this-evening = 今天晚上
scheduling-tomorrow-morning = 明天早上
scheduling-monday-morning = 周一早上

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = 已安排发送时间：{ $when }。请保持 Nimbra 打开以便发送。
scheduling-sample-mode = 示例模式：不会安排任何内容。
scheduling-sample-mode-send = 示例模式：不会发送任何内容。
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = 未安排“{ $subject }”。它在草稿中。
scheduling-sent = 已发送定时邮件：{ $subject }
scheduling-sent-now = 已发送：{ $subject }
scheduling-gone = “{ $subject }”已不在草稿中：请查看“已发送”确认是否已发出。
scheduling-not-sent = “{ $subject }”未发送。它仍保持定时状态，并会在设定时间再次尝试。
scheduling-maybe-sent =
    { $n ->
       *[other] { $n } 封定时邮件可能已经发送：再次发送前请查看“已发送”。它们在草稿中。
    }
scheduling-not-saved = 无法存储定时设置。
scheduling-not-cancelled = 无法取消定时设置。
scheduling-cancelled = 已取消定时。它在草稿中。
scheduling-being-sent = 正在发送。
scheduling-no-longer = 已不再定时。
scheduling-not-connected = 此账户目前未连接。
# { $when } is a full date and time.
scheduling-rescheduled = 已改为在 { $when } 发送。
scheduling-opened-draft = 此邮件已安排在 { $when } 发送。你的编辑会保留该时间；点按“发送”会立即发送。

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = { $when } 发送
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = 收件人：{ $names }
scheduling-to-nobody = 收件人：（无）
# Its recipients are not read yet.
scheduling-to-unknown = 收件人：…
scheduling-send-now = 立即发送
scheduling-sending = 正在发送…
scheduling-send-it-now = 立即发送
scheduling-change-time = 更改时间
scheduling-change-time-tip = 更改发送时间
scheduling-cancel = 取消定时
scheduling-cancel-tip = 取消定时：邮件会保留在草稿中

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = 延后
snooze-menu-title-send-later = 稍后发送
snooze-menu-title-reschedule = 更改时间
# The button under the calendar.
snooze-menu-confirm = 延后
snooze-menu-confirm-send-later = 安排
snooze-menu-confirm-reschedule = 重新安排
snooze-menu-pick-later = 请选择更晚的时间
snooze-menu-later-today = 今天晚些时候
snooze-menu-in-three-hours = 三小时后
snooze-menu-tomorrow = 明天
snooze-menu-tomorrow-evening = 明天晚上
snooze-menu-this-weekend = 本周末
snooze-menu-next-week = 下周
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = 今天 { $time }
snooze-menu-pick-date = 选择日期
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = 仅在无人回复时
snooze-menu-quick-times = 快捷时间
snooze-menu-time = 时间
snooze-menu-time-placeholder = 任意时间，例如 16:45
snooze-menu-not-a-time = 不是有效时间
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = 输入时间，例如 { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = 输入时间
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = 试试 { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = 下周{ $day }
snooze-guess-next-weekend = 下个周末
snooze-guess-next-month = 下个月
snooze-guess-next-year = 明年
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = 明天 { $time }
snooze-guess-tonight = 今晚
snooze-guess-this-evening = 今天傍晚
snooze-guess-this-afternoon = 今天下午
snooze-guess-end-of-day = 今天结束前
snooze-guess-end-of-week = 本周结束前
snooze-guess-end-of-month = 本月结束前
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
       *[other] { $n } 分钟后
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
       *[other] { $n } 小时后
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = { $h } 小时 { $m } 分钟后
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
       *[other] { $n } 天后
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
       *[other] { $n } 周后
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
       *[other] { $n } 个月后
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
       *[other] { $n } 年后
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = 一
snooze-menu-tuesday = 二
snooze-menu-wednesday = 三
snooze-menu-thursday = 四
snooze-menu-friday = 五
snooze-menu-saturday = 六
snooze-menu-sunday = 日
