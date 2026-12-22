# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = 1시간 후
scheduling-this-evening = 오늘 저녁
scheduling-tomorrow-morning = 내일 아침
scheduling-monday-morning = 월요일 아침

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = { $when }에 보내도록 예약했습니다. 보내려면 Nimbra를 열어 두십시오.
scheduling-sample-mode = 샘플 모드: 아무것도 예약되지 않습니다.
scheduling-sample-mode-send = 샘플 모드: 아무것도 보내지 않습니다.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” 메시지를 예약하지 못했습니다. 임시 보관함에 있습니다.
scheduling-sent = 예약된 메시지를 보냈습니다: { $subject }
scheduling-sent-now = 보냄: { $subject }
scheduling-gone = “{ $subject }” 메시지가 더 이상 임시 보관함에 없습니다. 전송되었는지 보낸 편지함을 확인하십시오.
scheduling-not-sent = “{ $subject }” 메시지를 보내지 못했습니다. 예약은 유지되며 예약된 시간에 다시 시도합니다.
scheduling-maybe-sent =
    { $n ->
       *[other] 예약된 메시지 { $n }개가 이미 전송되었을 수 있습니다. 다시 보내기 전에 보낸 편지함을 확인하십시오. 임시 보관함에 있습니다.
    }
scheduling-not-saved = 예약을 저장할 수 없습니다.
scheduling-not-cancelled = 예약을 취소할 수 없습니다.
scheduling-cancelled = 예약을 취소했습니다. 임시 보관함에 있습니다.
scheduling-being-sent = 지금 보내는 중입니다.
scheduling-no-longer = 더 이상 예약되어 있지 않습니다.
scheduling-not-connected = 이 계정은 현재 연결되어 있지 않습니다.
# { $when } is a full date and time.
scheduling-rescheduled = { $when }(으)로 예약을 변경했습니다.
scheduling-opened-draft = 이 메시지는 { $when }에 보내도록 예약되어 있습니다. 편집해도 예약 시간은 유지되며, 보내기를 누르면 지금 보냅니다.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = { $when }에 보냄
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = 받는 사람: { $names }
scheduling-to-nobody = 받는 사람: (수신자 없음)
# Its recipients are not read yet.
scheduling-to-unknown = 받는 사람: …
scheduling-send-now = 지금 보내기
scheduling-sending = 보내는 중…
scheduling-send-it-now = 지금 보내기
scheduling-change-time = 시간 변경
scheduling-change-time-tip = 보낼 시간 변경
scheduling-cancel = 예약 취소
scheduling-cancel-tip = 예약 취소: 임시 보관함에 남습니다

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = 다시 알림
snooze-menu-title-send-later = 나중에 보내기
snooze-menu-title-reschedule = 시간 변경
# The button under the calendar.
snooze-menu-confirm = 다시 알림
snooze-menu-confirm-send-later = 예약
snooze-menu-confirm-reschedule = 예약 변경
snooze-menu-pick-later = 이후 시간을 선택하십시오
snooze-menu-later-today = 오늘 나중에
snooze-menu-in-three-hours = 3시간 후
snooze-menu-tomorrow = 내일
snooze-menu-tomorrow-evening = 내일 저녁
snooze-menu-this-weekend = 이번 주말
snooze-menu-next-week = 다음 주
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = 오늘 { $time }
snooze-menu-pick-date = 날짜 선택
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = 아무도 답장하지 않은 경우에만
snooze-menu-quick-times = 빠른 선택
snooze-menu-time = 시간
snooze-menu-time-placeholder = 원하는 시간(예: 16:45)
snooze-menu-not-a-time = 올바른 시간이 아님
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = 시간 입력(예: { $examples })
# What a screen reader calls that field.
snooze-menu-type-label = 시간 입력
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = 예: { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = 다음 주 { $day }
snooze-guess-next-weekend = 다음 주말
snooze-guess-next-month = 다음 달
snooze-guess-next-year = 내년
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = 내일 { $time }
snooze-guess-tonight = 오늘 밤
snooze-guess-this-evening = 오늘 저녁
snooze-guess-this-afternoon = 오늘 오후
snooze-guess-end-of-day = 오늘 업무 마감
snooze-guess-end-of-week = 이번 주 마감
snooze-guess-end-of-month = 이번 달 말
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
       *[other] { $n }분 후
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
       *[other] { $n }시간 후
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = { $h }시간 { $m }분 후
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
       *[other] { $n }일 후
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
       *[other] { $n }주 후
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
       *[other] { $n }개월 후
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
       *[other] { $n }년 후
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = 월
snooze-menu-tuesday = 화
snooze-menu-wednesday = 수
snooze-menu-thursday = 목
snooze-menu-friday = 금
snooze-menu-saturday = 토
snooze-menu-sunday = 일
