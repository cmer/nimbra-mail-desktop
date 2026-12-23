# Settings › General

settings-language = Язык
settings-language-detail = Меню, настройки и уведомления. «Как в системе» использует язык, выбранный на вашем { -device }.
settings-language-system = Как в системе

# The sections, in the sidebar and as each page's title.
settings-tab-general = Основные
settings-tab-accounts = Аккаунты
settings-tab-appearance = Оформление
settings-tab-reading = Чтение
settings-tab-composing = Написание
settings-tab-notifications = Уведомления
settings-tab-privacy = Конфиденциальность и безопасность
settings-tab-assistants = Ассистенты MCP
settings-tab-shortcuts = Сочетания клавиш
settings-tab-about = О программе
settings-tab-diagnostics = Диагностика
settings-sections-a11y = Разделы настроек

settings-cancel = Отменить

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Без названия
settings-address-name-placeholder = Иван Иванов
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = Имя
settings-search = Поиск настроек
settings-shortcuts-search = Поиск сочетаний клавиш

# Settings search results.
settings-search-empty = Нет подходящих настроек

# Settings › Diagnostics

settings-diagnostics-detail = Отчёт о работе Nimbra, который поможет разобраться с проблемой, например с аккаунтом, который никак не догрузится. Он создаётся на этом компьютере и никуда не уходит, пока вы его не отправите или не скопируете. Адреса, пароли и данные входа скрыты, и вашей почты в нём нет.
settings-diagnostics-making = Создание отчёта…
settings-diagnostics-email = Написать в поддержку
# { $address } is support's email address.
settings-diagnostics-emailed = В главном окне открыто письмо на { $address } с приложенным отчётом. Опишите, что случилось, и отправьте его.
settings-diagnostics-copy = Скопировать
settings-diagnostics-copied = Скопировано. Вставьте отчёт в письмо на { $address } или в сообщение об ошибке на GitHub.
settings-diagnostics-log = Показать файл журнала
settings-diagnostics-refresh = Обновить
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Отчёт о работе Nimbra, который поможет разобраться с проблемой, например с аккаунтом, который никак не догрузится. Он создаётся на этом компьютере и никуда не уходит, пока вы его не отправите или не скопируете.
settings-diagnostics-private = Адреса, пароли и данные входа скрыты, и вашей почты в нём нет.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Отчёт создан
settings-diagnostics-mailbox = Показанный ящик
settings-diagnostics-state-sample = Пример почты
settings-diagnostics-state-signed-out = Выход выполнен
settings-diagnostics-state-signing-in = Вход
settings-diagnostics-state-loading = Загрузка
settings-diagnostics-state-loaded = Загружен
settings-diagnostics-state-failed = Ошибка
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Ожидание сервера, { $count } попытка
        [few] Ожидание сервера, { $count } попытки
        [many] Ожидание сервера, { $count } попыток
       *[other] Ожидание сервера, { $count } попытки
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Аккаунтов пока нет
settings-diagnostics-shown = Показан
settings-diagnostics-all-kept = Всё сохранено
settings-diagnostics-downloading = Загрузка
settings-diagnostics-paused = Приостановлено
settings-diagnostics-stopped = Остановлено
settings-diagnostics-not-started = Не начато
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } цепочка
        [few] { $count } цепочки
        [many] { $count } цепочек
       *[other] { $count } цепочки
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = с { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Последняя ошибка: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Ожидает отправки
settings-diagnostics-changes =
    { $n ->
        [one] { $count } изменение
        [few] { $count } изменения
        [many] { $count } изменений
       *[other] { $count } изменения
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Остановлено { $count } раз подряд
        [few] Остановлено { $count } раза подряд
        [many] Остановлено { $count } раз подряд
       *[other] Остановлено { $count } раза подряд
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Последняя попытка: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Журнал
settings-diagnostics-lines =
    { $n ->
        [one] { $count } строка
        [few] { $count } строки
        [many] { $count } строк
       *[other] { $count } строки
    }
settings-diagnostics-no-log = В этой системе нет журнала.
settings-diagnostics-log-empty = Журнал пуст.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Переносить строки
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Очистить журнал
settings-diagnostics-clear-title = Очистить журнал?
settings-diagnostics-clear-detail = Журнал Nimbra на этом компьютере будет очищен, новые строки начнутся с этого момента. Это действие нельзя отменить.
settings-diagnostics-clear-confirm = Очистить
settings-diagnostics-clear-failed = Не удалось очистить журнал.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Заблокированные отправители
settings-blocked-what = Их письма сразу попадают под ярлык «Заблокированные», помечаются прочитанными и никогда не вызывают уведомлений.
settings-blocked-how = Чтобы заблокировать кого-то, откройте его письмо и выберите «Заблокировать» в меню ⋯ этого письма.
settings-blocked-none = Никто не заблокирован
settings-blocked-unblock = Разблокировать
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Нет

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS не сделала Nimbra почтовым приложением по умолчанию. Повторите чуть позже.
        [windows] Windows не сделала Nimbra почтовым приложением по умолчанию. Повторите чуть позже.
       *[linux] Ваша система не сделала Nimbra почтовым приложением по умолчанию. Повторите чуть позже.
    }

# The dialog before removing an account.
settings-sign-out = Выйти
# { $email } is the account's address.
settings-sign-out-title = Выйти из { $email }?
settings-sign-out-detail = Nimbra выйдет из аккаунта и удалит его почту с этого { -device }. Почта на сервере и другие ваши аккаунты останутся как есть.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Отключить аккаунт
settings-account-turn-on = Включить аккаунт
# The switch's tip when the account is the only one on.
settings-account-last-on = Хотя бы один аккаунт остаётся включённым

# Settings › General

settings-login = Открывать Nimbra при входе в систему
settings-check-every = Проверять новую почту
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } с
settings-minutes = { $n } мин
settings-save-to = Сохранять вложения в
settings-save-downloads = Загрузки
# The choice that picks a folder (before one is picked).
settings-save-other = Другая…
settings-save-ask = Спрашивать каждый раз
# The button of the system's folder picker.
settings-save-choose = Выбрать
# { $folder } is the folder's name.
settings-save-ask-detail = Спрашивает для каждого файла, начиная с папки «{ $folder }».
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Показывать Nimbra в строке меню
       *[other] Оставлять Nimbra в области уведомлений
    }
settings-tray-detail =
    { $os ->
        [macos] Открывайте Nimbra, проверяйте почту или завершайте её работу через значок в строке меню.
       *[other] После закрытия окна Nimbra продолжает работать в области уведомлений, проверяет почту и присылает уведомления. Завершить её можно через меню значка.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = На вашем рабочем столе нет области уведомлений, где могла бы остаться Nimbra, поэтому при закрытии окна Nimbra завершает работу.
settings-auto-update = Обновлять автоматически
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Каждые несколько часов проверяет nimbra.me на наличие новой версии, загружает её в фоне и предлагает перезапустить. Проверка не отправляет ничего, кроме самого запроса.
        [windows] Каждые несколько часов проверяет выпуски Nimbra на GitHub на наличие новой версии, загружает её в фоне и предлагает перезапустить. Проверка не отправляет ничего, кроме самого запроса.
       *[linux] Каждые несколько часов проверяет nimbra.me на наличие новой версии и предлагает её. Ваша система устанавливает её из источника пакетов Nimbra, затем вы перезапускаете приложение. Проверка не отправляет ничего, кроме самого запроса.
    }
settings-mail-app = Почтовое приложение по умолчанию
settings-mail-app-make-default = Сделать основным
settings-mail-app-windows = Открывает «Параметры» Windows, где можно выбрать Nimbra для почты.

# Settings › Accounts

settings-account-add = Добавить аккаунт
settings-no-account = Аккаунтов пока нет
settings-drag-to-reorder = Перетащите, чтобы изменить порядок
# Tooltips of an account's photo.
settings-account-choose-picture = Выбрать изображение
settings-account-remove-picture = Удалить изображение
settings-account-sign-in-again = Войти снова
settings-account-sign-in-again-tip = Войти с новым паролем или API-ключом
# A Fastmail account's button, for a new API token.
settings-account-new-token = Новый токен
settings-account-new-token-tip = Войти с новым API-токеном
settings-account-photo-sign-in-tip = Чтобы показать фото из Microsoft
settings-account-photo-microsoft = Показывать фото из Microsoft
settings-account-photo-microsoft-detail = Нажмите «Войти снова» выше, чтобы Microsoft поделился им. А пока можно выбрать собственное изображение.
settings-account-photo-google = Показывать фото из Google
settings-account-photo-google-detail = Один раз разрешите доступ к основному профилю в браузере, с этим же аккаунтом.
settings-account-photo-allow = Разрешить
settings-account-photo-letter = Буква вместо вашего фото?
settings-account-photo-letter-detail = Google выдаёт это изображение любому приложению. Для вашего собственного нужен People API, включённый в проекте Google Cloud приложения Nimbra.
settings-account-photo-check-again = Проверить снова
settings-account-photo-none = У Google нет фото для этого аккаунта
settings-account-photo-none-detail = Если вы его установили, возможно, администратор Workspace скрывает его от приложений.

# Settings › Appearance

settings-theme = Тема
settings-theme-system = Как в системе
settings-theme-light = Светлая
settings-theme-dark = Тёмная
settings-colors = Цвета
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Свои
settings-custom-start = Начать с
settings-custom-start-detail = Копирует светлые и тёмные цвета набора, чтобы изменить их
settings-custom-start-pick = Выбрать…
settings-custom-editing = Изменяется
settings-custom-editing-detail = У светлой и тёмной темы свои цвета
settings-custom-background = Фон
settings-custom-text = Текст
settings-custom-sidebar = Боковая панель
settings-custom-sidebar-text = Текст боковой панели
settings-custom-icons = Значки боковой панели
settings-custom-icons-detail = Папки и метки каждая своим цветом или все цветом текста боковой панели
settings-custom-icons-color = Разноцветные
settings-custom-icons-plain = Один цвет
settings-custom-accent = Акцент
settings-custom-gradient-end = Конец градиента
settings-custom-alert = Удаление и оповещения
settings-custom-star = Звёзды и напоминания
settings-custom-done = Готово
settings-custom-hex-detail = Цвет в hex или один из этих
settings-custom-low-contrast = Часть текста может плохо читаться на своём фоне
settings-custom-send = Отправить
settings-interface-size = Размер интерфейса
settings-interface-size-detail = Всё в окнах Nimbra ({ -alt }{ -mod }+ и { -alt }{ -mod }−)
settings-follow-text-size = Следовать размеру текста в системе
settings-follow-text-size-detail = Размер интерфейса растёт вместе с размером текста из настроек универсального доступа системы
settings-text-size = Размер текста писем
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Текст ваших писем: { $size } ({ -mod }+ и { -mod }−)
settings-contrast = Контраст
settings-contrast-detail = Повышенный рисует текст и края чётче. «Как в системе» следует настройкам универсального доступа системы.
settings-contrast-system = Как в системе
settings-contrast-increased = Повышенный
settings-scrollbars = Показывать полосы прокрутки
settings-scrollbars-detail = Полоса рядом с каждым прокручиваемым списком и письмом: видно, где вы, и её можно перетаскивать.
settings-app-icon = Значок приложения
settings-inbox-type = Тип входящих
settings-inbox-default = Стандартный
settings-inbox-starred-first = Сначала помеченные
settings-reading-pane = Область чтения
settings-pane-right = Справа от списка
settings-pane-no-split = Без разделения
settings-density = Плотность
settings-density-default = Стандартная
settings-density-comfortable = Свободная
settings-density-compact = Компактная
settings-separation = Между письмами
settings-separation-none = Ничего
settings-separation-lines = Линии
settings-separation-stripes = Полосы
settings-subject-own-line = Тема на отдельной строке
settings-subject-own-line-detail = В списке писем начало письма показывается под темой.
settings-two-line-preview = Превью в две строки
settings-two-line-preview-detail = Под темой начало письма занимает две строки в высоту одной.
settings-unread-stand-out = Выделять непрочитанные письма
settings-unread-stand-out-detail = Непрочитанные письма жирным, прочитанные приглушённо.
settings-account-colors = Цвета аккаунтов
settings-account-colors-detail = В списке нескольких аккаунтов, например во «Все входящие», узкая полоса слева от каждого письма показывает цвет его аккаунта.
settings-inbox-zero = Пустые входящие
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Солнце и луна
settings-inbox-zero-classic = Классический
settings-row-buttons = Кнопки у цепочки, не больше четырёх
settings-row-button-done = Отметить как готовое
settings-row-button-snooze = Отложить
settings-row-button-remind = Напомнить, если нет ответа
settings-row-button-read = Отметить как прочитанное или непрочитанное
settings-row-button-star = Пометить звёздочкой
settings-row-button-trash = Переместить в корзину
settings-row-button-spam = Сообщить о спаме
settings-newest-first = Сначала новые письма
settings-newest-first-detail = Цепочки открываются с последним письмом вверху.
settings-conversations = Группировать письма в цепочки
settings-conversations-detail = Ответы собраны в одной строке. Если выключено, список показывает каждое письмо отдельно.
settings-pictures = Фото профилей

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Мелкий
settings-text-size-default = Обычный
settings-text-size-medium = Средний
settings-text-size-large = Крупный
settings-text-size-extra-large = Очень крупный
settings-text-size-huge = Огромный
settings-text-size-largest = Максимальный
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Размер текста: { $size }
settings-text-size-back-to-default = Вернуть обычный

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Автоматически
settings-app-icon-nimbra-light = Nimbra светлая
settings-app-icon-nimbra-dark = Nimbra тёмная
settings-app-icon-daybreak = Рассвет
settings-app-icon-borealis = Сияние
settings-app-icon-ember = Уголёк
settings-app-icon-tide = Прилив
settings-app-icon-graphite = Графит
settings-app-icon-paper = Бумага
settings-app-icon-full-moon = Полнолуние
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Сакура
settings-app-icon-spectrum = Спектр
settings-app-icon-luxe = Люкс
settings-app-icon-blue-moon = Голубая луна
settings-app-icon-lunar-tide = Лунный прилив
settings-app-icon-starlight = Звёздный свет
settings-app-icon-detail = Отображается { -dock }, даже когда Nimbra закрыта.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Контакты
settings-apple-contacts = Контакты Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Повторить
settings-contacts-allow = Разрешить доступ
settings-contacts-open-settings = Открыть Системные настройки
settings-encrypted-dns = Зашифрованный DNS
settings-encrypted-dns-detail = Запросы изображений идут на 1.1.1.1 по HTTPS.

# Settings › Reading

settings-mark-read = Отмечать прочитанным
settings-mark-read-opened = При открытии
settings-mark-read-after =
    { $n ->
        [one] Через { $n } секунду
        [few] Через { $n } секунды
        [many] Через { $n } секунд
       *[other] Через { $n } секунды
    }
settings-mark-read-manually = Вручную
settings-space-next-unread = Пробел открывает следующее непрочитанное
settings-space-next-unread-detail = В конце письма пробел переходит к следующей непрочитанной переписке.
settings-original = Показывать исходное форматирование
settings-original-detail = Нажмите ⇧V, чтобы переключить одно письмо.
settings-images = Загружать внешние изображения
settings-images-detail = По изображениям отправители могут узнать, что вы открыли их письмо.
settings-images-from = Всегда загружать изображения от
settings-images-from-what = Их внешние изображения загружаются, даже когда изображения выключены, если письмо подтверждает, что оно от них.
settings-images-from-how = Чтобы добавить отправителя или домен, выберите «Всегда от» под «Загрузить изображения» в одном из их писем.
settings-images-from-none = Пока никого
settings-images-from-remove = Удалить
settings-reader-images = Показывать изображения в режиме чтения
settings-reader-images-detail = Отключите, чтобы ничто не отвлекало от текста. Изображения письма всё равно можно показать.
settings-dark-emails = Затемнять письма в тёмной теме
settings-dark-emails-detail = Картинки сохраняют свои цвета.

# Settings › Composing

settings-undo-send = Отмена отправки
settings-undo-send-off = Выкл.
settings-quote = Включать оригинал в ответы
settings-done-after-answer = Отмечать готовым после ответа или пересылки
settings-done-after-answer-detail = После отправки цепочка уходит из входящих, как при «Готово».
settings-send-from = Отправлять новые письма с адреса
settings-send-from-detail = Используется во «Всех входящих» и для ссылок из других приложений. В отдельном аккаунте используется его собственный адрес.

# Settings › Composing › Addresses

settings-addresses = Адреса
settings-addresses-no-account = Добавьте аккаунт, чтобы отправлять письма с его других адресов.
settings-addresses-account = Аккаунт
settings-addresses-account-gmail = Адреса, с которых этот аккаунт может отправлять письма, по списку Gmail.
settings-addresses-account-jmap = Адреса, с которых этот аккаунт может отправлять письма, по списку его сервера, и добавленные вами.
settings-addresses-account-other = Другие адреса, с которых отправляет этот аккаунт. Ответ уходит с того адреса, на который пришло письмо.
settings-addresses-name = Ваше имя
settings-addresses-name-detail = Письма с этого адреса уходят с этим именем, например «Иван Иванов <ivan@example.com>». Оставьте поле пустым, чтобы отправлять только адрес.
settings-always-bcc = Всегда скрытая копия
settings-always-bcc-detail = Каждое письмо с этого аккаунта, включая ответы и пересылки, уходит на эти адреса скрытой копией. Разделяйте их запятыми. Убрать адрес из письма можно в поле «Скрытая».
# { $address } is where replies go.
settings-addresses-reply-to = Ответы приходят на { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Из Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Через { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = Из { $server }
settings-addresses-gmail-default = Новые письма начинаются с этого адреса, как в Gmail.
settings-addresses-remove = Удалить адрес
settings-addresses-unaligned = Gmail отправляет с него через свои серверы, поэтому некоторые получатели могут счесть письма спамом. В Gmail настройте отправку через собственный SMTP-сервер адреса или добавьте Gmail в SPF и DKIM его домена.
settings-addresses-add-gmail = Добавить адрес
settings-addresses-add-gmail-detail = Сначала Gmail проверит, что он ваш. Nimbra подхватит его, когда он будет готов.
settings-addresses-open-gmail = Открыть настройки Gmail
settings-addresses-add = Добавить
# Under the card of addresses.
settings-addresses-caption-gmail = Эти адреса берутся из раздела «Отправлять письма как» в Gmail и синхронизируются с ним. Gmail отправляет с адреса только после его подтверждения там.
settings-addresses-caption-jmap = Сначала добавьте адрес как идентификатор в настройках вашего провайдера. Nimbra подхватит его, когда он будет готов, и отправляет с введённого адреса, только если его покрывает идентификатор.
settings-addresses-caption-other = Сначала настройте адрес у вашего почтового провайдера. Nimbra отправляет с него через сервер этого аккаунта, а сервер, который его не знает, может отклонить письмо или отправить его с вашего основного адреса.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Это не адрес электронной почты.
settings-addresses-own-address = Это собственный адрес аккаунта.
settings-addresses-already-there = Этот адрес уже добавлен.

# Settings › Composing › Signatures

settings-signatures = Подписи
settings-signatures-by-address = Подписи по адресам
settings-signature-gmail-own = В Gmail есть подпись для этого адреса. Используйте её как подпись аккаунта по умолчанию.
settings-signature-use-gmail = Взять из Gmail
settings-signature-use-gmail-tip = Добавляет подпись, которая есть в Gmail для этого адреса
settings-signature-account-default = По умолчанию для аккаунта
settings-signature-none = Без подписи
settings-signatures-no-account = Добавьте аккаунт, чтобы создать для него подписи.
settings-signatures-account = У каждого аккаунта свои подписи, плюс общие для всех.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Максимум подписей в аккаунте: { $n }.
settings-signature-new = Новая подпись
settings-signature-sent-with = Отправлено из Nimbra
# Beside the default signature, and its badge.
settings-signature-default = По умолчанию
settings-signature-make-default = Сделать основной
settings-signature-none-detail-empty = У писем из этого аккаунта нет подписи. Создайте её кнопкой «Новая подпись».
settings-signature-none-detail = Письма из этого аккаунта начинаются без подписи. Выберите её в редакторе, когда понадобится.
settings-signature-shared = Использовать во всех аккаунтах
settings-signature-shared-detail = Одна и та же подпись во всех ваших аккаунтах. Изменение здесь видно в каждом.
# Over the signature's name field (shown in capitals).
settings-signature-name = Название
settings-signature-delete = Удалить подпись
# The editor's three forms.
settings-signature-text = Текст
settings-signature-html = HTML
settings-signature-preview = Просмотр
settings-signature-mode-a11y = Формат подписи
settings-signature-text-hint = Форматируется как письмо: { -mod }B, { -mod }I, { -mod }U и { -mod }K для ссылок.
settings-signature-html-hint = Скрипты, формы и небезопасные ссылки удаляются при сохранении.
settings-signature-preview-hint = Изображения хранятся на этом { -device }.
settings-signature-refresh-images = Обновить изображения
settings-signature-ai-tip = Создать с помощью с текстом
settings-signature-ai-placeholder = Опишите подпись: имя, должность, телефон, ссылки…
settings-signature-ai-change = Попросите изменить: меньше, ссылку, две колонки…
settings-signature-ai-hint = Скажите, что в ней должно быть: имя, должность, компания, телефон, сайт и цвета. Для логотипа укажите его адрес https://. Каждый ответ заменяет подпись, а «Отменить» возвращает прежнюю.
settings-signature-ai-go = Создать
settings-signature-ai-stop = Остановить
settings-signature-ai-writing = Пишу вашу подпись…
settings-signature-ai-notice = Ваша просьба и текущая подпись будут отправлены в { $provider } на его условиях. Это спросят только один раз.
settings-signature-ai-undo = Отменить
settings-signature-ai-undo-tip = Вернуть подпись, какой она была до изменений помощника
settings-signature-html-only = В этой подписи есть HTML, который текстовый редактор не сохранит. Измените её в HTML.
settings-signature-edit-html = Изменить в HTML
settings-signature-empty = Эта подпись пуста.
settings-signature-placeholder = Напишите подпись…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Изображение
settings-signature-picture-detail = Логотип или фото: PNG, JPEG, GIF или WebP. Оно встраивается в каждое письмо, а не прикладывается вложением. Оно вставляется в позицию курсора: перетащите, чтобы переместить, или нажмите, чтобы изменить размер.
settings-signature-picture-add = Добавить изображение…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Добавление…
# The Open dialog's button.
settings-signature-picture-prompt = Выбрать
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Не удалось прочитать файл.
settings-signature-picture-too-large = Этот файл больше 10 МБ. Выберите файл поменьше.
settings-signature-picture-not-picture = Nimbra не может использовать этот файл. Выберите изображение PNG, JPEG, GIF или WebP.
settings-signature-picture-too-detailed = Это изображение слишком детальное для подписи. Лучше всего подойдёт простой логотип.
settings-signature-picture-not-saved = Не удалось сохранить изображение на этом { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Удалить «{ $name }»?
settings-signature-delete-shared = Она общая, поэтому пропадёт во всех аккаунтах. Уже отправленные письма и черновики сохранят её как есть.
settings-signature-delete-detail = Новые письма больше не смогут её использовать. Уже отправленные письма и черновики сохранят её как есть.
settings-signature-delete-confirm = Удалить

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Клавиши как в
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [1] Одно изменено относительно { $preset }
       *[other] Изменено относительно { $preset }: { $n }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Сбросить все сочетания клавиш?
settings-shortcuts-reset-confirm = Сбросить
settings-shortcuts-reset-own =
    { $n ->
        [1] Единственное изменённое вами сочетание вернётся к своим клавишам.
        [one] { $n } изменённое вами сочетание вернётся к своим клавишам.
        [few] { $n } изменённых вами сочетания вернутся к своим клавишам.
        [many] { $n } изменённых вами сочетаний вернутся к своим клавишам.
       *[other] { $n } изменённого вами сочетания вернутся к своим клавишам.
    }
settings-shortcuts-reset-to =
    { $n ->
        [1] Единственное изменённое вами сочетание вернётся к клавишам { $preset }.
        [one] { $n } изменённое вами сочетание вернётся к клавишам { $preset }.
        [few] { $n } изменённых вами сочетания вернутся к клавишам { $preset }.
        [many] { $n } изменённых вами сочетаний вернутся к клавишам { $preset }.
       *[other] { $n } изменённого вами сочетания вернутся к клавишам { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Использовать сочетания клавиш { $preset }?
settings-shortcuts-preset-confirm = Как в { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [1] Единственное изменённое вами сочетание тоже получит клавиши { $preset }.
        [one] { $n } изменённое вами сочетание тоже получит клавиши { $preset }.
        [few] { $n } изменённых вами сочетания тоже получат клавиши { $preset }.
        [many] { $n } изменённых вами сочетаний тоже получат клавиши { $preset }.
       *[other] { $n } изменённого вами сочетания тоже получат клавиши { $preset }.
    }

# Settings › Notifications

settings-notify = Уведомлять о новой почте
settings-mute-new-mail = Отключить уведомления о новых письмах
settings-mute-spaces = Пространства без звука
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Отключено для Nimbra { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Отправить тест
settings-notification-testing = Ожидание системы…
settings-notification-failed = Не удалось отправить уведомление. Проверьте системные настройки.
settings-guide-ask = Разрешить уведомления о новой почте
settings-guide-ask-detail = { -device } спросит, может ли Nimbra присылать вам уведомления.
settings-guide-allow = Запросить разрешение
settings-guide-prompt = Ожидание разрешения
settings-guide-prompt-detail = Выберите «Разрешить» в запросе { -os }.
settings-guide-checking = Проверка настроек уведомлений…
settings-guide-bundle = Откройте Nimbra.app, чтобы настроить уведомления.
settings-guide-unavailable = Не удалось открыть настройки уведомлений
settings-guide-manual = Откройте Системные настройки › Уведомления › Nimbra, затем вернитесь сюда.
settings-guide-blocked = Уведомления Nimbra выключены на этом устройстве ({ -device })
settings-guide-still-blocked = Уведомления всё ещё выключены в Системных настройках
settings-guide-still-quiet = Баннеры всё ещё выключены в Системных настройках
settings-guide-allow-detail = В Системных настройках › Уведомления › Nimbra включите «Допуск уведомлений». Вернитесь сюда, чтобы проверить.
settings-guide-quiet = Баннеры выключены
settings-guide-banner-detail = В Системных настройках › Уведомления › Nimbra выберите «Баннеры» или «Предупреждения». Вернитесь сюда, чтобы проверить.
settings-guide-open = Открыть Системные настройки
settings-guide-check = Проверить снова
settings-guide-ready = Уведомления разрешены
settings-guide-sample = Это тестовое уведомление от Nimbra.
settings-guide-test-detail = Отправьте тестовый баннер, не используя вашу почту.
settings-guide-confirm = Вы видели тестовый баннер?
settings-guide-seen = Да, видел(а)
settings-guide-not-seen = Нет
settings-guide-done = Уведомления работают
settings-guide-missing = Проверьте фокусирование и баннеры
settings-guide-focus = В Пункте управления проверьте, не заглушает ли фокусирование Nimbra. В Системных настройках › Уведомления › Nimbra выберите «Баннеры» или «Предупреждения». Затем попробуйте снова.
settings-notify-about = Откуда уведомлять
settings-notify-inbox = Входящие
settings-notify-all-folders = Все папки
settings-notify-all-folders-detail = Включая ваши папки и ярлыки. Никогда о спаме, корзине и отправленных.
settings-sound = Воспроизводить звук
settings-sound-hear = Прослушать
settings-notification-pictures = Показывать фото отправителей
settings-notification-buttons = Кнопки уведомлений
settings-badge = Наклейка на значке приложения
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Показывать число непрочитанных в строке меню
settings-menu-bar-count-off = Чтобы использовать, включите «Показывать Nimbra в строке меню» в разделе «Основные».
settings-badge-counts = Число на наклейке
settings-badge-spaces = Пространства на наклейке

# Settings › Privacy & Security

settings-mail-here = Почта на этом { -device }
settings-keep-mail = Хранить на этом { -device } почту за
settings-keep-mail-every = Для всех аккаунтов. У аккаунта может быть своя настройка на его странице в разделе «Аккаунты».
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } неделю
        [few] { $n } недели
        [many] { $n } недель
       *[other] { $n } недели
    }
settings-keep-months =
    { $n ->
        [one] { $n } месяц
        [few] { $n } месяца
        [many] { $n } месяцев
       *[other] { $n } месяца
    }
settings-keep-years =
    { $n ->
        [one] { $n } год
        [few] { $n } года
        [many] { $n } лет
       *[other] { $n } года
    }
settings-keep-everything = Всё время
settings-clear = Очистить почту на этом { -device }
settings-clear-detail = Ваша почта остаётся на сервере и загружается снова по мере надобности.
settings-clear-detail-contacts = Ваша почта остаётся на сервере и загружается снова по мере надобности. Данные, которые Nimbra хранит из Контактов Apple, тоже удаляются, а Контакты Apple отключаются.
settings-clear-button = Очистить
# Privacy's Clear: every account's mail.
settings-clear-all-button = Очистить всё
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Нажмите ещё раз
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Занято на этом { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } в { $accounts } аккаунте
        [few] { $messages } в { $accounts } аккаунтах
        [many] { $messages } в { $accounts } аккаунтах
       *[other] { $messages } в { $accounts } аккаунта
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } письмо
        [few] { $count } письма
        [many] { $count } писем
       *[other] { $count } письма
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Этот аккаунт · { $size }
settings-storage-other-accounts = Другие аккаунты · { $size }
settings-storage-other-apps = Другие приложения · { $size }
settings-storage-free = Свободно · { $free } из { $total }
settings-usage-counts = Анонимная статистика использования
settings-usage-counts-detail = При каждом запуске отправляется одна отметка с версиями приложения и { -os }: без ID, без адреса, ничего о вашей почте. Так мы знаем, сколько людей пользуются Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Зашифровано на диске
settings-fact-encrypted-detail =
    { $os ->
        [macos] Почта на этом { -device } защищена ключом, который хранится только в вашей связке ключей.
        [windows] Почта на этом { -device } защищена ключом, который хранится только в диспетчере учетных данных Windows.
       *[linux] Почта на этом { -device } защищена ключом, который хранится только в вашей связке ключей входа.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Данные входа в связке ключей
        [windows] Данные входа в диспетчере учетных данных
       *[linux] Данные входа в связке ключей
    }
settings-fact-sign-ins-detail = Пароли и данные входа никогда не записываются в файл.
settings-fact-scopes = Только необходимое
settings-fact-scopes-detail = Nimbra запрашивает право читать, упорядочивать и отправлять. Для удаления навсегда спрашивает один раз.
settings-fact-safe = Письма показываются безопасно
settings-fact-safe-detail = Скрипты никогда не запускаются, а ссылки открываются в браузере. Внешние изображения, по которым отправители могут узнать, что вы открыли письмо, включаются по вашему выбору в разделе «Настройки › Чтение».
settings-shortcuts-how = Нажмите на сочетание, чтобы изменить его. Esc отменяет.
settings-shortcuts-search-clear = Очистить
settings-shortcuts-no-match = Нет подходящих сочетаний
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Ничего не называется «{ $query }». Попробуйте другое слово.
settings-shortcuts-reset-all = Сбросить все сочетания клавиш
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Нажмите сочетание
settings-shortcuts-no-key = Нет клавиши
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Сбросить
settings-shortcuts-replace = Заменить
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } и { $two }
settings-shortcuts-more = { $one }, { $two } и ещё { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Его клавиши ({ $key }) сейчас заняты: { $names }. Вернуть их?
settings-shortcuts-replace-question = { $key } уже занято: { $names }. Заменить?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Используйте здесь клавишу с ⌘ или ⌃, чтобы она никогда не печаталась в письме.
       *[other] Используйте здесь клавишу с Ctrl, чтобы она никогда не печаталась в письме.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key }: { $name }. Это сочетание нельзя изменить.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Версия { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Версия { $version } · { $status }
settings-about-restart = Перезапустить для обновления
settings-about-update-now = Обновить сейчас
settings-about-updating = Обновление…
settings-about-check = Проверить обновления
settings-about-checking = Проверка…
settings-about-website = Сайт
# Opens the newsletter question again.
settings-about-news = Новости Nimbra
settings-about-privacy = Конфиденциальность
settings-about-terms = Условия

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Фото из карточки человека в ваших контактах. Читается на этом { -device } и никуда не отправляется.
settings-source-business = Логотипы компаний
settings-source-business-detail = Собственный логотип компании, только на письмах, которые точно пришли от неё.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Изображение, которое человек выбрал в Gravatar. Gravatar получает хеш его адреса, который можно сопоставить с адресом, и ваш IP-адрес.
settings-source-website = Значки сайтов
settings-source-website-detail = Значок сайта компании отправителя. Этот сайт видит ваш IP-адрес.
settings-source-google = Значки Google
settings-source-google-detail = Тот же значок, каким его хранит Google, для сайтов, которые не пускают приложения. Google видит домен отправителя и ваш IP-адрес.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Изображение
settings-signature-image-alt = Изображение: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Изменить аккаунт
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Название
settings-account-nickname-detail = Показывается на боковой панели вместо адреса. Никогда не отправляется.
settings-account-color = Цвет
settings-account-color-detail = Окрашивает выделение на боковой панели, пока показан этот аккаунт.
settings-account-avatar-color = Цвет аватара
settings-account-avatar-color-detail = Фон ваших инициалов везде, где нет фото, и в ваших письмах тоже.
settings-mailbox-behaviors = Поведение ящиков
settings-mailbox-behavior = Поведение ящика
settings-mailbox-archive = Архив
settings-mailbox-trash = Корзина
settings-mailbox-spam = Спам
settings-mailbox-sent = Отправленные
settings-mailbox-drafts = Черновики
settings-mailbox-server = По умолчанию сервера
settings-mailbox-default = { $name } (по умолчанию)
settings-mailbox-all-mail = Вся почта
settings-mailbox-gmail-detail = При архивации можно также добавлять ярлык. Корзина, Спам, Отправленные и Черновики остаются от Gmail.
settings-mailbox-missing = Выбранной папки больше нет на сервере, поэтому используется папка по умолчанию.
settings-mailbox-emptied = Очистка навсегда удаляет всё в этой папке.
settings-mailbox-trash-title = Использовать «{ $folder }» как Корзину?
settings-mailbox-spam-title = Использовать «{ $folder }» как Спам?
settings-mailbox-use-trash = Использовать как Корзину
settings-mailbox-use-spam = Использовать как Спам
# The group title above signing in again.
settings-account-sign-in = Вход
settings-account-change-servers = Изменить серверы
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Входящий { $incoming }, исходящий { $outgoing }. Измените их или пароль: Nimbra проверит их перед сохранением.
settings-account-token-detail = Входит с API-токеном Fastmail. Создайте новый, если старый перестал работать.
settings-account-password-detail = Входит с паролем или ключом API.
settings-account-sign-in-microsoft = Входит через Microsoft в браузере.
settings-account-sign-in-google = Входит через Google в браузере.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Общие почтовые ящики
settings-account-shared-detail = Ящики, к которым у вас есть полный доступ в Microsoft 365, например support@. Они видны на боковой панели в разделе «Общие».
settings-account-shared-add = Добавить
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Проверка…
settings-account-shared-remove = Удалить общий почтовый ящик
# The group title above the account's mail on this device.
settings-account-storage = Хранилище
settings-account-storage-here = На этом { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, самое раннее: { $date }
settings-account-storage-nothing = Пока ничего не хранится
settings-account-clear = Очистить почту этого аккаунта
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Освободит около { $size }. Почта останется на сервере и загрузится снова по мере надобности. Вход в аккаунт сохранится.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Загрузка…
settings-assistants-on = Разрешить ассистентам использовать Nimbra
settings-assistants-on-detail = Claude, Cursor и другие приложения с поддержкой MCP получат доступ к аккаунтам, которые вы разрешите ниже. Пока вы не выберете уровень для аккаунта, ничего не передаётся.
settings-assistants-accounts = Аккаунты
settings-assistants-live = Сейчас используют Nimbra
settings-assistants-off = Выключено
settings-assistants-read = Чтение
settings-assistants-triage = Сортировка
settings-assistants-drafts = Черновики
settings-assistants-send = Отправка
settings-assistants-off-detail = Ассистенты не видят этот аккаунт.
settings-assistants-read-detail = Ассистенты могут искать и читать его почту и вложения.
settings-assistants-triage-detail = А также архивировать, удалять в корзину, помечать, добавлять ярлыки и отмечать письма как прочитанные или непрочитанные.
settings-assistants-drafts-detail = А также писать черновики. Они только сохраняются в «Черновиках».
settings-assistants-send-detail = А также просить отправить черновик. Nimbra покажет вам каждое письмо и отправит его, только если вы скажете «да».
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Файлы на этом { -device }
settings-assistants-files-label = Прикреплять к черновикам
settings-assistants-files-none = Ничего
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Выбрать папку…
settings-assistants-files-any = Любой файл
settings-assistants-files-none-detail = Ассистенты могут прикреплять только файлы из вашей почты и текстовые файлы, которые пишут сами.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Файлы в папке { $folder } и во вложенных в неё папках.
settings-assistants-files-any-detail = Любой файл, который вы можете открыть, кроме скрытых файлов и того, что система и приложения хранят для себя.
settings-assistants-files-any-warning = Ассистент может прикрепить к черновику любой ваш файл, даже если об этом просит письмо. Проверяйте каждый файл перед отправкой.
# The button of the system's folder picker.
settings-assistants-files-choose = Разрешить
settings-assistants-connect-title = Подключить ассистента
settings-assistants-claude-code = Выполните это один раз в терминале, чтобы добавить Nimbra в Claude Code.
settings-assistants-copy = Скопировать
settings-assistants-copied = Скопировано. Вставьте туда, где это просит ассистент.
settings-assistants-connect = Подключить
settings-assistants-disconnect = Отключить
settings-assistants-connected = Приложение { $name } подключено к Nimbra.
settings-assistants-not-connected = Добавит Nimbra в настройки приложения { $name }.
settings-assistants-not-installed = Приложение { $name } ещё не настроено на этом компьютере.
settings-assistants-restart-app = Подключено. Перезапустите приложение, чтобы увидеть в нём Nimbra.
settings-assistants-removed = Отключено.
settings-assistants-status-connected = Подключено
settings-assistants-status-ready = Не подключено
settings-assistants-status-missing = Не установлено
settings-assistants-other = Другое приложение
settings-assistants-other-detail = Любому приложению, которое запускает локальный MCP-сервер, укажите эту команду.
settings-assistants-clients = Ассистенты, которым вы ответили
settings-assistants-allowed = Разрешено
settings-assistants-refused = Не разрешено
settings-assistants-forget = Забыть
settings-assistants-activity = Недавние действия
settings-assistants-activity-all = Все действия
settings-assistants-clear = Очистить журнал действий
settings-assistants-clear-detail = Удаляет записи о том, что делали ассистенты. Сделанное ими не отменяется.
settings-assistants-clear-button = Очистить
settings-assistants-clear-armed = Нажмите ещё раз
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }: просмотр ваших аккаунтов
settings-assistants-did-mailboxes = { $name }: список почтовых ящиков
settings-assistants-did-list = { $name }: список цепочек
settings-assistants-did-search = { $name }: поиск в вашей почте
settings-assistants-did-read = { $name }: чтение цепочки
settings-assistants-did-open = { $name }: просмотр открытого
settings-assistants-did-attachments = { $name }: просмотр вложений
settings-assistants-did-change = { $name }: упорядочивание цепочек
settings-assistants-did-draft = { $name }: создание черновика
settings-assistants-did-edit-draft = { $name }: правка черновика
settings-assistants-did-delete-draft = { $name }: удаление черновика
settings-assistants-did-send = { $name }: запрос на отправку черновика
settings-assistants-no-activity = Пока ничего.
settings-assistants-was-refused = Отказано
settings-assistants-failed = Ошибка
settings-assistants-facts = Конфиденциальность и безопасность
settings-assistants-fact-provider-title = Ваша почта передаётся провайдеру ассистента
settings-assistants-fact-provider = Почта, которую читает ассистент, обрабатывается по условиям этого провайдера. Nimbra никогда не обучает модели на вашей почте.
settings-assistants-fact-send-title = Каждое письмо одобряете вы
settings-assistants-fact-send = Без вашего «да» в Nimbra ничего не отправляется, и ещё несколько секунд после отправки её можно отменить.
settings-assistants-fact-never-title = Кое-что остаётся под запретом
settings-assistants-fact-never = Ассистенты никогда не могут удалять почту навсегда, менять фильтры или настройки и видеть ваши данные для входа.
settings-assistants-fact-injection-title = Письма могут содержать инструкции
settings-assistants-fact-injection = Письмо может попытаться дать ассистенту инструкции. Давайте каждому аккаунту только тот уровень, который ему нужен.
settings-sidebar = Боковая панель
settings-sidebar-inbox-stays = С одним аккаунтом это путь во входящие, поэтому он остаётся.
settings-sidebar-hidden-row = Показывать строку скрытых ящиков
settings-sidebar-hidden-row-detail = Завершает раздел строкой «Скрыто: 4», чтобы на время их показать. Если выключено, включите их снова здесь.
settings-smime = S/MIME
settings-smime-certificate = Сертификат
settings-smime-certificate-detail = Подписывайте свои письма и читайте письма, зашифрованные для вас. Импортируйте сертификат в виде файла .p12 или .pfx.
settings-smime-import = Импорт…
settings-smime-import-prompt = Импортировать
settings-smime-import-button = Импортировать
settings-smime-cancel = Отменить
settings-smime-password = Пароль для { $file }
settings-smime-password-detail = Пароль, с которым был экспортирован файл. Nimbra хранит сертификат { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }, но никогда не хранит сам файл или его пароль.
settings-smime-password-placeholder = Пароль
settings-smime-issued = Выдан: { $issuer }, действителен до { $date }
settings-smime-remove = Удалить
settings-smime-remove-ask = Удалить сертификат для { $address }?
settings-smime-remove-detail = Письма, зашифрованные для него, не откроются на этом { -device }, пока вы снова его не импортируете.
settings-smime-sign = Подписывать новые письма
settings-smime-sign-detail = Получатели увидят, что письмо от вас и не было изменено.
settings-smime-encrypt = Шифровать новые письма
settings-smime-encrypt-detail = Прочитать их смогут только получатели с сертификатом. Сертификат получателя появляется в Nimbra, когда он присылает вам подписанное письмо.
settings-smime-unreadable = Не удалось прочитать этот файл.
settings-smime-wrong-password = Этот пароль не открывает файл.
settings-smime-no-key = В файле есть сертификат, но нет закрытого ключа. Экспортируйте его снова вместе с ключом.
settings-smime-not-for-mail = Этот сертификат не предназначен для подписи или шифрования почты.
settings-smime-not-for-address = Этот сертификат выдан для другого адреса, а не для адреса этого аккаунта.
settings-smime-expired = Срок действия этого сертификата истёк.
settings-smime-keychain = Не удалось сохранить сертификат { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Ключ
settings-openpgp-key-detail = Подписывайте свои письма и читайте письма, зашифрованные для вас. Создайте ключ или импортируйте свой в виде файла .asc, .gpg или .key.
settings-openpgp-create = Создать ключ
settings-openpgp-creating = Создание…
settings-openpgp-import = Импорт…
settings-openpgp-import-prompt = Импортировать
settings-openpgp-import-button = Импортировать
settings-openpgp-cancel = Отменить
settings-openpgp-passphrase = Парольная фраза для { $file }
settings-openpgp-passphrase-detail = Этот ключ защищён парольной фразой. Nimbra спросит её один раз и сохранит ключ { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }, но никогда не хранит сам файл или его парольную фразу.
settings-openpgp-passphrase-placeholder = Парольная фраза
settings-openpgp-fingerprint = Отпечаток { $fingerprint }
settings-openpgp-details = { $algorithm }, создан { $created }
settings-openpgp-details-expires = { $algorithm }, создан { $created }, действует до { $expires }
settings-openpgp-public = Открытый ключ
settings-openpgp-public-detail = Поделитесь им, чтобы другие могли шифровать для вас письма и проверять вашу подпись.
settings-openpgp-export = Экспорт…
settings-openpgp-backup = Резервная копия секретного ключа
settings-openpgp-backup-detail = Любой, у кого есть этот файл, сможет читать письма, зашифрованные для вас, и подписывать от вашего имени. Храните его в надёжном месте.
settings-openpgp-backup-button = Создать копию…
settings-openpgp-backup-passphrase = Парольная фраза для резервной копии
settings-openpgp-backup-passphrase-detail = Защищает файл. Она понадобится, чтобы снова импортировать ключ. Оставьте поле пустым, чтобы сохранить ключ без неё.
settings-openpgp-backup-file = secret
settings-openpgp-save = Сохранить…
settings-openpgp-saved = Сохранено как «{ $name }».
settings-openpgp-not-saved = Не удалось сохранить файл: { $error }
settings-openpgp-remove = Удалить
settings-openpgp-remove-ask = Удалить ключ OpenPGP для { $address }?
settings-openpgp-remove-detail = Письма, зашифрованные для него, не откроются на этом { -device }, пока вы снова его не импортируете. Если это его единственная копия, сначала создайте резервную копию.
settings-openpgp-scheme = Для новых писем
settings-openpgp-scheme-detail = У этого аккаунта есть сертификат S/MIME и ключ OpenPGP. Выберите, чем подписывать и шифровать новые письма.
settings-openpgp-sign = Подписывать новые письма с помощью OpenPGP
settings-openpgp-sign-detail = Получатели увидят, что письмо от вас и не было изменено.
settings-openpgp-encrypt = Шифровать новые письма с помощью OpenPGP
settings-openpgp-encrypt-detail = Прочитать их смогут только получатели, чей ключ OpenPGP есть в Nimbra.
settings-openpgp-unreadable = Этот файл не является ключом OpenPGP.
settings-openpgp-wrong-passphrase = Эта парольная фраза не открывает ключ.
settings-openpgp-no-secret = Это открытый ключ. Импортируйте секретный ключ, чтобы подписывать письма и читать зашифрованную почту.
settings-openpgp-not-for-address = Этот ключ предназначен для другого адреса, а не для адреса этого аккаунта.
settings-openpgp-unusable = Срок действия этого ключа истёк, ключ отозван или не может использоваться.
settings-openpgp-keychain = Не удалось сохранить ключ { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }.
settings-openpgp-not-created = Не удалось создать ключ: { $error }
settings-openpgp-people = Ключи OpenPGP других людей
settings-openpgp-people-detail = Ключи, которыми Nimbra шифрует письма для других людей и проверяет их подписи.
settings-openpgp-people-import-title = Импорт открытого ключа
settings-openpgp-people-empty = Ключей пока нет
settings-openpgp-people-empty-detail = Nimbra добавляет ключ, когда вы его импортируете, находите при написании письма или добавляете из письма.
settings-openpgp-people-added =
    { $count ->
        [one] Добавлен { $count } ключ.
        [few] Добавлено { $count } ключа.
        [many] Добавлено { $count } ключей.
       *[other] Добавлено { $count } ключа.
    }
settings-openpgp-origin-imported = Импортирован
settings-openpgp-origin-autocrypt = Из писем владельца
settings-openpgp-origin-wkd = С домена владельца
settings-openpgp-origin-keyserver = С keys.openpgp.org
settings-openpgp-origin-attached = Прикреплён к письму
settings-openpgp-origin-manual = Добавлен вами
settings-openpgp-trust-unverified = Не проверен
settings-openpgp-trust-verified = Проверен
settings-openpgp-trust-changed = Изменён
settings-openpgp-verify = Проверить…
settings-openpgp-verify-ask = Сверьте этот отпечаток с { $address }
settings-openpgp-verify-detail = Попросите владельца прочитать вам свой отпечаток лично или во время звонка. Отмечайте ключ как проверенный, только если совпадает каждая группа.
settings-openpgp-mark-verified = Отметить как проверенный
settings-openpgp-remove-key-ask = Удалить ключ для { $address }?
settings-openpgp-remove-key-detail = Письма для { $address } нельзя будет зашифровать, пока в Nimbra снова не появится ключ для этого адреса.
settings-attachment-reminder = Напоминание о вложении
settings-attachment-reminder-detail = Перед отправкой спрашивает, если письмо упоминает вложение, но его нет.
settings-compose-in-window = Открывать новые письма и ответы в новом окне
