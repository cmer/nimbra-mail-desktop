# Send later and Scheduled: mail sent from this computer at a time picked.

# The times Send later offers.
scheduling-in-an-hour = Dans une heure
scheduling-this-evening = Ce soir
scheduling-tomorrow-morning = Demain matin
scheduling-monday-morning = Lundi matin

# { $when } is a day and time, like "tomorrow at 9:00 AM".
scheduling-notice = Programmé pour { $when }. Gardez Nimbra ouvert pour l’envoyer.
scheduling-sample-mode = Mode exemple : rien n’est programmé.
scheduling-sample-mode-send = Mode exemple : rien n’est envoyé.
# { $subject } is the message's subject, shortened.
scheduling-not-scheduled = « { $subject } » n’a pas été programmé. Il est dans Brouillons.
scheduling-sent = Message programmé envoyé : { $subject }
scheduling-sent-now = Envoyé : { $subject }
scheduling-gone = « { $subject } » n’est plus dans Brouillons : regardez dans Envoyés s’il est parti.
scheduling-not-sent = « { $subject } » n’a pas été envoyé. Il reste programmé et sera réessayé à son heure.
scheduling-maybe-sent =
    { $n ->
        [one] Un message programmé a peut-être déjà été envoyé : vérifiez Envoyés avant de le renvoyer. Il est dans Brouillons.
       *[other] { $n } messages programmés ont peut-être déjà été envoyés : vérifiez Envoyés avant de les renvoyer. Ils sont dans Brouillons.
    }
scheduling-not-saved = Impossible d’enregistrer la programmation.
scheduling-not-cancelled = Impossible d’annuler la programmation.
scheduling-cancelled = Programmation annulée. Le message est dans Brouillons.
scheduling-being-sent = Il est en cours d’envoi.
scheduling-no-longer = Il n’est plus programmé.
scheduling-not-connected = Ce compte n’est pas connecté pour le moment.
# { $when } is a full date and time.
scheduling-rescheduled = Reprogrammé pour { $when }.
scheduling-opened-draft = Ce message est programmé pour { $when }. Vos modifications gardent cette heure ; Envoyer l’envoie maintenant.

# A scheduled message's row and toolbar. { $when } is a day and time, like "Mon 9:00 AM".
scheduling-sends = Envoi { $when }
# Who it goes to, on its row: { $names } is a list of names.
scheduling-to = À : { $names }
scheduling-to-nobody = À : (aucun destinataire)
# Its recipients are not read yet.
scheduling-to-unknown = À : …
scheduling-send-now = Envoyer maintenant
scheduling-sending = Envoi…
scheduling-send-it-now = L’envoyer maintenant
scheduling-change-time = Changer l’heure
scheduling-change-time-tip = Changer l’heure d’envoi
scheduling-cancel = Annuler la programmation
scheduling-cancel-tip = Annuler la programmation : le message reste dans Brouillons

# The Snooze menu, also used for Send later and Change time.
snooze-menu-title = Reporter
snooze-menu-title-send-later = Envoyer plus tard
snooze-menu-title-reschedule = Changer l’heure
# The button under the calendar.
snooze-menu-confirm = Reporter
snooze-menu-confirm-send-later = Programmer
snooze-menu-confirm-reschedule = Reprogrammer
snooze-menu-pick-later = Choisissez une heure plus tardive
snooze-menu-later-today = Plus tard aujourd’hui
snooze-menu-in-three-hours = Dans trois heures
snooze-menu-tomorrow = Demain
snooze-menu-tomorrow-evening = Demain soir
snooze-menu-this-weekend = Ce week-end
snooze-menu-next-week = La semaine prochaine
# { $time } is a time of day, like "4:45 PM".
snooze-menu-today = Aujourd’hui, { $time }
snooze-menu-pick-date = Choisir une date
# A switch: bring the conversation back only if nobody has answered by then.
snooze-menu-no-reply = Seulement sans réponse
snooze-menu-quick-times = Raccourcis
snooze-menu-time = Heure
snooze-menu-time-placeholder = Une heure, comme 16:45
snooze-menu-not-a-time = Heure non valide
# The field at the top of the Snooze, Send later and Change time menus, to type a time in.
# { $examples } is filled in by the app with forms that can be typed (like 7d, 16:30):
# keep it as is.
snooze-menu-type-placeholder = Saisissez une heure, comme { $examples }
# What a screen reader calls that field.
snooze-menu-type-label = Saisir une heure
# Under the field while it is empty, or what is typed is not a time. { $examples } is
# filled in by the app (like 7d, 2w, 1h, 30min, 16:30, 2027-01-15): keep it as is.
snooze-menu-type-hint = Essayez { $examples }
# What the typed time was understood as, shown above the quick times.
# { $day } is a weekday's full name, like "Monday".
snooze-guess-next-day = Le { $day } de la semaine prochaine
snooze-guess-next-weekend = Le week-end prochain
snooze-guess-next-month = Le mois prochain
snooze-guess-next-year = L’année prochaine
# { $time } is a time of day, like "4:45 PM".
snooze-guess-tomorrow-at = Demain, { $time }
snooze-guess-tonight = Tard ce soir
snooze-guess-this-evening = Ce soir
snooze-guess-this-afternoon = Cet après-midi
snooze-guess-end-of-day = En fin de journée
snooze-guess-end-of-week = En fin de semaine
snooze-guess-end-of-month = En fin de mois
# { $n } is a number of minutes.
snooze-guess-in-minutes =
    { $n ->
        [one] Dans { $n } minute
       *[other] Dans { $n } minutes
    }
# { $n } is a number of hours.
snooze-guess-in-hours =
    { $n ->
        [one] Dans { $n } heure
       *[other] Dans { $n } heures
    }
# { $h } is a number of hours and { $m } a number of minutes, short: "In 1h 30min".
snooze-guess-in-hours-minutes = Dans { $h } h { $m } min
# { $n } is a number of days.
snooze-guess-in-days =
    { $n ->
        [one] Dans { $n } jour
       *[other] Dans { $n } jours
    }
# { $n } is a number of weeks.
snooze-guess-in-weeks =
    { $n ->
        [one] Dans { $n } semaine
       *[other] Dans { $n } semaines
    }
# { $n } is a number of months.
snooze-guess-in-months =
    { $n ->
        [one] Dans { $n } mois
       *[other] Dans { $n } mois
    }
# { $n } is a number of years.
snooze-guess-in-years =
    { $n ->
        [one] Dans { $n } an
       *[other] Dans { $n } ans
    }
# The calendar's column heads, one letter each, the week starting on Monday.
snooze-menu-monday = L
snooze-menu-tuesday = M
snooze-menu-wednesday = M
snooze-menu-thursday = J
snooze-menu-friday = V
snooze-menu-saturday = S
snooze-menu-sunday = D
