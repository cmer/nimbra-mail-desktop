# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = 在这台{ -device }上
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = 其他服务
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = 在这台{ -device }上

## Settings › AI

settings-tab-ai = AI
settings-ai-on = 写作辅助
settings-ai-on-detail = 由你选择的模型来总结、翻译和修改。Nimbra 没有自己的服务器：请求只会发往你在下方选择的地方。
settings-ai-missing-model = 请在下方选择一个模型。在此之前，写作辅助不会出现在你的邮件中。
settings-ai-missing-key = 请在下方添加你的 API 密钥。在此之前，写作辅助不会出现在你的邮件中。
settings-ai-missing-program = 程序没有安装在 Nimbra 查找的位置。请安装并登录，或选择其他提供方。在此之前，写作辅助不会出现在你的邮件中。
settings-ai-missing-address = 此地址无法使用：需要 https，或指向 localhost 的普通 http。修正之前，写作辅助不会出现在你的邮件中。
settings-ai-provider = 请求发往何处
settings-ai-provider-label = 提供商
settings-ai-stays-local = 留在这台{ -device }上：你的邮件不会发送到任何地方。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = 会将你询问的邮件发送给 { $provider }，并适用其条款。
settings-ai-voice = 像我一样写
settings-ai-voice-detail-local = 向模型展示最多 10 封你发送过的邮件，让它写的内容更像你。这些邮件留在这台{ -device }上。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = 向模型展示最多 10 封你发送过的邮件，让它写的内容更像你。这些邮件会随请求发送给 { $provider }。
settings-ai-address = 地址
settings-ai-address-local-detail = Ollama、LM Studio、llama.cpp 或 Jan 在这台{ -device }上监听的地址。
settings-ai-address-detail = 该服务兼容 OpenAI 的地址，以 https:// 开头。
settings-ai-address-invalid = 请使用 https:// 地址，或这台{ -device }上的 http:// 地址。
settings-ai-detecting = 正在查找 Ollama 和 LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = 正在运行：{ $runtimes }
settings-ai-detected-none = 常用地址上没有正在运行的服务。
settings-ai-install-hint = 安装 Ollama 或 LM Studio，然后下载一个模型，例如 qwen3.5:9b 或 gemma4:12b。
settings-ai-key = API 密钥
settings-ai-key-placeholder = 粘贴你的 API 密钥
settings-ai-key-detail = 保存在{ -secrets }中，不会再次显示。
settings-ai-key-optional = 仅在服务要求时填写。保存在{ -secrets }中。
settings-ai-key-saved = 已保存在{ -secrets }中。
settings-ai-key-save = 存储
settings-ai-key-forget = 移除
settings-ai-model = 模型
settings-ai-model-default = 默认
settings-ai-model-detail = 该提供商为你提供的模型。
settings-ai-models-loading = 正在载入模型…
settings-ai-models-unavailable = 没有模型
settings-ai-models-none = 它没有提供任何模型。
settings-ai-models-none-local = 还没有模型。先下载一个，然后刷新。
settings-ai-models-no-runtime = 没有正在运行的服务。启动 Ollama 或 LM Studio，然后刷新。
settings-ai-models-no-key = 请先存储你的 API 密钥。
settings-ai-models-refused = 密钥被拒绝。
settings-ai-refresh = 刷新
settings-ai-limit = 回答长度上限
settings-ai-limit-detail = 模型一次回答最多可写的量，以 token 计，包括它的思考。如果回答没写完就停了，请调高。
settings-ai-cli-program = 程序
settings-ai-cli-missing = 未找到。请安装并登录，然后重新打开此处。
settings-ai-cli-model-detail = “默认”是 Claude Code 选择的模型。其他选项始终是该类型的最新模型。
settings-ai-codex-model-detail = 由 Codex 为你选择的模型。
settings-ai-claude-code-note = 通过你自己的 Claude Code 运行，使用你的 Claude 套餐，并适用 Anthropic 的条款。Nimbra 从不读取你的登录信息，也不向它提供任何工具。
settings-ai-codex-note = 通过你自己的 Codex 运行，使用你的 ChatGPT 套餐或密钥，并适用 OpenAI 的条款。Nimbra 从不读取你的登录信息，如果它试图使用工具，Nimbra 会将其停止。
settings-ai-gemini-note = 请在 Google AI Studio 中，从已开启结算的 Cloud 项目获取密钥。在 Google 的免费层级，你发送的内容可能被用于改进 Google 的产品，并可能由其审核人员阅读。
settings-ai-antigravity-model-detail = 你的 Antigravity 提供的模型。“默认”是它自己选择的模型。
settings-ai-antigravity-note = 通过你自己的 Antigravity 运行，使用你的 Google 账号或密钥，并适用 Google 的条款。Nimbra 从不读取你的登录信息，如果它试图使用工具，Nimbra 会将其停止。需要 1.5.1 或更高版本。
settings-ai-try = 试一试
settings-ai-try-detail = 让它修改一个短句，检查它能否回答。
settings-ai-try-button = 试试
settings-ai-try-running = 正在询问…
# { $answer }: the model's answer.
settings-ai-try-worked = 可以使用：“{ $answer }”
settings-ai-facts = 工作原理
settings-ai-fact-server = Nimbra 没有 AI 服务，中间也没有服务器：它使用你自己的密钥或登录信息，直接与你选择的提供商通信。
settings-ai-fact-review = 模型不会发送、移动或更改任何内容。每个回答都会先给你看，由你决定保留什么。
settings-ai-fact-tools = 模型只会收到你询问的文本：没有工具、没有文件，也没有其他邮件。

## The reader's card

ai-card-summary = 摘要
# { $language }: the language's own name, "Deutsch".
ai-card-translation = 翻译 · { $language }
ai-card-thinking = 正在思考…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
   *[other] 参考了你的 { $count } 封邮件
}
ai-card-copy = 拷贝
ai-card-again = 重试
ai-card-close = 关闭
ai-card-open-settings = 打开设置
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = 这会将对话发送给 { $provider }，并适用其条款。只会询问你一次。
ai-card-continue = 继续
ai-card-cancel = 取消
ai-menu-summarize = 总结
ai-menu-translate = 翻译邮件
ai-menu-translate-to = 翻译为…
ai-language-search = 搜索语言
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = 翻译为“{ $language }”
ai-review-go = 开始

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = 写作辅助
ai-menu-write = 撰写…
ai-menu-reply = 回复…
ai-menu-tone = 更改语气…
ai-menu-ask = 提要求…
ai-menu-back = 返回
ai-action-write = 撰写
ai-action-reply = 回复
ai-action-improve = 润色
ai-action-fix-grammar = 修正语法
ai-action-shorten = 缩短
ai-action-expand = 扩写
ai-action-ask = 提要求
ai-tone-friendlier = 更友好
ai-tone-more-formal = 更正式
ai-tone-more-direct = 更直接
ai-tone-more-confident = 更自信
ai-card-title = 写作辅助
ai-ask-write = 要写些什么？
ai-ask-reply = 回复要说些什么？（可选）
ai-ask-ask = 要改些什么？
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = 接受
ai-chip-decline = 礼貌拒绝
ai-chip-more-time = 请求延期
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = 这会将你写的内容以及你回复的对话发送给 { $provider }，并适用其条款。只会询问你一次。
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = 这会将你写的内容、你回复的对话，以及最多 10 封你以前发送的邮件（作为你写作方式的示例）发送给 { $provider }，并适用其条款。只会询问你一次。
ai-review-nothing = 请先写点内容，或选择要修改的文本。
ai-review-replace = 替换
ai-review-insert = 插入
ai-review-apply-tip = 放入邮件
ai-review-stop = 停止
ai-review-discard = 丢弃

## What went wrong (`AiError`)

ai-error-not-set-up = 写作辅助尚未设置：请在“设置 › AI”中选择提供商和模型。
ai-error-bad-endpoint = 无法使用该地址。请使用 https://，只有这台{ -device }上的地址才能使用 http://。
ai-error-unreachable = 没有回应。模型是否正在运行？你是否在线？
ai-error-unauthorized = 密钥或登录被拒绝。
ai-error-rate-limited = 提供商繁忙，或已达到你套餐的限额。请稍后重试。
ai-error-no-such-model = 该模型不可用。请在“设置 › AI”中选择其他模型。
ai-error-too-long = 内容太长，该模型无法处理。
ai-error-provider = 提供商这次无法回答。
ai-error-bad-answer = 无法读取回答。
ai-error-cli-missing = 该程序未安装在 Nimbra 查找的位置。
ai-error-cli-signed-out = 尚未登录。请先在终端中打开它并登录。
ai-error-tool-refused = 它试图使用工具，因此 Nimbra 已将其停止。
ai-error-cli-outdated = 这个版本对 Nimbra 来说太旧了。请更新后再试。
ai-error-cli-extras = 它设置了钩子或 MCP 服务器，可能在 Nimbra 能停止它们之前就运行。请移除它们，或选择其他提供商。
ai-error-timed-out = 未能及时回答。
ai-error-cancelled = 已停止。

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = 回答达到了 { $limit } token 的上限，没写完就停了。
ai-limit-change = 更改上限
