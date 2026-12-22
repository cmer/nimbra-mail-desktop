# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = In an hour
scheduling-this-evening = This evening
scheduling-tomorrow-morning = Tomorrow morning
scheduling-monday-morning = Monday morning

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Scheduled for { $when }. Keep Nimbra open to send it.
scheduling-sample-mode = Sample mode: nothing is scheduled.
scheduling-sample-mode-send = Sample mode: nothing is sent.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” was not scheduled. It is in Drafts.
scheduling-sent = Scheduled message sent: { $subject }
scheduling-sent-now = Sent: { $subject }
scheduling-gone = “{ $subject }” is no longer in Drafts: check Sent to see if it went out.
scheduling-not-sent = “{ $subject }” was not sent. It stays scheduled, and is tried again at its time.
# Scheduled messages of an account not shown whose server never answered: they may have
# gone, so they are not sent again by themselves.
scheduling-maybe-sent =
    { $n ->
        [one] A scheduled message may already be sent: check Sent before sending it again. It is in Drafts.
       *[other] { $n } scheduled messages may already be sent: check Sent before sending them again. They are in Drafts.
    }
scheduling-not-saved = The schedule could not be saved.
scheduling-not-cancelled = The schedule could not be cancelled.
scheduling-cancelled = Schedule cancelled. It is in Drafts.
scheduling-being-sent = It is being sent now.
scheduling-no-longer = It is no longer scheduled.
scheduling-not-connected = This account is not connected right now.
# { $when } is a full date and time.
scheduling-rescheduled = Rescheduled for { $when }.
scheduling-opened-draft = This message is scheduled for { $when }. Your edits keep that time; Send sends it now.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Sends { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = To: { $names }
scheduling-to-nobody = To: (no recipients)
# Its recipients are not read yet.
scheduling-to-unknown = To: …
scheduling-send-now = Send now
scheduling-sending = Sending…
scheduling-send-it-now = Send it now
scheduling-change-time = Change time
scheduling-change-time-tip = Change when it sends
scheduling-cancel = Cancel schedule
scheduling-cancel-tip = Cancel schedule: it stays in Drafts

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Snooze
snooze-menu-title-send-later = Send later
snooze-menu-title-reschedule = Change time
# The button under the calendar.
snooze-menu-confirm = Snooze
snooze-menu-confirm-send-later = Schedule
snooze-menu-confirm-reschedule = Reschedule
snooze-menu-pick-later = Pick a later time
snooze-menu-later-today = Later today
snooze-menu-in-three-hours = In three hours
snooze-menu-tomorrow = Tomorrow
snooze-menu-tomorrow-evening = Tomorrow evening
snooze-menu-this-weekend = This weekend
snooze-menu-next-week = Next week
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Today, { $time }
snooze-menu-pick-date = Pick a date
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Only if nobody replies
snooze-menu-quick-times = Quick times
snooze-menu-time = Time
snooze-menu-time-placeholder = Any time, like 4:45 PM
snooze-menu-not-a-time = Not a time
# Smart snooze time input in the Snooze menu's list.
snooze-menu-type-placeholder = Type a time (mon, t, 4pm, 7d)…
snooze-menu-type-label = Snooze time
snooze-menu-type-hint = Try mon, t, 4pm, 7d, 10min, 10m, nw, we
# What the smart snooze parser understood from what was typed.
snooze-guess-next-day = Next { $day }
snooze-guess-next-weekend = Next weekend
snooze-guess-next-month = Next month
snooze-guess-next-year = Next year
snooze-guess-today-at = Today at { $time }
snooze-guess-tomorrow-at = Tomorrow at { $time }
snooze-guess-tonight = Tonight
snooze-guess-this-evening = This evening
snooze-guess-this-afternoon = This afternoon
snooze-guess-end-of-day = End of day
snooze-guess-end-of-week = End of week
snooze-guess-end-of-month = End of month
snooze-guess-in-minutes =
    { $n ->
        [one] In 1 minute
       *[other] In { $n } minutes
    }
snooze-guess-in-hours =
    { $n ->
        [one] In 1 hour
       *[other] In { $n } hours
    }
snooze-guess-in-hours-minutes = In { $h }h { $m }min
snooze-guess-in-days =
    { $n ->
        [one] In 1 day
       *[other] In { $n } days
    }
snooze-guess-in-weeks =
    { $n ->
        [one] In 1 week
       *[other] In { $n } weeks
    }
snooze-guess-in-months =
    { $n ->
        [one] In 1 month
       *[other] In { $n } months
    }
snooze-guess-in-years =
    { $n ->
        [one] In 1 year
       *[other] In { $n } years
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = M
snooze-menu-tuesday = T
snooze-menu-wednesday = W
snooze-menu-thursday = T
snooze-menu-friday = F
snooze-menu-saturday = S
snooze-menu-sunday = S
