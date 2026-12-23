# Settings › General

settings-language = Мова
settings-language-detail = Меню, параметри й сповіщення. «Системна» використовує мову, задану на вашому { -device }.
settings-language-system = Системна

# The sections, in the sidebar and as each page's title.
settings-tab-general = Загальні
settings-tab-accounts = Облікові записи
settings-tab-appearance = Оформлення
settings-tab-reading = Читання
settings-tab-composing = Написання
settings-tab-notifications = Сповіщення
settings-tab-privacy = Приватність і безпека
settings-tab-assistants = Асистенти MCP
settings-tab-shortcuts = Скорочення
settings-tab-about = Про програму
settings-tab-diagnostics = Діагностика
settings-sections-a11y = Розділи параметрів

settings-cancel = Скасувати

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Без назви
settings-address-name-placeholder = Тарас Шевченко
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = Ім’я
settings-search = Пошук параметрів
settings-shortcuts-search = Пошук скорочень

# Settings search results.
settings-search-empty = Немає відповідних параметрів

# Settings › Diagnostics

settings-diagnostics-detail = Звіт про роботу Nimbra, який допоможе з проблемою, наприклад, коли обліковий запис не завершує завантаження. Він створюється на цьому комп’ютері й нікуди не йде, доки ви його не надішлете чи не скопіюєте. Адреси, паролі й дані входу приховано, вашої пошти в ньому немає.
settings-diagnostics-making = Створення звіту…
settings-diagnostics-email = Надіслати в підтримку
# { $address } is support's email address.
settings-diagnostics-emailed = У головному вікні відкрито лист на { $address } зі звітом у вкладенні. Опишіть, що сталося, і надішліть його.
settings-diagnostics-copy = Копіювати
settings-diagnostics-copied = Скопійовано. Вставте його в лист на { $address } або у звіт на GitHub.
settings-diagnostics-log = Показати файл журналу
settings-diagnostics-refresh = Оновити
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Звіт про роботу Nimbra, який допоможе з проблемою, наприклад, коли обліковий запис не завершує завантаження. Він створюється на цьому комп’ютері й нікуди не йде, доки ви його не надішлете чи не скопіюєте.
settings-diagnostics-private = Адреси, паролі й дані входу приховано, вашої пошти в ньому немає.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Звіт створено
settings-diagnostics-mailbox = Показана скринька
settings-diagnostics-state-sample = Приклад пошти
settings-diagnostics-state-signed-out = Вихід виконано
settings-diagnostics-state-signing-in = Вхід
settings-diagnostics-state-loading = Завантаження
settings-diagnostics-state-loaded = Завантажено
settings-diagnostics-state-failed = Помилка
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Очікування сервера, { $count } спроба
        [few] Очікування сервера, { $count } спроби
        [many] Очікування сервера, { $count } спроб
       *[other] Очікування сервера, { $count } спроби
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Облікових записів ще немає
settings-diagnostics-shown = Показано
settings-diagnostics-all-kept = Усе збережено
settings-diagnostics-downloading = Завантаження
settings-diagnostics-paused = Призупинено
settings-diagnostics-stopped = Зупинено
settings-diagnostics-not-started = Не розпочато
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } розмова
        [few] { $count } розмови
        [many] { $count } розмов
       *[other] { $count } розмови
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = з { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Остання помилка: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Чекає на надсилання
settings-diagnostics-changes =
    { $n ->
        [one] { $count } зміна
        [few] { $count } зміни
        [many] { $count } змін
       *[other] { $count } зміни
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Зупинено { $count } раз поспіль
        [few] Зупинено { $count } рази поспіль
        [many] Зупинено { $count } разів поспіль
       *[other] Зупинено { $count } рази поспіль
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Остання спроба: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Журнал
settings-diagnostics-lines =
    { $n ->
        [one] { $count } рядок
        [few] { $count } рядки
        [many] { $count } рядків
       *[other] { $count } рядка
    }
settings-diagnostics-no-log = У цій системі немає журналу.
settings-diagnostics-log-empty = Журнал порожній.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Переносити рядки
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Очистити журнал
settings-diagnostics-clear-title = Очистити журнал?
settings-diagnostics-clear-detail = Журнал Nimbra на цьому комп’ютері буде очищено, нові рядки почнуться з цієї миті. Цю дію не можна скасувати.
settings-diagnostics-clear-confirm = Очистити
settings-diagnostics-clear-failed = Не вдалося очистити журнал.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Заблоковані відправники
settings-blocked-what = Їхні листи потрапляють одразу до мітки «Заблоковані», позначені прочитаними, і ніколи не надсилають сповіщень.
settings-blocked-how = Щоб когось заблокувати, відкрийте його лист і виберіть «Заблокувати» в меню ⋯ цього листа.
settings-blocked-none = Нікого не заблоковано
settings-blocked-unblock = Розблокувати
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Немає

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS не зробила Nimbra поштовою програмою за замовчуванням. Спробуйте ще раз за мить.
        [windows] Windows не зробила Nimbra поштовою програмою за замовчуванням. Спробуйте ще раз за мить.
       *[linux] Ваша система не зробила Nimbra поштовою програмою за замовчуванням. Спробуйте ще раз за мить.
    }

# The dialog before removing an account.
settings-sign-out = Вийти
# { $email } is the account's address.
settings-sign-out-title = Вийти з { $email }?
settings-sign-out-detail = Nimbra вийде з нього й видалить його пошту з цього { -device }. Його пошта на сервері та ваші інші облікові записи залишаться як є.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Вимкнути обліковий запис
settings-account-turn-on = Увімкнути обліковий запис
# The switch's tip when the account is the only one on.
settings-account-last-on = Принаймні один обліковий запис лишається ввімкненим

# Settings › General

settings-login = Відкривати Nimbra під час входу
settings-check-every = Перевіряти нову пошту
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } с
settings-minutes = { $n } хв
settings-save-to = Зберігати вкладення в
settings-save-downloads = Завантаження
# The choice that picks a folder (before one is picked).
settings-save-other = Інша…
settings-save-ask = Щоразу питати
# The button of the system's folder picker.
settings-save-choose = Вибрати
# { $folder } is the folder's name.
settings-save-ask-detail = Питає для кожного файлу, починаючи з «{ $folder }».
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Показувати Nimbra на смузі меню
       *[other] Залишати Nimbra в області сповіщень
    }
settings-tray-detail =
    { $os ->
        [macos] Відкривайте Nimbra, перевіряйте пошту або виходьте з неї через значок на смузі меню.
       *[other] Після закриття вікна Nimbra працює далі в області сповіщень, перевіряє пошту й надсилає сповіщення. Вийти з неї можна через меню значка.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = На вашому робочому столі немає області сповіщень, де могла б залишитися Nimbra, тому після закриття вікна Nimbra закривається.
settings-auto-update = Оновлювати автоматично
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Кожні кілька годин перевіряє нову версію на nimbra.me, завантажує її у фоні й пропонує перезапустити. Перевірка не надсилає нічого, крім самого запиту.
        [windows] Кожні кілька годин перевіряє нову версію серед випусків Nimbra на GitHub, завантажує її у фоні й пропонує перезапустити. Перевірка не надсилає нічого, крім самого запиту.
       *[linux] Кожні кілька годин перевіряє нову версію на nimbra.me і пропонує її. Ваша система встановлює її з джерела пакетів Nimbra, після чого ви перезапускаєте. Перевірка не надсилає нічого, крім самого запиту.
    }
settings-mail-app = Поштова програма за замовчуванням
settings-mail-app-make-default = Зробити основною
settings-mail-app-windows = Відкриває «Настройки» Windows, де можна вибрати Nimbra для ел. пошти.

# Settings › Accounts

settings-account-add = Додати обліковий запис
settings-no-account = Облікових записів ще немає
settings-drag-to-reorder = Перетягніть, щоб змінити порядок
# Tooltips of an account's photo.
settings-account-choose-picture = Вибрати зображення
settings-account-remove-picture = Вилучити зображення
settings-account-sign-in-again = Увійти знову
settings-account-sign-in-again-tip = Увійти з новим паролем або ключем API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Новий токен
settings-account-new-token-tip = Увійти з новим токеном API
settings-account-photo-sign-in-tip = Щоб показати ваше фото Microsoft
settings-account-photo-microsoft = Показувати ваше фото Microsoft
settings-account-photo-microsoft-detail = Натисніть «Увійти знову» вище, щоб Microsoft надав його. Доти можна вибрати власне зображення.
settings-account-photo-google = Показувати ваше фото Google
settings-account-photo-google-detail = Один раз дозвольте доступ до основного профілю в браузері з цим самим обліковим записом.
settings-account-photo-allow = Дозволити
settings-account-photo-letter = Літера замість вашого фото?
settings-account-photo-letter-detail = Google дає це зображення кожній програмі. Для вашого власного потрібно ввімкнути People API у проєкті Google Cloud від Nimbra.
settings-account-photo-check-again = Перевірити знову
settings-account-photo-none = Google не має фото для цього облікового запису
settings-account-photo-none-detail = Якщо ви його встановили, можливо, адміністратор Workspace приховує його від програм.

# Settings › Appearance

settings-theme = Тема
settings-theme-system = Системна
settings-theme-light = Світла
settings-theme-dark = Темна
settings-colors = Кольори
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Моно
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Меридіан
settings-colors-custom = Власні
settings-custom-start = Почати з
settings-custom-start-detail = Копіює світлі й темні кольори набору, щоб змінити їх далі
settings-custom-start-pick = Вибрати…
settings-custom-editing = Редагування
settings-custom-editing-detail = Світла й темна теми мають власні кольори
settings-custom-background = Тло
settings-custom-text = Текст
settings-custom-sidebar = Бічна панель
settings-custom-sidebar-text = Текст бічної панелі
settings-custom-icons = Значки бічної панелі
settings-custom-icons-detail = Теки й мітки кожна своїм кольором або всі кольором тексту бічної панелі
settings-custom-icons-color = Різнокольорові
settings-custom-icons-plain = Один колір
settings-custom-accent = Акцент
settings-custom-gradient-end = Кінець градієнта
settings-custom-alert = Видалення й сповіщення
settings-custom-star = Зірочки й нагадування
settings-custom-done = Готово
settings-custom-hex-detail = Колір у hex або один із цих
settings-custom-low-contrast = Частина тексту може погано читатися на своєму тлі
settings-custom-send = Надіслати
settings-interface-size = Розмір інтерфейсу
settings-interface-size-detail = Усе у вікнах Nimbra ({ -alt }{ -mod }+ і { -alt }{ -mod }−)
settings-follow-text-size = Дотримуватися розміру тексту системи
settings-follow-text-size-detail = Розмір інтерфейсу зростає разом із розміром тексту з налаштувань доступності системи
settings-text-size = Розмір тексту листів
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Текст ваших листів: { $size } ({ -mod }+ і { -mod }−)
settings-contrast = Контраст
settings-contrast-detail = Підвищений малює текст і краї чіткіше. Системний дотримується налаштувань доступності системи.
settings-contrast-system = Системний
settings-contrast-increased = Підвищений
settings-scrollbars = Показувати смуги прокрутки
settings-scrollbars-detail = Смуга біля кожного списку й листа, що прокручується: видно, де ви, і її можна перетягувати.
settings-app-icon = Іконка програми
settings-inbox-type = Тип вхідних
settings-inbox-default = Стандартний
settings-inbox-starred-first = Спершу із зірочкою
settings-reading-pane = Панель читання
settings-pane-right = Праворуч від списку
settings-pane-no-split = Без поділу
settings-density = Щільність
settings-density-default = Стандартна
settings-density-comfortable = Простора
settings-density-compact = Компактна
settings-separation = Між листами
settings-separation-none = Нічого
settings-separation-lines = Лінії
settings-separation-stripes = Смуги
settings-subject-own-line = Тема в окремому рядку
settings-subject-own-line-detail = У списку листів початок листа показується під темою.
settings-two-line-preview = Попередній перегляд у два рядки
settings-two-line-preview-detail = Під темою початок листа займає два рядки у висоту одного.
settings-unread-stand-out = Виділяти непрочитані листи
settings-unread-stand-out-detail = Непрочитані листи жирним, прочитані приглушено.
settings-account-colors = Кольори облікових записів
settings-account-colors-detail = У списку кількох облікових записів, як-от «Усі вхідні», вузька смуга ліворуч від кожного листа показує колір його облікового запису.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Сонце й місяць
settings-inbox-zero-classic = Класичний
settings-row-buttons = Кнопки біля розмови, не більше чотирьох
settings-row-button-done = Позначити як готове
settings-row-button-snooze = Відкласти
settings-row-button-remind = Нагадати, якщо немає відповіді
settings-row-button-read = Позначити як прочитане чи непрочитане
settings-row-button-star = Позначити зірочкою
settings-row-button-trash = Перемістити в кошик
settings-row-button-spam = Повідомити про спам
settings-newest-first = Спершу найновіший лист
settings-newest-first-detail = Розмови відкриваються з останнім листом угорі.
settings-conversations = Групувати листи в розмови
settings-conversations-detail = Відповіді стоять разом в одному рядку. Якщо вимкнено, список показує кожен лист окремо.
settings-pictures = Зображення профілів

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Малий
settings-text-size-default = Стандартний
settings-text-size-medium = Середній
settings-text-size-large = Великий
settings-text-size-extra-large = Дуже великий
settings-text-size-huge = Величезний
settings-text-size-largest = Найбільший
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Розмір тексту: { $size }
settings-text-size-back-to-default = Повернути стандартний

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Автоматично
settings-app-icon-nimbra-light = Nimbra світла
settings-app-icon-nimbra-dark = Nimbra темна
settings-app-icon-daybreak = Світанок
settings-app-icon-borealis = Сяйво
settings-app-icon-ember = Жар
settings-app-icon-tide = Приплив
settings-app-icon-graphite = Графіт
settings-app-icon-paper = Папір
settings-app-icon-full-moon = Повня
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Сакура
settings-app-icon-spectrum = Спектр
settings-app-icon-luxe = Люкс
settings-app-icon-blue-moon = Блакитний місяць
settings-app-icon-lunar-tide = Місячний приплив
settings-app-icon-starlight = Світло зірок
settings-app-icon-detail = Показується { -dock }, навіть коли Nimbra закрита.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Контакти
settings-apple-contacts = Контакти Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Спробувати ще раз
settings-contacts-allow = Дозволити доступ
settings-contacts-open-settings = Відкрити Системні параметри
settings-encrypted-dns = Зашифрований DNS
settings-encrypted-dns-detail = Пошук зображень іде до 1.1.1.1 через HTTPS.

# Settings › Reading

settings-mark-read = Позначати прочитаним
settings-mark-read-opened = Під час відкриття
settings-mark-read-after =
    { $n ->
        [one] Через { $n } секунду
        [few] Через { $n } секунди
        [many] Через { $n } секунд
       *[other] Через { $n } секунди
    }
settings-mark-read-manually = Вручну
settings-space-next-unread = Пробіл відкриває наступне непрочитане
settings-space-next-unread-detail = У кінці листа пробіл переходить до наступної непрочитаної розмови.
settings-original = Показувати оригінальне форматування
settings-original-detail = Натисніть ⇧V, щоб перемкнути один лист.
settings-images = Завантажувати віддалені зображення
settings-images-detail = Зображення можуть повідомити відправникам, що ви відкрили їхній лист.
settings-images-from = Завжди завантажувати зображення від
settings-images-from-what = Їхні зовнішні зображення завантажуються, навіть коли зображення вимкнено, якщо лист підтверджує, що він від них.
settings-images-from-how = Щоб додати відправника або домен, виберіть «Завжди від» під «Завантажити зображення» в одному з їхніх листів.
settings-images-from-none = Поки нікого
settings-images-from-remove = Вилучити
settings-reader-images = Показувати зображення в режимі читача
settings-reader-images-detail = Вимкніть, щоб ніщо не відволікало від тексту. Зображення листа все одно можна показати.
settings-dark-emails = Затемнювати листи в темній темі
settings-dark-emails-detail = Зображення зберігають свої кольори.

# Settings › Composing

settings-undo-send = Скасування надсилання
settings-undo-send-off = Вимк.
settings-quote = Додавати оригінал у відповіді
settings-done-after-answer = Позначати як готове після відповіді чи пересилання
settings-done-after-answer-detail = Щойно лист надіслано, розмова залишає «Вхідні», як після «Готово».
settings-send-from = Надсилати нові листи з
settings-send-from-detail = Використовується в «Усіх вхідних» і для посилань з інших програм. В окремому обліковому записі використовується його власна адреса.

# Settings › Composing › Addresses

settings-addresses = Адреси
settings-addresses-no-account = Додайте обліковий запис, щоб надсилати з інших його адрес.
settings-addresses-account = Обліковий запис
settings-addresses-account-gmail = Адреси, з яких цей обліковий запис може надсилати, як їх перелічує Gmail.
settings-addresses-account-jmap = Адреси, з яких цей обліковий запис може надсилати, як їх перелічує сервер, і ті, що ви додали.
settings-addresses-account-other = Інші адреси, з яких надсилає цей обліковий запис. Відповідь іде з тієї, на яку надійшов лист.
settings-addresses-name = Ваше ім’я
settings-addresses-name-detail = Листи з цієї адреси надсилаються з ним, як-от «Тарас Шевченко <taras@shevchenko.com>». Залиште порожнім, щоб надсилати лише адресу.
settings-always-bcc = Завжди прихована копія
settings-always-bcc-detail = Кожен лист з цього облікового запису, разом із відповідями й пересиланнями, іде на ці адреси прихованою копією. Розділяйте їх комами. Прибрати адресу з листа можна в полі «Прихована копія».
# { $address } is where replies go.
settings-addresses-reply-to = Відповіді йдуть на { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = З Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Через { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = З { $server }
settings-addresses-gmail-default = Нові листи починаються з неї, як у Gmail.
settings-addresses-remove = Вилучити адресу
settings-addresses-unaligned = Gmail надсилає з неї через власні сервери, тож деякі одержувачі можуть вважати такі листи спамом. У Gmail надсилайте через власний SMTP-сервер адреси або додайте Gmail до SPF і DKIM її домену.
settings-addresses-add-gmail = Додати адресу
settings-addresses-add-gmail-detail = Gmail спершу перевіряє, що вона ваша. Nimbra підхопить її, коли вона буде готова.
settings-addresses-open-gmail = Відкрити налаштування Gmail
settings-addresses-add = Додати
# Under the card of addresses.
settings-addresses-caption-gmail = Ці адреси беруться з розділу «Надсилати листи як» у Gmail і синхронізуються з ним. Gmail надсилає з адреси лише після її підтвердження там.
settings-addresses-caption-jmap = Спершу додайте адресу як ідентичність у налаштуваннях провайдера. Nimbra підхопить її, коли вона буде готова, а з введеної вручну адреси надсилатиме лише тоді, коли її охоплює ідентичність.
settings-addresses-caption-other = Спершу налаштуйте адресу у свого поштового провайдера. Nimbra надсилає з неї через сервер цього облікового запису, а сервер, який її не знає, може відхилити лист або надіслати його з вашої власної адреси.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Це не адреса електронної пошти.
settings-addresses-own-address = Це власна адреса облікового запису.
settings-addresses-already-there = Ця адреса вже є.

# Settings › Composing › Signatures

settings-signatures = Підписи
settings-signatures-by-address = Підписи за адресами
settings-signature-gmail-own = Gmail має підпис для цієї адреси. Використайте його як стандартний для облікового запису.
settings-signature-use-gmail = Взяти з Gmail
settings-signature-use-gmail-tip = Додає підпис, який Gmail має для цієї адреси
settings-signature-account-default = Стандартний для облікового запису
settings-signature-none = Без підпису
settings-signatures-no-account = Додайте обліковий запис, щоб створити для нього підписи.
settings-signatures-account = Кожен обліковий запис має свої підписи, а також спільні для всіх.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Найбільша кількість підписів для облікового запису: { $n }.
settings-signature-new = Новий підпис
settings-signature-sent-with = Надіслано з Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Стандартний
settings-signature-make-default = Зробити стандартним
settings-signature-none-detail-empty = Листи з цього облікового запису не мають підпису. Створіть його кнопкою «Новий підпис».
settings-signature-none-detail = Листи з цього облікового запису починаються без підпису. Виберіть його в редакторі, коли знадобиться.
settings-signature-shared = Використовувати в усіх облікових записах
settings-signature-shared-detail = Той самий підпис в усіх ваших облікових записах. Зміна тут з’явиться в кожному.
# Over the signature's name field (shown in capitals).
settings-signature-name = Назва
settings-signature-delete = Видалити підпис
# The editor's three forms.
settings-signature-text = Текст
settings-signature-html = HTML
settings-signature-preview = Перегляд
settings-signature-mode-a11y = Формат підпису
settings-signature-text-hint = Форматується як лист: { -mod }B, { -mod }I, { -mod }U і { -mod }K для посилань.
settings-signature-html-hint = Скрипти, форми й небезпечні посилання вилучаються під час збереження.
settings-signature-preview-hint = Зображення зберігаються на цьому { -device }.
settings-signature-refresh-images = Оновити зображення
settings-signature-ai-tip = Створити з допомогою з текстом
settings-signature-ai-placeholder = Опишіть підпис: ім’я, посада, телефон, посилання…
settings-signature-ai-change = Попросіть змінити: менший, посилання, дві колонки…
settings-signature-ai-hint = Скажіть, що в ньому має бути: ім’я, посада, компанія, телефон, сайт і кольори. Для логотипа вкажіть його адресу https://. Кожна відповідь замінює підпис, а «Скасувати» повертає попередній.
settings-signature-ai-go = Створити
settings-signature-ai-stop = Зупинити
settings-signature-ai-writing = Пишу ваш підпис…
settings-signature-ai-notice = Ваше прохання і поточний підпис буде надіслано до { $provider } на його умовах. Це спитають лише один раз.
settings-signature-ai-undo = Скасувати
settings-signature-ai-undo-tip = Повернути підпис, яким він був до змін помічника
settings-signature-html-only = Цей підпис містить HTML, який текстовий редактор не може зберегти. Редагуйте його в HTML.
settings-signature-edit-html = Редагувати в HTML
settings-signature-empty = Цей підпис порожній.
settings-signature-placeholder = Напишіть свій підпис…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Зображення
settings-signature-picture-detail = Логотип або фото: PNG, JPEG, GIF чи WebP. Воно вбудовується в кожен лист, а не додається вкладенням. Воно вставляється в місце курсора: перетягніть, щоб перемістити, або клацніть, щоб змінити розмір.
settings-signature-picture-add = Додати зображення…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Додавання…
# The Open dialog's button.
settings-signature-picture-prompt = Вибрати
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Не вдалося прочитати файл.
settings-signature-picture-too-large = Цей файл більший за 10 МБ. Виберіть менший.
settings-signature-picture-not-picture = Nimbra не може використати цей файл. Виберіть зображення PNG, JPEG, GIF чи WebP.
settings-signature-picture-too-detailed = Це зображення надто деталізоване для підпису. Найкраще підійде простіший логотип.
settings-signature-picture-not-saved = Не вдалося зберегти зображення на цьому { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Видалити «{ $name }»?
settings-signature-delete-shared = Він спільний, тож його втратить кожен обліковий запис. Уже надіслані листи й чернетки збережуть його як є.
settings-signature-delete-detail = Нові листи більше не зможуть його використовувати. Уже надіслані листи й чернетки збережуть його як є.
settings-signature-delete-confirm = Видалити

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Клавіші як у
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [1] Одне змінено порівняно з { $preset }
        [one] { $n } змінено порівняно з { $preset }
        [few] { $n } змінено порівняно з { $preset }
        [many] { $n } змінено порівняно з { $preset }
       *[other] { $n } змінено порівняно з { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Скинути всі скорочення?
settings-shortcuts-reset-confirm = Скинути
settings-shortcuts-reset-own =
    { $n ->
        [1] Змінене вами скорочення повернеться до власних клавіш.
        [one] { $n } змінене вами скорочення повернеться до власних клавіш.
        [few] { $n } змінені вами скорочення повернуться до власних клавіш.
        [many] { $n } змінених вами скорочень повернуться до власних клавіш.
       *[other] { $n } зміненого вами скорочення повернуться до власних клавіш.
    }
settings-shortcuts-reset-to =
    { $n ->
        [1] Змінене вами скорочення повернеться до клавіш { $preset }.
        [one] { $n } змінене вами скорочення повернеться до клавіш { $preset }.
        [few] { $n } змінені вами скорочення повернуться до клавіш { $preset }.
        [many] { $n } змінених вами скорочень повернуться до клавіш { $preset }.
       *[other] { $n } зміненого вами скорочення повернуться до клавіш { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Використати скорочення { $preset }?
settings-shortcuts-preset-confirm = Використати { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [1] Змінене вами скорочення теж отримає клавіші { $preset }.
        [one] { $n } змінене вами скорочення теж отримає клавіші { $preset }.
        [few] { $n } змінені вами скорочення теж отримають клавіші { $preset }.
        [many] { $n } змінених вами скорочень теж отримають клавіші { $preset }.
       *[other] { $n } зміненого вами скорочення теж отримають клавіші { $preset }.
    }

# Settings › Notifications

settings-notify = Сповіщати про нову пошту
settings-mute-new-mail = Вимкнути сповіщення про нові листи
settings-mute-spaces = Простори без звуку
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Вимкнено для Nimbra { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Надіслати тест
settings-notification-testing = Очікування системи…
settings-notification-failed = Не вдалося надіслати сповіщення. Перевірте системні параметри.
settings-guide-ask = Дозволити сповіщення про нову пошту
settings-guide-ask-detail = { -device } запитає, чи може Nimbra надсилати вам сповіщення.
settings-guide-allow = Запросити дозвіл
settings-guide-prompt = Очікування дозволу
settings-guide-prompt-detail = Виберіть «Дозволити» в запиті { -os }.
settings-guide-checking = Перевірка параметрів сповіщень…
settings-guide-bundle = Відкрийте Nimbra.app, щоб налаштувати сповіщення.
settings-guide-unavailable = Не вдалося відкрити параметри сповіщень
settings-guide-manual = Відкрийте Системні параметри › Сповіщення › Nimbra, потім поверніться сюди.
settings-guide-blocked = Сповіщення Nimbra вимкнено на цьому пристрої ({ -device })
settings-guide-still-blocked = Сповіщення досі вимкнено в Системних параметрах
settings-guide-still-quiet = Банери досі вимкнено в Системних параметрах
settings-guide-allow-detail = У Системних параметрах › Сповіщення › Nimbra увімкніть «Дозволити сповіщення». Поверніться сюди, щоб перевірити.
settings-guide-quiet = Банери вимкнено
settings-guide-banner-detail = У Системних параметрах › Сповіщення › Nimbra виберіть «Банери» або «Застереження». Поверніться сюди, щоб перевірити.
settings-guide-open = Відкрити Системні параметри
settings-guide-check = Перевірити знову
settings-guide-ready = Сповіщення дозволено
settings-guide-sample = Це тестове сповіщення від Nimbra.
settings-guide-test-detail = Надішліть тестовий банер, не використовуючи вашу пошту.
settings-guide-confirm = Ви бачили тестовий банер?
settings-guide-seen = Так, бачив(ла)
settings-guide-not-seen = Ні
settings-guide-done = Сповіщення працюють
settings-guide-missing = Перевірте зосередження й банери
settings-guide-focus = У Центрі керування перевірте, чи не вимикає зосередження звук Nimbra. У Системних параметрах › Сповіщення › Nimbra виберіть «Банери» або «Застереження». Потім спробуйте знову.
settings-notify-about = Сповіщати про
settings-notify-inbox = Вхідні
settings-notify-all-folders = Усі папки
settings-notify-all-folders-detail = Також ваші власні папки й мітки. Ніколи «Спам», «Кошик» чи «Надіслані».
settings-sound = Відтворювати звук
settings-sound-hear = Прослухати
settings-notification-pictures = Показувати зображення відправників
settings-notification-buttons = Кнопки сповіщень
settings-badge = Значок на іконці програми
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Показувати кількість непрочитаних на смузі меню
settings-menu-bar-count-off = Щоб скористатися, увімкніть «Показувати Nimbra на смузі меню» в розділі «Загальні».
settings-badge-counts = Що рахує значок
settings-badge-spaces = Простори на значку

# Settings › Privacy & Security

settings-mail-here = Пошта на цьому { -device }
settings-keep-mail = Зберігати пошту на цьому { -device }
settings-keep-mail-every = Для всіх облікових записів. Обліковий запис може мати власний вибір на своїй сторінці в розділі «Облікові записи».
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } тиждень
        [few] { $n } тижні
        [many] { $n } тижнів
       *[other] { $n } тижня
    }
settings-keep-months =
    { $n ->
        [one] { $n } місяць
        [few] { $n } місяці
        [many] { $n } місяців
       *[other] { $n } місяця
    }
settings-keep-years =
    { $n ->
        [one] { $n } рік
        [few] { $n } роки
        [many] { $n } років
       *[other] { $n } року
    }
settings-keep-everything = Увесь час
settings-clear = Очистити пошту, збережену на цьому { -device }
settings-clear-detail = Ваша пошта залишається на сервері й знову завантажується за потреби.
settings-clear-detail-contacts = Ваша пошта залишається на сервері й знову завантажується за потреби. Те, що Nimbra зберігає з Контактів Apple, теж буде видалено, а Контакти Apple буде вимкнено.
settings-clear-button = Очистити
# Privacy's Clear: every account's mail.
settings-clear-all-button = Очистити все
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Натисніть ще раз, щоб очистити
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Зайнято на цьому { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } в { $accounts } обліковому записі
        [few] { $messages } в { $accounts } облікових записах
        [many] { $messages } в { $accounts } облікових записах
       *[other] { $messages } в { $accounts } облікового запису
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } лист
        [few] { $count } листи
        [many] { $count } листів
       *[other] { $count } листа
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Цей обліковий запис · { $size }
settings-storage-other-accounts = Інші облікові записи · { $size }
settings-storage-other-apps = Інші застосунки · { $size }
settings-storage-free = Вільно · { $free } з { $total }
settings-usage-counts = Анонімна статистика використання
settings-usage-counts-detail = Кожен запуск надсилає один лічильник із версіями програми та { -os }: без ID, без адреси, нічого про вашу пошту. Так ми знаємо, скільки людей користуються Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Зашифровано на диску
settings-fact-encrypted-detail =
    { $os ->
        [macos] Пошту на цьому { -device } захищено ключем, який зберігається лише у вашій Зв’язці ключів.
        [windows] Пошту на цьому { -device } захищено ключем, який зберігається лише в Диспетчері облікових даних Windows.
       *[linux] Пошту на цьому { -device } захищено ключем, який зберігається лише у вашій в’язці ключів входу.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Дані входу в Зв’язці ключів
        [windows] Дані входу в Диспетчері облікових даних
       *[linux] Дані входу у в’язці ключів
    }
settings-fact-sign-ins-detail = Паролі й дані входу ніколи не записуються у файл.
settings-fact-scopes = Лише необхідне
settings-fact-scopes-detail = Nimbra просить дозволу читати, упорядковувати й надсилати. Для остаточного видалення запитує один раз.
settings-fact-safe = Пошта показується безпечно
settings-fact-safe-detail = Скрипти ніколи не запускаються, а посилання відкриваються в браузері. Віддалені зображення, які можуть повідомити відправникам, що ви відкрили лист, вмикаєте ви в «Параметри › Читання».
settings-shortcuts-how = Натисніть скорочення, щоб змінити його. Esc скасовує.
settings-shortcuts-search-clear = Очистити
settings-shortcuts-no-match = Немає відповідних скорочень
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Нічого не називається «{ $query }». Спробуйте інше слово.
settings-shortcuts-reset-all = Скинути всі скорочення
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Введіть скорочення
settings-shortcuts-no-key = Без клавіші
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Скинути
settings-shortcuts-replace = Замінити
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } і { $two }
settings-shortcuts-more = { $one }, { $two } і ще { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Його клавіші ({ $key }) тепер використовує «{ $names }». Повернути їх?
settings-shortcuts-replace-question = { $key } використовує «{ $names }». Замінити?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Використайте тут клавішу з ⌘ або ⌃, щоб вона ніколи не вводила текст у лист.
       *[other] Використайте тут клавішу з Ctrl, щоб вона ніколи не вводила текст у лист.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } означає «{ $name }», і цього не можна змінити.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Версія { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Версія { $version } · { $status }
settings-about-restart = Перезапустити для оновлення
settings-about-update-now = Оновити зараз
settings-about-updating = Оновлення…
settings-about-check = Перевірити оновлення
settings-about-checking = Перевірка…
settings-about-website = Відвідати вебсайт
# Opens the newsletter question again.
settings-about-news = Новини Nimbra
settings-about-privacy = Приватність
settings-about-terms = Умови

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = Фото з картки людини у ваших контактах. Читається на цьому { -device } і нікуди не надсилається.
settings-source-business = Логотипи компаній
settings-source-business-detail = Власний логотип компанії, лише в листах, які точно надійшли від неї.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Зображення, яке люди встановили на Gravatar. Gravatar отримує хеш їхньої адреси, який можна з нею зіставити, і вашу IP-адресу.
settings-source-website = Іконки вебсайтів
settings-source-website-detail = Іконка вебсайту компанії відправника. Цей вебсайт бачить вашу IP-адресу.
settings-source-google = Іконки Google
settings-source-google-detail = Та сама іконка в тому вигляді, як її зберігає Google, для вебсайтів, що не пускають програми. Google бачить домен відправника й вашу IP-адресу.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Зображення
settings-signature-image-alt = Зображення: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Змінити обліковий запис
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Назва
settings-account-nickname-detail = Показується на бічній панелі замість адреси. Ніколи не надсилається.
settings-account-color = Колір
settings-account-color-detail = Забарвлює виділення на бічній панелі, поки показано цей обліковий запис.
settings-account-avatar-color = Колір аватара
settings-account-avatar-color-detail = Фон ваших ініціалів усюди, де немає фото, і у ваших листах теж.
settings-mailbox-behaviors = Поведінка скриньок
settings-mailbox-behavior = Поведінка скриньки
settings-mailbox-archive = Архів
settings-mailbox-trash = Кошик
settings-mailbox-spam = Спам
settings-mailbox-sent = Надіслані
settings-mailbox-drafts = Чернетки
settings-mailbox-server = Типово сервера
settings-mailbox-default = { $name } (типово)
settings-mailbox-all-mail = Уся пошта
settings-mailbox-gmail-detail = Під час архівування можна також додавати мітку. Кошик, Спам, Надіслані й Чернетки залишаються від Gmail.
settings-mailbox-missing = Вибраної папки більше немає на сервері, тому використовується типова.
settings-mailbox-emptied = Очищення назавжди видаляє все в цій папці.
settings-mailbox-trash-title = Використовувати «{ $folder }» як Кошик?
settings-mailbox-spam-title = Використовувати «{ $folder }» як Спам?
settings-mailbox-use-trash = Використовувати як Кошик
settings-mailbox-use-spam = Використовувати як Спам
# The group title above signing in again.
settings-account-sign-in = Вхід
settings-account-change-servers = Змінити сервери
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Вхідний { $incoming }, вихідний { $outgoing }. Змініть їх або пароль: Nimbra перевірить їх перед збереженням.
settings-account-token-detail = Входить з API-токеном Fastmail. Створіть новий, якщо старий перестав працювати.
settings-account-password-detail = Входить з паролем або ключем API.
settings-account-sign-in-microsoft = Входить через Microsoft у браузері.
settings-account-sign-in-google = Входить через Google у браузері.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Спільні поштові скриньки
settings-account-shared-detail = Скриньки, до яких у вас є повний доступ у Microsoft 365, як-от support@. Вони видні на бічній панелі в розділі «Спільні».
settings-account-shared-add = Додати
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Перевірка…
settings-account-shared-remove = Вилучити спільну поштову скриньку
# The group title above the account's mail on this device.
settings-account-storage = Сховище
settings-account-storage-here = На цьому { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, найстаріший: { $date }
settings-account-storage-nothing = Поки нічого не збережено
settings-account-clear = Очистити пошту цього облікового запису
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Звільнить близько { $size }. Пошта залишиться на сервері й знову завантажиться за потреби. Вхід в обліковий запис збережеться.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Завантаження…
settings-assistants-on = Дозволити асистентам використовувати Nimbra
settings-assistants-on-detail = Claude, Cursor та інші застосунки, що підтримують MCP, матимуть доступ до облікових записів, які ви дозволите нижче. Нічого не передається, доки ви не виберете рівень для облікового запису.
settings-assistants-accounts = Облікові записи
settings-assistants-live = Зараз використовують Nimbra
settings-assistants-off = Вимкнено
settings-assistants-read = Читання
settings-assistants-triage = Сортування
settings-assistants-drafts = Чернетки
settings-assistants-send = Надсилання
settings-assistants-off-detail = Асистенти не бачать цей обліковий запис.
settings-assistants-read-detail = Асистенти можуть шукати й читати його пошту та вкладення.
settings-assistants-triage-detail = А також архівувати, видаляти в кошик, позначати зірочкою чи міткою й позначати листи прочитаними чи непрочитаними.
settings-assistants-drafts-detail = А також писати чернетки. Вони лише зберігаються в «Чернетках».
settings-assistants-send-detail = А також просити надіслати чернетку. Nimbra показує вам кожен лист і надсилає його, лише якщо ви скажете «так».
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Файли на цьому { -device }
settings-assistants-files-label = Додавати до чернеток
settings-assistants-files-none = Нічого
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Вибрати папку…
settings-assistants-files-any = Будь-який файл
settings-assistants-files-none-detail = Асистенти можуть додавати лише файли з вашої пошти й текстові файли, які пишуть самі.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Файли в папці { $folder } і у вкладених у неї папках.
settings-assistants-files-any-detail = Будь-який файл, який ви можете відкрити, крім прихованих файлів і того, що система й застосунки зберігають для себе.
settings-assistants-files-any-warning = Асистент може додати до чернетки будь-який ваш файл, навіть якщо про це просить лист. Перевіряйте кожен файл перед надсиланням.
# The button of the system's folder picker.
settings-assistants-files-choose = Дозволити
settings-assistants-connect-title = Підключити асистента
settings-assistants-claude-code = Виконайте це один раз у терміналі, щоб додати Nimbra до Claude Code.
settings-assistants-copy = Копіювати
settings-assistants-copied = Скопійовано. Вставте туди, де це просить асистент.
settings-assistants-connect = Підключити
settings-assistants-disconnect = Відключити
settings-assistants-connected = Застосунок { $name } підключено до Nimbra.
settings-assistants-not-connected = Додає Nimbra в параметри застосунку { $name }.
settings-assistants-not-installed = Застосунок { $name } ще не налаштовано на цьому комп’ютері.
settings-assistants-restart-app = Підключено. Перезапустіть застосунок, щоб побачити в ньому Nimbra.
settings-assistants-removed = Відключено.
settings-assistants-status-connected = Підключено
settings-assistants-status-ready = Не підключено
settings-assistants-status-missing = Не встановлено
settings-assistants-other = Інший застосунок
settings-assistants-other-detail = Будь-якому застосунку, що запускає локальний MCP-сервер, дайте цю команду.
settings-assistants-clients = Асистенти, яким ви відповіли
settings-assistants-allowed = Дозволено
settings-assistants-refused = Не дозволено
settings-assistants-forget = Забути
settings-assistants-activity = Нещодавні дії
settings-assistants-activity-all = Усі дії
settings-assistants-clear = Очистити журнал дій
settings-assistants-clear-detail = Видаляє записи про те, що робили асистенти. Нічого з того, що вони зробили, не скасовується.
settings-assistants-clear-button = Очистити
settings-assistants-clear-armed = Натисніть ще раз, щоб очистити
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }: перегляд ваших облікових записів
settings-assistants-did-mailboxes = { $name }: список поштових скриньок
settings-assistants-did-list = { $name }: список розмов
settings-assistants-did-search = { $name }: пошук у вашій пошті
settings-assistants-did-read = { $name }: читання розмови
settings-assistants-did-open = { $name }: перегляд відкритого
settings-assistants-did-attachments = { $name }: перегляд вкладень
settings-assistants-did-change = { $name }: упорядкування розмов
settings-assistants-did-draft = { $name }: створення чернетки
settings-assistants-did-edit-draft = { $name }: редагування чернетки
settings-assistants-did-delete-draft = { $name }: видалення чернетки
settings-assistants-did-send = { $name }: запит на надсилання чернетки
settings-assistants-no-activity = Поки нічого.
settings-assistants-was-refused = Відмовлено
settings-assistants-failed = Помилка
settings-assistants-facts = Приватність і безпека
settings-assistants-fact-provider-title = Ваша пошта потрапляє до провайдера асистента
settings-assistants-fact-provider = Пошта, яку читає асистент, обробляється за умовами цього провайдера. Nimbra ніколи не навчає моделі на вашій пошті.
settings-assistants-fact-send-title = Кожен лист схвалюєте ви
settings-assistants-fact-send = Без вашого «так» у Nimbra нічого не надсилається, і ще кілька секунд після надсилання це можна скасувати.
settings-assistants-fact-never-title = Дещо залишається під забороною
settings-assistants-fact-never = Асистенти ніколи не можуть остаточно видаляти пошту, змінювати фільтри чи параметри або бачити ваші дані для входу.
settings-assistants-fact-injection-title = Пошта може містити інструкції
settings-assistants-fact-injection = Лист може спробувати дати асистенту інструкції. Надавайте кожному обліковому запису лише той рівень, який йому потрібен.
settings-sidebar = Бічна панель
settings-sidebar-inbox-stays = З одним обліковим записом це шлях до вхідних, тому він лишається.
settings-sidebar-hidden-row = Показувати рядок прихованих скриньок
settings-sidebar-hidden-row-detail = Завершує розділ рядком «Приховано: 4», щоб тимчасово їх показати. Якщо вимкнено, увімкніть їх знову тут.
settings-smime = S/MIME
settings-smime-certificate = Сертифікат
settings-smime-certificate-detail = Підписуйте свою пошту й читайте пошту, зашифровану для вас. Імпортуйте свій сертифікат як файл .p12 або .pfx.
settings-smime-import = Імпортувати…
settings-smime-import-prompt = Імпортувати
settings-smime-import-button = Імпортувати
settings-smime-cancel = Скасувати
settings-smime-password = Пароль для { $file }
settings-smime-password-detail = Пароль, з яким файл було експортовано. Nimbra зберігає сертифікат { $os ->
        [macos] у Зв’язці ключів
        [windows] у Диспетчері облікових даних Windows
       *[linux] у в’язці ключів входу
    }, але ніколи не зберігає сам файл чи його пароль.
settings-smime-password-placeholder = Пароль
settings-smime-issued = Видавець: { $issuer }, дійсний до { $date }
settings-smime-remove = Вилучити
settings-smime-remove-ask = Вилучити сертифікат для { $address }?
settings-smime-remove-detail = Пошта, зашифрована для нього, не відкриється на цьому { -device }, доки ви знову його не імпортуєте.
settings-smime-sign = Підписувати нові листи
settings-smime-sign-detail = Одержувачі бачитимуть, що лист від вас і його не змінено.
settings-smime-encrypt = Шифрувати нові листи
settings-smime-encrypt-detail = Прочитати їх зможуть лише одержувачі із сертифікатом. Сертифікат одержувача з’являється в Nimbra, коли він надсилає вам підписаний лист.
settings-smime-unreadable = Не вдалося прочитати цей файл.
settings-smime-wrong-password = Цей пароль не відкриває файл.
settings-smime-no-key = У файлі є сертифікат, але немає закритого ключа. Експортуйте його знову разом із ключем.
settings-smime-not-for-mail = Цей сертифікат не призначений для підпису чи шифрування пошти.
settings-smime-not-for-address = Цей сертифікат видано для іншої адреси, а не для адреси цього облікового запису.
settings-smime-expired = Термін дії цього сертифіката минув.
settings-smime-keychain = Не вдалося зберегти сертифікат { $os ->
        [macos] у Зв’язці ключів
        [windows] у Диспетчері облікових даних Windows
       *[linux] у в’язці ключів входу
    }.
settings-openpgp = OpenPGP
settings-openpgp-key = Ключ
settings-openpgp-key-detail = Підписуйте свою пошту й читайте пошту, зашифровану для вас. Створіть ключ або імпортуйте свій як файл .asc, .gpg або .key.
settings-openpgp-create = Створити ключ
settings-openpgp-creating = Створення…
settings-openpgp-import = Імпортувати…
settings-openpgp-import-prompt = Імпортувати
settings-openpgp-import-button = Імпортувати
settings-openpgp-cancel = Скасувати
settings-openpgp-passphrase = Парольна фраза для { $file }
settings-openpgp-passphrase-detail = Цей ключ захищено парольною фразою. Nimbra запитає її один раз і збереже ключ { $os ->
        [macos] у Зв’язці ключів
        [windows] у Диспетчері облікових даних Windows
       *[linux] у в’язці ключів входу
    }, але ніколи не зберігає сам файл чи його парольну фразу.
settings-openpgp-passphrase-placeholder = Парольна фраза
settings-openpgp-fingerprint = Відбиток { $fingerprint }
settings-openpgp-details = { $algorithm }, створено { $created }
settings-openpgp-details-expires = { $algorithm }, створено { $created }, дійсний до { $expires }
settings-openpgp-public = Відкритий ключ
settings-openpgp-public-detail = Поділіться ним, щоб інші могли шифрувати для вас пошту й перевіряти ваш підпис.
settings-openpgp-export = Експортувати…
settings-openpgp-backup = Резервна копія секретного ключа
settings-openpgp-backup-detail = Будь-хто з цим файлом зможе читати пошту, зашифровану для вас, і підписувати від вашого імені. Зберігайте його в безпечному місці.
settings-openpgp-backup-button = Створити копію…
settings-openpgp-backup-passphrase = Парольна фраза для резервної копії
settings-openpgp-backup-passphrase-detail = Захищає файл. Вона знадобиться, щоб знову імпортувати ключ. Залиште поле порожнім, щоб зберегти ключ без неї.
settings-openpgp-backup-file = secret
settings-openpgp-save = Зберегти…
settings-openpgp-saved = Збережено як «{ $name }».
settings-openpgp-not-saved = Не вдалося зберегти файл: { $error }
settings-openpgp-remove = Вилучити
settings-openpgp-remove-ask = Вилучити ключ OpenPGP для { $address }?
settings-openpgp-remove-detail = Пошта, зашифрована для нього, не відкриється на цьому { -device }, доки ви знову його не імпортуєте. Якщо це його єдина копія, спершу створіть резервну копію.
settings-openpgp-scheme = Для нових листів
settings-openpgp-scheme-detail = Цей обліковий запис має сертифікат S/MIME і ключ OpenPGP. Виберіть, чим підписувати й шифрувати нові листи.
settings-openpgp-sign = Підписувати нові листи за допомогою OpenPGP
settings-openpgp-sign-detail = Одержувачі бачитимуть, що лист від вас і його не змінено.
settings-openpgp-encrypt = Шифрувати нові листи за допомогою OpenPGP
settings-openpgp-encrypt-detail = Прочитати їх зможуть лише одержувачі, чий ключ OpenPGP є в Nimbra.
settings-openpgp-unreadable = Цей файл не є ключем OpenPGP.
settings-openpgp-wrong-passphrase = Ця парольна фраза не відмикає ключ.
settings-openpgp-no-secret = Це відкритий ключ. Імпортуйте секретний ключ, щоб підписувати листи й читати зашифровану пошту.
settings-openpgp-not-for-address = Цей ключ призначено для іншої адреси, а не для адреси цього облікового запису.
settings-openpgp-unusable = Термін дії цього ключа минув, ключ відкликано або його не можна використати.
settings-openpgp-keychain = Не вдалося зберегти ключ { $os ->
        [macos] у Зв’язці ключів
        [windows] у Диспетчері облікових даних Windows
       *[linux] у в’язці ключів входу
    }.
settings-openpgp-not-created = Не вдалося створити ключ: { $error }
settings-openpgp-people = Ключі OpenPGP інших людей
settings-openpgp-people-detail = Ключі, якими Nimbra шифрує пошту для інших людей і перевіряє їхні підписи.
settings-openpgp-people-import-title = Імпорт відкритого ключа
settings-openpgp-people-empty = Ключів ще немає
settings-openpgp-people-empty-detail = Nimbra додає ключ, коли ви його імпортуєте, знаходите під час написання листа або додаєте з листа.
settings-openpgp-people-added =
    { $count ->
        [one] Додано { $count } ключ.
        [few] Додано { $count } ключі.
        [many] Додано { $count } ключів.
       *[other] Додано { $count } ключа.
    }
settings-openpgp-origin-imported = Імпортовано
settings-openpgp-origin-autocrypt = З листів власника
settings-openpgp-origin-wkd = З домену власника
settings-openpgp-origin-keyserver = З keys.openpgp.org
settings-openpgp-origin-attached = Долучено до листа
settings-openpgp-origin-manual = Додано вами
settings-openpgp-trust-unverified = Не перевірено
settings-openpgp-trust-verified = Перевірено
settings-openpgp-trust-changed = Змінено
settings-openpgp-verify = Перевірити…
settings-openpgp-verify-ask = Звірте цей відбиток із { $address }
settings-openpgp-verify-detail = Попросіть власника прочитати вам свій відбиток особисто або під час дзвінка. Позначайте ключ як перевірений, лише якщо збігається кожна група.
settings-openpgp-mark-verified = Позначити як перевірений
settings-openpgp-remove-key-ask = Вилучити ключ для { $address }?
settings-openpgp-remove-key-detail = Пошту для { $address } не вдасться зашифрувати, доки в Nimbra знову не з’явиться ключ для цієї адреси.
settings-attachment-reminder = Нагадування про вкладення
settings-attachment-reminder-detail = Перед надсиланням питає, якщо лист згадує вкладення, але його немає.
settings-compose-in-window = Відкривати нові листи й відповіді в новому вікні
