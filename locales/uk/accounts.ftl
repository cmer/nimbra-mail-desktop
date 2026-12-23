# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Перейти на JMAP
accounts-convert-wait = Спершу завершіть чернетки й зміни, що очікують.
accounts-convert-later = Спершу приберіть заплановані й відкладені листи.
accounts-convert-failed = Не вдалося перейти. IMAP не змінено.
accounts-convert-busy = Попередній перехід ще завершується. Спробуйте знову за хвилину.
accounts-convert-restart = Перезапустіть Nimbra, щоб завершити попередній перехід, і спробуйте знову.
accounts-convert-save = Перехід перервано. Дані IMAP збережено.
accounts-check-jmap = Перевірити JMAP
accounts-checking-jmap = Перевірка JMAP…
accounts-jmap-missing = Цей сервер не підтримує JMAP.
accounts-jmap-unreachable = Не вдалося зв’язатися із сервером, щоб перевірити JMAP.
accounts-jmap-found = Цей сервер також підтримує JMAP.
accounts-protocol = Протокол

accounts-no-microsoft = Цей обліковий запис входить через Microsoft, а цей вхід не налаштовано на цьому { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Щоб додати обліковий запис Gmail, спершу потрібно налаштувати вхід через Google.
accounts-sign-in-other = Увійдіть в інший обліковий запис у браузері.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Обліковий запис не додано: { $error }
accounts-already-there = Цей обліковий запис уже є в Nimbra.
accounts-picture-not-yet = Nimbra поки не може зберегти зображення для цього облікового запису. Спробуйте ще раз за мить.
# The button of the file picker for an account’s picture.
accounts-choose = Вибрати
accounts-continues-in-browser = Nimbra продовжить у головному вікні та у вашому браузері.
accounts-allow-profile = Дозвольте доступ до профілю в браузері, а потім поверніться.
accounts-photo-not-added = Фото не додано: { $error }
accounts-allow-deletion = Дозвольте остаточне видалення в браузері, а потім поверніться.
accounts-nothing-deleted = Нічого не видалено: { $error }
accounts-cleared = Пошту, збережену на цьому { -device }, очищено. За потреби її буде завантажено знову.
accounts-still-sending = Лист із цього облікового запису ще надсилається. Спробуйте вийти ще раз за мить.
# { $email } is the account’s address.
accounts-removed = { $email } вилучено. Його пошту вилучено з цього { -device }.
# { $email } is the account’s address.
accounts-turned-off = Обліковий запис { $email } вимкнено. Увімкнути його знову можна в розділі «Параметри › Облікові записи».
accounts-still-sending-off = Лист із цього облікового запису ще надсилається. Спробуйте вимкнути його ще раз за мить.
accounts-signed-out-other = Ви вийшли з того облікового запису. Його пошту вилучено з цього { -device }.
accounts-signed-out = Ви вийшли. Пошту, збережену на цьому { -device }, вилучено.
accounts-picture-not-opened = Nimbra не вдалося відкрити цей файл. Виберіть інше зображення.
accounts-picture-not-read = Nimbra не вдалося прочитати цей файл. Виберіть інше зображення.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Приватно за замовчуванням.
accounts-add-inbox = Додати скриньку
accounts-add-another-inbox = Додати ще одну скриньку
accounts-another-address = Інша адреса
accounts-close = Закрити
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Облікові записи
accounts-add-account = Додати обліковий запис
accounts-card-google = Gmail і Google Workspace. Вхід на сторінці Google.
accounts-card-google-app-password = Gmail, з паролем застосунку з вашого облікового запису Google.
accounts-card-microsoft = Outlook.com, Hotmail і Microsoft 365. Вхід на сторінці Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho або ваш власний домен. Nimbra сама знайде сервери.
accounts-fastmail-title = Fastmail входить за токеном API
accounts-fastmail-body = Створіть його в параметрах Fastmail з доступом до Mail і до Email submission, щоб Nimbra могла надсилати. Ваш пароль залишається у Fastmail.
accounts-jmap-title = Цей сервер підтримує JMAP
accounts-jmap-body = Увійдіть із паролем. Якщо ваш провайдер створює паролі застосунків або ключі API, вони теж підійдуть.
accounts-jmap-foreign = Сервер JMAP, указаний для { $asked }: { $name }. Він належить іншій організації. Можливо, хтось видає себе за вашого провайдера, щоб отримати ваш пароль. Продовжуйте з цим сервером, лише якщо його вам дав провайдер.
accounts-make-api-token = Створити токен API
accounts-google-review-title = Google ще перевіряє Nimbra
accounts-google-review-body = Доти додайте Gmail із паролем застосунку. Це займе хвилину й потребує ввімкненої двоетапної перевірки.
accounts-make-app-password = Створити пароль застосунку
accounts-make-app-specific-password = Створити пароль для програми
accounts-step-by-step = Покроково
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Хочете через IMAP?
accounts-use-password-instead = Використати пароль
accounts-use-imap-instead = Використати IMAP
accounts-takes-tokens = Цей сервер також приймає токени API.
accounts-use-token-instead = Використати токен API
accounts-has-jmap = Цей сервер також підтримує JMAP.
accounts-use-jmap-instead = Використати JMAP
accounts-manual-prompt = Знаєте налаштування сервера?
accounts-manual-setup = Налаштувати вручну

## The form’s fields and buttons.

accounts-email = Ел. пошта
accounts-password = Пароль
accounts-app-password = Пароль застосунку
accounts-api-token = Токен API
accounts-user-name = Ім’я користувача
accounts-jmap-server = Сервер JMAP
accounts-incoming = Вхідна (IMAP)
accounts-outgoing = Вихідна (SMTP)
accounts-port = Порт
accounts-security = Захист
accounts-smtp-own-login = Використовувати інший вхід для сервера вихідної пошти (SMTP)
accounts-password-hint = Пароль або пароль застосунку
accounts-username-hint = Зазвичай ваша адреса
# The Gmail form’s app password field.
accounts-app-password-hint = 16 літер від Google
accounts-token-hint = Вставте токен сюди
accounts-secret-hint = Пароль, пароль застосунку або ключ API
accounts-back = Назад
accounts-help = Довідка
accounts-checking = Перевірка…
accounts-add = Додати

## What the form says under its fields.

accounts-finish-microsoft = Завершіть вхід через Microsoft у браузері…
accounts-checking-token = Пошук сервера й перевірка токена…
accounts-checking-jmap-password = Пошук сервера й перевірка пароля…
accounts-checking-password = Пошук серверів і перевірка пароля…
accounts-kept-token = Зберігається { $os ->
        [macos] у зв’язці ключів вашого Mac
        [windows] у Диспетчері облікових даних Windows
       *[linux] у вашій в’язці ключів входу
    }. Його можна будь-коли відкликати у Fastmail.
accounts-kept-jmap = Зберігається { $os ->
        [macos] у вашій зв’язці ключів
        [windows] у Диспетчері облікових даних Windows
       *[linux] у вашій в’язці ключів входу
    }. Для двоетапного входу потрібен пароль застосунку або ключ API.
accounts-kept-password = Зберігається { $os ->
        [macos] у зв’язці ключів вашого Mac
        [windows] у Диспетчері облікових даних Windows
       *[linux] у вашій в’язці ключів входу
    }. Для двоетапного входу потрібен пароль застосунку.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra не вдалося знайти сервери цього облікового запису. Перевірте їх вище.
accounts-whole-address = Введіть повну адресу електронної пошти.
accounts-paste-token = Вставте токен API.
accounts-type-password = Введіть пароль облікового запису.
accounts-smtp-login-missing = Введіть ім’я користувача й пароль сервера вихідної пошти.
accounts-smtp-login-refused = Сервер вихідної пошти (SMTP) не прийняв свої ім’я користувача й пароль.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Облікові записи { $provider } потребують власного входу { $provider }, якого в Nimbra ще немає.
accounts-microsoft-off = Вхід через Microsoft вимкнено в цій попередній версії.
accounts-microsoft-unreachable = Не вдалося зв’язатися з поштовим сервером Microsoft. Перевірте з’єднання й спробуйте ще раз.
accounts-no-jmap = Nimbra не вдалося знайти сервер JMAP для цієї адреси. Перевірте адресу або додайте її в розділі «Інша адреса» з паролем.
accounts-jmap-not-found = Nimbra не вдалося знайти сервер JMAP для цієї адреси. Введіть його адресу вище або перейдіть на IMAP.
accounts-jmap-server-missing = Введіть адресу сервера JMAP.
accounts-jmap-server-https = Сервер JMAP має використовувати HTTPS.
accounts-jmap-server-invalid = Це не адреса сервера JMAP.
accounts-google-app-password-only = Введіть пароль застосунку з вашого облікового запису Google. Nimbra поки не може використовувати вхід через Google для нових облікових записів.
accounts-server-unreachable = Не вдалося зв’язатися із сервером. Перевірте з’єднання й спробуйте ще раз.
accounts-icloud-custom-domain = Для адреси на вашому власному домені iCloud використовує вашу адресу iCloud, а не цю. Введіть її нижче як ім’я користувача (вона закінчується на @icloud.com, @me.com або @mac.com) і використайте пароль для програми з account.apple.com.
accounts-use-app-password-google = Використайте пароль застосунку з вашого облікового запису Google, а не пароль Google.
accounts-use-app-password-yahoo = Тут Yahoo приймає лише пароль застосунку, а не ваш пароль Yahoo. Створіть його в налаштуваннях безпеки облікового запису Yahoo й вставте сюди.
accounts-use-app-password-aol = Тут AOL приймає лише пароль застосунку, а не ваш пароль AOL. Створіть його в налаштуваннях безпеки облікового запису AOL й вставте сюди.
accounts-use-app-password-apple = Тут iCloud приймає лише пароль для програми, а не пароль вашого облікового запису Apple. Створіть його на account.apple.com у розділі «Вхід і безпека» й вставте сюди.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Відповідь сервера: «{ $said }».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Сервер вхідної пошти (IMAP) не прийняв цей пароль.{ $reason } Перевірте, чи ввімкнено IMAP для облікового запису, а за двоетапного входу використайте пароль застосунку.
       *[outgoing] Сервер вихідної пошти (SMTP) не прийняв цей пароль.{ $reason } Перевірте, чи ввімкнено IMAP для облікового запису, а за двоетапного входу використайте пароль застосунку.
    }
accounts-server-not-reached = { $which ->
        [incoming] Не вдалося зв’язатися із сервером вхідної пошти (IMAP). Перевірте його назву й порт.
       *[outgoing] Не вдалося зв’язатися із сервером вихідної пошти (SMTP). Перевірте його назву й порт.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Сервер вхідної пошти (IMAP): { $error }
       *[outgoing] Сервер вихідної пошти (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Порт вхідної пошти має бути числом, наприклад 993 або 465.
       *[outgoing] Порт вихідної пошти має бути числом, наприклад 993 або 465.
    }
accounts-already-with-google = Ця адреса вже є в Nimbra, з Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Сертифікат сервера вхідної пошти (IMAP) видано на інше ім’я: { $name }. Nimbra може використати це ім’я й перевірить сертифікат як завжди.
       *[outgoing] Сертифікат сервера вихідної пошти (SMTP) видано на інше ім’я: { $name }. Nimbra може використати це ім’я й перевірить сертифікат як завжди.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Сервер вхідної пошти (IMAP) для { $asked } показав сертифікат для { $name }, який належить іншій організації. Можливо, хтось видає себе за вашого провайдера, щоб отримати ваш пароль. Продовжуйте з цим ім’ям, лише якщо його вам дав провайдер.
       *[outgoing] Сервер вихідної пошти (SMTP) для { $asked } показав сертифікат для { $name }, який належить іншій організації. Можливо, хтось видає себе за вашого провайдера, щоб отримати ваш пароль. Продовжуйте з цим ім’ям, лише якщо його вам дав провайдер.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Сервер вхідної пошти (IMAP) на цьому комп’ютері ({ $host }) має власний сертифікат, як Proton Mail Bridge. Довіряйте йому, лише якщо ви налаштували таку програму. SHA-256: { $fingerprint }
       *[outgoing] Сервер вихідної пошти (SMTP) на цьому комп’ютері ({ $host }) має власний сертифікат, як Proton Mail Bridge. Довіряйте йому, лише якщо ви налаштували таку програму. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Використати { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Довіряти цьому сертифікату
accounts-incoming-port-a11y = Порт, Вхідна (IMAP)
accounts-outgoing-port-a11y = Порт, Вихідна (SMTP)
accounts-incoming-security-a11y = Захист, Вхідна (IMAP)
accounts-outgoing-security-a11y = Захист, Вихідна (SMTP)
accounts-outgoing-user-name-a11y = Ім’я користувача, Вихідна (SMTP)
accounts-outgoing-password-a11y = Пароль, Вихідна (SMTP)
