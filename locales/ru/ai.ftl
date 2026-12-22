# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.
# Russian: -secrets is stored in the genitive, so "in the Keychain" chooses by { $os },
# as settings.ftl does.

## Where requests go

ai-provider-local = На этом { -device }
ai-provider-anthropic = API Anthropic
ai-provider-openai = API OpenAI
ai-provider-gemini = API Gemini
ai-provider-custom = Другой сервис
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = На этом { -device }

## Settings › AI

settings-tab-ai = ИИ
settings-ai-on = Помощь с текстом
settings-ai-on-detail = Пересказы, переводы и правки от выбранной вами модели. У Nimbra нет своего сервера: запросы идут только туда, куда вы укажете ниже.
settings-ai-missing-model = Выберите модель ниже. До тех пор Помощь с текстом не показывается в почте.
settings-ai-missing-key = Добавьте ниже свой ключ API. До тех пор Помощь с текстом не показывается в почте.
settings-ai-missing-program = Программа не установлена там, где её ищет Nimbra. Установите её и войдите или выберите другого поставщика. До тех пор Помощь с текстом не показывается в почте.
settings-ai-missing-address = Этот адрес нельзя использовать: нужен https или обычный http к localhost. Пока это не исправлено, Помощь с текстом не показывается в почте.
settings-ai-provider = Куда идут запросы
settings-ai-provider-label = Поставщик
settings-ai-stays-local = Остаётся на этом { -device }: ваша почта никуда не отправляется.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Отправляет письма, о которых вы спрашиваете, в { $provider } на его условиях.
settings-ai-voice = Писать как я
settings-ai-voice-detail-local = Показывает модели до 10 отправленных вами писем, чтобы её тексты звучали как ваши. Они остаются на этом { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Показывает модели до 10 отправленных вами писем, чтобы её тексты звучали как ваши. Они отправляются в { $provider } вместе с запросом.
settings-ai-address = Адрес
settings-ai-address-local-detail = Адрес, на котором Ollama, LM Studio, llama.cpp или Jan работает на этом { -device }.
settings-ai-address-detail = Адрес сервиса, совместимый с OpenAI, начинающийся с https://.
settings-ai-address-invalid = Укажите адрес https:// или http:// на этом { -device }.
settings-ai-detecting = Поиск Ollama и LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Сейчас работает: { $runtimes }
settings-ai-detected-none = По обычным адресам ничего не работает.
settings-ai-install-hint = Установите Ollama или LM Studio, затем загрузите модель, например qwen3.5:9b или gemma4:12b.
settings-ai-key = Ключ API
settings-ai-key-placeholder = Вставьте ключ API
settings-ai-key-detail = Хранится { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    } и больше не показывается.
settings-ai-key-optional = Только если сервис его требует. Хранится { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }.
settings-ai-key-saved = Сохранён { $os ->
        [macos] в связке ключей
        [windows] в диспетчере учетных данных Windows
       *[linux] в связке ключей входа
    }.
settings-ai-key-save = Сохранить
settings-ai-key-forget = Забыть
settings-ai-model = Модель
settings-ai-model-default = Стандартная
settings-ai-model-detail = Модели, которые предлагает вам этот поставщик.
settings-ai-models-loading = Загрузка моделей…
settings-ai-models-unavailable = Нет моделей
settings-ai-models-none = Моделей не предлагается.
settings-ai-models-none-local = Моделей пока нет. Загрузите модель, затем нажмите «Обновить».
settings-ai-models-no-runtime = Ничего не запущено. Запустите Ollama или LM Studio, затем нажмите «Обновить».
settings-ai-models-no-key = Сначала сохраните ключ API.
settings-ai-models-refused = Ключ отклонён.
settings-ai-refresh = Обновить
settings-ai-limit = Ограничение длины ответа
settings-ai-limit-detail = Сколько модель может написать в одном ответе, в токенах, включая её размышления. Увеличьте, если ответы обрываются, не закончившись.
settings-ai-cli-program = Программа
settings-ai-cli-missing = Не найдено. Установите программу и войдите в неё, затем откройте это снова.
settings-ai-cli-model-detail = Стандартная: модель, которую выбирает Claude Code. Остальные всегда его последние модели своего типа.
settings-ai-codex-model-detail = Модель, которую выбирает для вас Codex.
settings-ai-claude-code-note = Работает через ваш собственный Claude Code, по вашему плану Claude и на условиях Anthropic. Nimbra никогда не читает ваши данные для входа и не даёт ему никаких инструментов.
settings-ai-codex-note = Работает через ваш собственный Codex, по вашему плану ChatGPT или ключу и на условиях OpenAI. Nimbra никогда не читает ваши данные для входа и останавливает его, если он пытается использовать инструмент.
settings-ai-gemini-note = Получите ключ в Google AI Studio, в проекте Cloud с включённой оплатой. На бесплатном тарифе Google отправленное вами может использоваться для улучшения продуктов Google и читаться его проверяющими.
settings-ai-antigravity-model-detail = Модели, которые предлагает ваш Antigravity. Стандартная: та, которую он выбирает сам.
settings-ai-antigravity-note = Работает через ваш собственный Antigravity, с вашим аккаунтом Google или ключом и на условиях Google. Nimbra никогда не читает ваши данные для входа и останавливает его, если он пытается использовать инструмент. Нужна версия 1.5.1 или новее.
settings-ai-try = Проверка
settings-ai-try-detail = Исправляет короткое предложение, чтобы проверить, что модель отвечает.
settings-ai-try-button = Проверить
settings-ai-try-running = Запрос…
# { $answer }: the model's answer.
settings-ai-try-worked = Работает: «{ $answer }»
settings-ai-facts = Как это работает
settings-ai-fact-server = У Nimbra нет ИИ-сервиса и сервера-посредника: она обращается напрямую к выбранному вами поставщику, с вашим ключом или входом.
settings-ai-fact-review = Модель ничего не отправляет, не перемещает и не меняет. Вы сначала видите каждый ответ и сами решаете, что оставить.
settings-ai-fact-tools = Модели получают только текст, о котором вы спрашиваете: никаких инструментов, файлов и другой почты.

## The reader's card

ai-card-summary = Пересказ
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Перевод · { $language }
ai-card-thinking = Думает…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] по { $count } вашему письму
    [few] по { $count } вашим письмам
    [many] по { $count } вашим письмам
   *[other] по { $count } вашим письмам
}
ai-card-copy = Скопировать
ai-card-again = Повторить
ai-card-close = Закрыть
ai-card-open-settings = Открыть Настройки
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Цепочка будет отправлена в { $provider } на его условиях. Это спрашивается только один раз.
ai-card-continue = Продолжить
ai-card-cancel = Отменить
ai-menu-summarize = Пересказать
ai-menu-translate = Перевести письмо
ai-menu-translate-to = Перевести на…
ai-language-search = Поиск языков
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Перевести на язык «{ $language }»
ai-review-go = Начать

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Помощь с текстом
ai-menu-write = Написать…
ai-menu-reply = Ответить…
ai-menu-tone = Изменить тон…
ai-menu-ask = Попросить…
ai-menu-back = Назад
ai-action-write = Написать
ai-action-reply = Ответить
ai-action-improve = Улучшить
ai-action-fix-grammar = Исправить ошибки
ai-action-shorten = Сократить
ai-action-expand = Расширить
ai-action-ask = Попросить
ai-tone-friendlier = Дружелюбнее
ai-tone-more-formal = Официальнее
ai-tone-more-direct = Прямее
ai-tone-more-confident = Увереннее
ai-card-title = Помощь с текстом
ai-ask-write = О чём написать?
ai-ask-reply = Что сказать в ответе? (необязательно)
ai-ask-ask = Что изменить?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Принять
ai-chip-decline = Вежливо отказать
ai-chip-more-time = Попросить больше времени
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Ваш текст и цепочка, на которую вы отвечаете, будут отправлены в { $provider } на его условиях. Это спрашивается только один раз.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Ваш текст, цепочка, на которую вы отвечаете, и до 10 ранее отправленных писем как примеры того, как вы пишете, будут отправлены в { $provider } на его условиях. Это спрашивается только один раз.
ai-review-nothing = Сначала напишите что-нибудь или выделите текст, который нужно изменить.
ai-review-replace = Заменить
ai-review-insert = Вставить
ai-review-apply-tip = Вставить в письмо
ai-review-stop = Остановить
ai-review-discard = Отбросить

## What went wrong (`AiError`)

ai-error-not-set-up = Помощь с текстом ещё не настроена: выберите поставщика и модель в разделе «Настройки › ИИ».
ai-error-bad-endpoint = Этот адрес нельзя использовать. Укажите https:// или http:// только на этом { -device }.
ai-error-unreachable = Ответа нет. Запущена ли модель и есть ли подключение к интернету?
ai-error-unauthorized = Ключ или вход отклонены.
ai-error-rate-limited = Поставщик перегружен или исчерпан лимит вашего плана. Повторите попытку позже.
ai-error-no-such-model = Эта модель недоступна. Выберите другую в разделе «Настройки › ИИ».
ai-error-too-long = Слишком длинно для этой модели.
ai-error-provider = Поставщику не удалось ответить на этот раз.
ai-error-bad-answer = Не удалось прочитать ответ.
ai-error-cli-missing = Программа не установлена там, где её ищет Nimbra.
ai-error-cli-signed-out = Вход не выполнен. Откройте программу в терминале и сначала войдите.
ai-error-tool-refused = Программа попыталась использовать инструмент, поэтому Nimbra её остановила.
ai-error-cli-outdated = Эта версия слишком старая для Nimbra. Обновите её и попробуйте снова.
ai-error-cli-extras = В нём настроены хуки или серверы MCP, которые могут запуститься раньше, чем Nimbra успеет их остановить. Удалите их или выберите другого поставщика.
ai-error-timed-out = Ответ не пришёл вовремя.
ai-error-cancelled = Остановлено.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Ответ достиг ограничения в { $limit } токенов и оборвался, не закончившись.
ai-limit-change = Изменить ограничение
