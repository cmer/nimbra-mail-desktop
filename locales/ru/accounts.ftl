# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Перейти на JMAP
accounts-convert-wait = Сначала завершите черновики и ожидающие изменения.
accounts-convert-later = Сначала уберите запланированные и отложенные письма.
accounts-convert-failed = Не удалось перейти. IMAP не изменён.
accounts-convert-busy = Предыдущий переход ещё завершается. Попробуйте снова через минуту.
accounts-convert-restart = Перезапустите Nimbra, чтобы завершить предыдущий переход, и попробуйте снова.
accounts-convert-save = Переход прерван. Данные IMAP сохранены.
accounts-check-jmap = Проверить JMAP
accounts-checking-jmap = Проверка JMAP…
accounts-jmap-missing = Этот сервер не поддерживает JMAP.
accounts-jmap-unreachable = Не удалось связаться с сервером, чтобы проверить JMAP.
accounts-jmap-found = Этот сервер также поддерживает JMAP.
accounts-protocol = Протокол

accounts-no-microsoft = Этот аккаунт входит через Microsoft, а вход через Microsoft не настроен на этом { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Чтобы добавить аккаунт Gmail, сначала нужно настроить вход через Google.
accounts-sign-in-other = Войдите в другой аккаунт в браузере.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Аккаунт не добавлен: { $error }
accounts-already-there = Этот аккаунт уже есть в Nimbra.
accounts-picture-not-yet = Nimbra пока не может сохранить изображение для этого аккаунта. Повторите чуть позже.
# The button of the file picker for an account’s picture.
accounts-choose = Выбрать
accounts-continues-in-browser = Nimbra продолжит в главном окне и в браузере.
accounts-allow-profile = Разрешите доступ к профилю в браузере и вернитесь сюда.
accounts-photo-not-added = Фото не добавлено: { $error }
accounts-allow-deletion = Разрешите удаление навсегда в браузере и вернитесь сюда.
accounts-nothing-deleted = Ничего не удалено: { $error }
accounts-cleared = Почта, хранившаяся на этом { -device }, очищена. Она загрузится снова по мере надобности.
accounts-still-sending = Письмо из этого аккаунта ещё отправляется. Повторите выход чуть позже.
# { $email } is the account’s address.
accounts-removed = { $email } удалён. Его почта удалена с этого { -device }.
# { $email } is the account’s address.
accounts-turned-off = Аккаунт { $email } отключён. Снова включить его можно в разделе «Настройки › Аккаунты».
accounts-still-sending-off = Письмо из этого аккаунта ещё отправляется. Повторите отключение чуть позже.
accounts-signed-out-other = Выход из аккаунта выполнен. Его почта удалена с этого { -device }.
accounts-signed-out = Выход выполнен. Почта, хранившаяся на этом { -device }, удалена.
accounts-picture-not-opened = Nimbra не удалось открыть этот файл. Выберите другое изображение.
accounts-picture-not-read = Nimbra не удалось прочитать этот файл. Выберите другое изображение.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Приватно по умолчанию.
accounts-add-inbox = Добавить почту
accounts-add-another-inbox = Добавить ещё почту
accounts-another-address = Другой адрес
accounts-close = Закрыть
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Аккаунты
accounts-add-account = Добавить аккаунт
accounts-card-google = Gmail и Google Workspace. Вход на странице Google.
accounts-card-google-app-password = Gmail с паролем приложения из аккаунта Google.
accounts-card-microsoft = Outlook.com, Hotmail и Microsoft 365. Вход на странице Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho или ваш собственный домен. Nimbra сама найдёт серверы.
accounts-fastmail-title = Fastmail входит по API-токену
accounts-fastmail-body = Создайте токен в настройках Fastmail с доступом к Mail и к Email submission, чтобы Nimbra могла отправлять письма. Ваш пароль остаётся у Fastmail.
accounts-jmap-title = Этот сервер поддерживает JMAP
accounts-jmap-body = Войдите с паролем. Если ваш провайдер выдаёт пароли приложений или API-ключи, подойдут и они.
accounts-jmap-foreign = Сервер JMAP, указанный для { $asked }: { $name }. Он принадлежит другой организации. Возможно, кто-то выдаёт себя за вашего провайдера, чтобы получить ваш пароль. Продолжайте с этим сервером, только если его вам дал провайдер.
accounts-make-api-token = Создать API-токен
accounts-google-review-title = Google ещё проверяет Nimbra
accounts-google-review-body = А пока добавьте Gmail с паролем приложения. Это займёт минуту, нужна включённая двухэтапная аутентификация.
accounts-make-app-password = Создать пароль приложения
accounts-make-app-specific-password = Создать пароль для приложения
accounts-step-by-step = Пошагово
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Лучше через IMAP?
accounts-use-password-instead = Войти с паролем
accounts-use-imap-instead = Использовать IMAP
accounts-takes-tokens = Этот сервер также принимает API-токены.
accounts-use-token-instead = Войти с API-токеном
accounts-has-jmap = Этот сервер также поддерживает JMAP.
accounts-use-jmap-instead = Использовать JMAP
accounts-manual-prompt = Знаете настройки сервера?
accounts-manual-setup = Настроить вручную

## The form’s fields and buttons.

accounts-email = Эл. почта
accounts-password = Пароль
accounts-app-password = Пароль приложения
accounts-api-token = API-токен
accounts-user-name = Имя пользователя
accounts-jmap-server = Сервер JMAP
accounts-incoming = Входящая (IMAP)
accounts-outgoing = Исходящая (SMTP)
accounts-port = Порт
accounts-security = Безопасность
accounts-smtp-own-login = Использовать другой вход для сервера исходящей почты (SMTP)
accounts-password-hint = Пароль или пароль приложения
accounts-username-hint = Обычно ваш адрес
# The Gmail form’s app password field.
accounts-app-password-hint = 16 букв от Google
accounts-token-hint = Вставьте токен сюда
accounts-secret-hint = Пароль, пароль приложения или API-ключ
accounts-back = Назад
accounts-help = Справка
accounts-checking = Проверка…
accounts-add = Добавить

## What the form says under its fields.

accounts-finish-microsoft = Завершите вход в Microsoft в браузере…
accounts-checking-token = Поиск сервера и проверка токена…
accounts-checking-jmap-password = Поиск сервера и проверка пароля…
accounts-checking-password = Поиск серверов и проверка пароля…
accounts-kept-token = Хранится { $os ->
        [macos] в связке ключей на вашем Mac
        [windows] в диспетчере учетных данных Windows
       *[linux] в вашей связке ключей входа
    }. Его можно отозвать в Fastmail в любой момент.
accounts-kept-jmap = Хранится { $os ->
        [macos] в вашей связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в вашей связке ключей входа
    }. Для двухэтапного входа нужен пароль приложения или API-ключ.
accounts-kept-password = Хранится { $os ->
        [macos] в связке ключей на вашем Mac
        [windows] в диспетчере учетных данных Windows
       *[linux] в вашей связке ключей входа
    }. Для двухэтапного входа нужен пароль приложения.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra не удалось найти серверы этого аккаунта. Проверьте их выше.
accounts-whole-address = Введите адрес электронной почты полностью.
accounts-paste-token = Вставьте API-токен.
accounts-type-password = Введите пароль аккаунта.
accounts-smtp-login-missing = Введите имя пользователя и пароль сервера исходящей почты.
accounts-smtp-login-refused = Сервер исходящей почты (SMTP) не принял свои имя пользователя и пароль.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Для аккаунтов { $provider } нужен собственный вход { $provider }, которого в Nimbra пока нет.
accounts-microsoft-off = Вход через Microsoft отключён в этой предварительной версии.
accounts-microsoft-unreachable = Почтовый сервер Microsoft недоступен. Проверьте подключение и повторите попытку.
accounts-no-jmap = Nimbra не удалось найти сервер JMAP для этого адреса. Проверьте адрес или добавьте его в разделе «Другой адрес» с паролем.
accounts-jmap-not-found = Nimbra не удалось найти сервер JMAP для этого адреса. Введите его адрес выше или переключитесь на IMAP.
accounts-jmap-server-missing = Введите адрес сервера JMAP.
accounts-jmap-server-https = Сервер JMAP должен использовать HTTPS.
accounts-jmap-server-invalid = Это не адрес сервера JMAP.
accounts-google-app-password-only = Введите пароль приложения из аккаунта Google. Nimbra пока не может использовать вход через Google для новых аккаунтов.
accounts-server-unreachable = Сервер недоступен. Проверьте подключение и повторите попытку.
accounts-icloud-custom-domain = Для адреса на вашем собственном домене iCloud использует при входе ваш адрес iCloud, а не этот. Введите его как имя пользователя ниже (он заканчивается на @icloud.com, @me.com или @mac.com) и используйте пароль для приложения с account.apple.com.
accounts-use-app-password-google = Используйте пароль приложения из аккаунта Google, а не пароль Google.
accounts-use-app-password-yahoo = Yahoo принимает здесь только пароль приложения, а не ваш пароль Yahoo. Создайте его в настройках безопасности аккаунта Yahoo и вставьте сюда.
accounts-use-app-password-aol = AOL принимает здесь только пароль приложения, а не ваш пароль AOL. Создайте его в настройках безопасности аккаунта AOL и вставьте сюда.
accounts-use-app-password-apple = iCloud принимает здесь только пароль для приложения, а не пароль от аккаунта Apple. Создайте его на account.apple.com в разделе «Вход и безопасность» и вставьте сюда.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Ответ сервера: «{ $said }».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Сервер входящей почты (IMAP) не принял этот пароль.{ $reason } Проверьте, что IMAP включён для аккаунта, а при двухэтапном входе используйте пароль приложения.
       *[outgoing] Сервер исходящей почты (SMTP) не принял этот пароль.{ $reason } Проверьте, что IMAP включён для аккаунта, а при двухэтапном входе используйте пароль приложения.
    }
accounts-server-not-reached = { $which ->
        [incoming] Сервер входящей почты (IMAP) недоступен. Проверьте его имя и порт.
       *[outgoing] Сервер исходящей почты (SMTP) недоступен. Проверьте его имя и порт.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Сервер входящей почты (IMAP): { $error }
       *[outgoing] Сервер исходящей почты (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] Порт входящей почты указывается числом, например 993 или 465.
       *[outgoing] Порт исходящей почты указывается числом, например 993 или 465.
    }
accounts-already-with-google = Этот адрес уже есть в Nimbra, через Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Сертификат сервера входящей почты (IMAP) выдан на другое имя: { $name }. Nimbra может использовать это имя и проверит сертификат как обычно.
       *[outgoing] Сертификат сервера исходящей почты (SMTP) выдан на другое имя: { $name }. Nimbra может использовать это имя и проверит сертификат как обычно.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Сервер входящей почты (IMAP) для { $asked } показал сертификат для { $name }, который принадлежит другой организации. Возможно, кто-то выдаёт себя за вашего провайдера, чтобы получить ваш пароль. Продолжайте с этим именем, только если его вам дал провайдер.
       *[outgoing] Сервер исходящей почты (SMTP) для { $asked } показал сертификат для { $name }, который принадлежит другой организации. Возможно, кто-то выдаёт себя за вашего провайдера, чтобы получить ваш пароль. Продолжайте с этим именем, только если его вам дал провайдер.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] У сервера входящей почты (IMAP) на этом компьютере ({ $host }) свой сертификат, как у Proton Mail Bridge. Доверяйте ему, только если вы настроили такую программу. SHA-256: { $fingerprint }
       *[outgoing] У сервера исходящей почты (SMTP) на этом компьютере ({ $host }) свой сертификат, как у Proton Mail Bridge. Доверяйте ему, только если вы настроили такую программу. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Использовать { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Доверять этому сертификату
accounts-incoming-port-a11y = Порт, Входящая (IMAP)
accounts-outgoing-port-a11y = Порт, Исходящая (SMTP)
accounts-incoming-security-a11y = Безопасность, Входящая (IMAP)
accounts-outgoing-security-a11y = Безопасность, Исходящая (SMTP)
accounts-outgoing-user-name-a11y = Имя пользователя, Исходящая (SMTP)
accounts-outgoing-password-a11y = Пароль, Исходящая (SMTP)
