# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Daqui a uma hora
scheduling-this-evening = Esta noite
scheduling-tomorrow-morning = Amanhã de manhã
scheduling-monday-morning = Segunda de manhã

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Agendada para { $when }. Mantenha o Nimbra aberto para a enviar.
scheduling-sample-mode = Modo de exemplo: nada é agendado.
scheduling-sample-mode-send = Modo de exemplo: nada é enviado.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = “{ $subject }” não foi agendada. Está em Rascunhos.
scheduling-sent = Mensagem agendada enviada: { $subject }
scheduling-sent-now = Enviada: { $subject }
scheduling-gone = “{ $subject }” já não está em Rascunhos: veja em Enviados se já partiu.
scheduling-not-sent = “{ $subject }” não foi enviada. Continua agendada e será tentada de novo à hora marcada.
scheduling-maybe-sent =
    { $n ->
        [one] Uma mensagem agendada pode já ter sido enviada: veja em Enviados antes de a enviar de novo. Está em Rascunhos.
       *[other] { $n } mensagens agendadas podem já ter sido enviadas: veja em Enviados antes de as enviar de novo. Estão em Rascunhos.
    }
scheduling-not-saved = Não foi possível guardar o agendamento.
scheduling-not-cancelled = Não foi possível cancelar o agendamento.
scheduling-cancelled = Agendamento cancelado. Está em Rascunhos.
scheduling-being-sent = Está a ser enviada agora.
scheduling-no-longer = Já não está agendada.
scheduling-not-connected = Esta conta não está ligada neste momento.
# { $when } is a full date and time.
scheduling-rescheduled = Reagendada para { $when }.
scheduling-opened-draft = Esta mensagem está agendada para { $when }. As alterações mantêm essa hora; Enviar envia-a já.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Envio: { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = Para: { $names }
scheduling-to-nobody = Para: (sem destinatários)
# Its recipients are not read yet.
scheduling-to-unknown = Para: …
scheduling-send-now = Enviar agora
scheduling-sending = A enviar…
scheduling-send-it-now = Enviar já
scheduling-change-time = Alterar hora
scheduling-change-time-tip = Alterar quando é enviada
scheduling-cancel = Cancelar agendamento
scheduling-cancel-tip = Cancelar agendamento: fica em Rascunhos

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Adiar
snooze-menu-title-send-later = Enviar mais tarde
snooze-menu-title-reschedule = Alterar hora
# The button under the calendar.
snooze-menu-confirm = Adiar
snooze-menu-confirm-send-later = Agendar
snooze-menu-confirm-reschedule = Reagendar
snooze-menu-pick-later = Escolha uma hora posterior
snooze-menu-later-today = Mais logo
snooze-menu-in-three-hours = Daqui a três horas
snooze-menu-tomorrow = Amanhã
snooze-menu-tomorrow-evening = Amanhã à noite
snooze-menu-this-weekend = Este fim de semana
snooze-menu-next-week = Próxima semana
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Hoje, { $time }
snooze-menu-pick-date = Escolher data
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Só se ninguém responder
snooze-menu-quick-times = Horas rápidas
snooze-menu-time = Hora
snooze-menu-time-placeholder = Qualquer hora, como 16:45
snooze-menu-not-a-time = Hora inválida
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Escreva uma hora, como { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Escreva uma hora
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Experimente { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Próxima semana, { $day }
snooze-guess-next-weekend = Próximo fim de semana
snooze-guess-next-month = Próximo mês
snooze-guess-next-year = Próximo ano
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Amanhã, { $time }
snooze-guess-tonight = Hoje, tarde da noite
snooze-guess-this-evening = Hoje à noite
snooze-guess-this-afternoon = Hoje à tarde
snooze-guess-end-of-day = Fim do dia
snooze-guess-end-of-week = Fim da semana
snooze-guess-end-of-month = Fim do mês
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Daqui a { $n } minuto
       *[other] Daqui a { $n } minutos
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Daqui a { $n } hora
       *[other] Daqui a { $n } horas
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Daqui a { $h } h { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Daqui a { $n } dia
       *[other] Daqui a { $n } dias
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Daqui a { $n } semana
       *[other] Daqui a { $n } semanas
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Daqui a { $n } mês
       *[other] Daqui a { $n } meses
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Daqui a { $n } ano
       *[other] Daqui a { $n } anos
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = S
snooze-menu-tuesday = T
snooze-menu-wednesday = Q
snooze-menu-thursday = Q
snooze-menu-friday = S
snooze-menu-saturday = S
snooze-menu-sunday = D
