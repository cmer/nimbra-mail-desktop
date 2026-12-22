# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = En una hora
scheduling-this-evening = Esta tarde
scheduling-tomorrow-morning = Mañana por la mañana
scheduling-monday-morning = El lunes por la mañana

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Programado para { $when }. Mantén Nimbra abierto para enviarlo.
scheduling-sample-mode = Modo de muestra: no se programa nada.
scheduling-sample-mode-send = Modo de muestra: no se envía nada.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = «{ $subject }» no se programó. Está en Borradores.
scheduling-sent = Mensaje programado enviado: { $subject }
scheduling-sent-now = Enviado: { $subject }
scheduling-gone = «{ $subject }» ya no está en Borradores: mira en Enviados si salió.
scheduling-not-sent = «{ $subject }» no se envió. Sigue programado y se volverá a intentar a su hora.
scheduling-maybe-sent =
    { $n ->
        [one] Puede que un mensaje programado ya se haya enviado: revisa Enviados antes de volver a enviarlo. Está en Borradores.
       *[other] Puede que { $n } mensajes programados ya se hayan enviado: revisa Enviados antes de volver a enviarlos. Están en Borradores.
    }
scheduling-not-saved = No se pudo guardar la programación.
scheduling-not-cancelled = No se pudo cancelar la programación.
scheduling-cancelled = Programación cancelada. Está en Borradores.
scheduling-being-sent = Se está enviando ahora.
scheduling-no-longer = Ya no está programado.
scheduling-not-connected = Esta cuenta no está conectada ahora mismo.
# { $when } is a full date and time.
scheduling-rescheduled = Reprogramado para el { $when }.
scheduling-opened-draft = Este mensaje está programado para el { $when }. Tus cambios mantienen esa hora; Enviar lo envía ahora.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Se envía: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Para: { $names }
scheduling-to-nobody = Para: (sin destinatarios)
# Its recipients are not read yet.
scheduling-to-unknown = Para: …
scheduling-send-now = Enviar ahora
scheduling-sending = Enviando…
scheduling-send-it-now = Enviarlo ahora
scheduling-change-time = Cambiar hora
scheduling-change-time-tip = Cambiar cuándo se envía
scheduling-cancel = Cancelar programación
scheduling-cancel-tip = Cancelar programación: se queda en Borradores

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Posponer
snooze-menu-title-send-later = Enviar más tarde
snooze-menu-title-reschedule = Cambiar hora
# The button under the calendar.
snooze-menu-confirm = Posponer
snooze-menu-confirm-send-later = Programar
snooze-menu-confirm-reschedule = Reprogramar
snooze-menu-pick-later = Elige una hora posterior
snooze-menu-later-today = Más tarde hoy
snooze-menu-in-three-hours = En tres horas
snooze-menu-tomorrow = Mañana
snooze-menu-tomorrow-evening = Mañana por la tarde
snooze-menu-this-weekend = Este fin de semana
snooze-menu-next-week = La próxima semana
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Hoy, { $time }
snooze-menu-pick-date = Elegir fecha
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Solo si nadie responde
snooze-menu-quick-times = Horas rápidas
snooze-menu-time = Hora
snooze-menu-time-placeholder = Cualquier hora, como 16:45
snooze-menu-not-a-time = No es una hora
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Escribe una hora, como { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Escribe una hora
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Prueba { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = El { $day } de la próxima semana
snooze-guess-next-weekend = El próximo fin de semana
snooze-guess-next-month = El próximo mes
snooze-guess-next-year = El próximo año
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Mañana, { $time }
snooze-guess-tonight = Esta noche
snooze-guess-this-evening = Esta tarde
snooze-guess-this-afternoon = Hoy a primera hora de la tarde
snooze-guess-end-of-day = Al final del día
snooze-guess-end-of-week = Al final de la semana
snooze-guess-end-of-month = Al final del mes
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] En { $n } minuto
       *[other] En { $n } minutos
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] En { $n } hora
       *[other] En { $n } horas
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = En { $h } h { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] En { $n } día
       *[other] En { $n } días
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] En { $n } semana
       *[other] En { $n } semanas
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] En { $n } mes
       *[other] En { $n } meses
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] En { $n } año
       *[other] En { $n } años
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = L
snooze-menu-tuesday = M
snooze-menu-wednesday = X
snooze-menu-thursday = J
snooze-menu-friday = V
snooze-menu-saturday = S
snooze-menu-sunday = D
