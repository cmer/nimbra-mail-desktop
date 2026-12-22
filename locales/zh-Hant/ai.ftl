# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = 在這部{ -device }上
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = 其他服務
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = 在這部{ -device }上

## Settings › AI

settings-tab-ai = AI
settings-ai-on = 寫作輔助
settings-ai-on-detail = 由你選擇的模型進行摘要、翻譯和編輯。Nimbra 沒有自己的伺服器：要求只會傳送到你在下方選擇的地方。
settings-ai-missing-model = 請在下方選擇一個模型。在此之前，寫作輔助不會出現在你的郵件中。
settings-ai-missing-key = 請在下方新增你的 API 金鑰。在此之前，寫作輔助不會出現在你的郵件中。
settings-ai-missing-program = 程式沒有安裝在 Nimbra 尋找的位置。請安裝並登入，或選擇其他提供者。在此之前，寫作輔助不會出現在你的郵件中。
settings-ai-missing-address = 此位址無法使用：需要 https，或指向 localhost 的一般 http。修正之前，寫作輔助不會出現在你的郵件中。
settings-ai-provider = 要求傳送到何處
settings-ai-provider-label = 供應商
settings-ai-stays-local = 留在這部{ -device }上：你的郵件不會傳送到任何地方。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = 會將你詢問的郵件傳送給 { $provider }，並適用其條款。
settings-ai-voice = 像我一樣寫
settings-ai-voice-detail-local = 向模型展示最多 10 封你傳送過的郵件，讓它寫的內容更像你。這些郵件留在這部{ -device }上。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = 向模型展示最多 10 封你傳送過的郵件，讓它寫的內容更像你。這些郵件會隨要求傳送給 { $provider }。
settings-ai-address = 位址
settings-ai-address-local-detail = Ollama、LM Studio、llama.cpp 或 Jan 在這部{ -device }上監聽的位址。
settings-ai-address-detail = 該服務相容於 OpenAI 的位址，以 https:// 開頭。
settings-ai-address-invalid = 請使用 https:// 位址，或這部{ -device }上的 http:// 位址。
settings-ai-detecting = 正在尋找 Ollama 和 LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = 正在執行：{ $runtimes }
settings-ai-detected-none = 常用位址上沒有正在執行的服務。
settings-ai-install-hint = 安裝 Ollama 或 LM Studio，然後下載一個模型，例如 qwen3.5:9b 或 gemma4:12b。
settings-ai-key = API 金鑰
settings-ai-key-placeholder = 貼上你的 API 金鑰
settings-ai-key-detail = 保存在{ -secrets }中，不會再次顯示。
settings-ai-key-optional = 僅在服務要求時填寫。保存在{ -secrets }中。
settings-ai-key-saved = 已儲存在{ -secrets }中。
settings-ai-key-save = 儲存
settings-ai-key-forget = 移除
settings-ai-model = 模型
settings-ai-model-default = 預設
settings-ai-model-detail = 此供應商提供給你的模型。
settings-ai-models-loading = 正在載入模型…
settings-ai-models-unavailable = 沒有模型
settings-ai-models-none = 它沒有提供任何模型。
settings-ai-models-none-local = 還沒有模型。請先下載一個，然後重新整理。
settings-ai-models-no-runtime = 沒有正在執行的服務。請啟動 Ollama 或 LM Studio，然後重新整理。
settings-ai-models-no-key = 請先儲存你的 API 金鑰。
settings-ai-models-refused = 金鑰遭到拒絕。
settings-ai-refresh = 重新整理
settings-ai-limit = 回答長度上限
settings-ai-limit-detail = 模型一次回答最多可寫的量，以 token 計，包括它的思考。如果回答沒寫完就停了，請調高。
settings-ai-cli-program = 程式
settings-ai-cli-missing = 找不到。請安裝並登入，然後重新打開這裡。
settings-ai-cli-model-detail = 「預設」是 Claude Code 選擇的模型。其他選項一律是該類型的最新模型。
settings-ai-codex-model-detail = 由 Codex 為你選擇的模型。
settings-ai-claude-code-note = 透過你自己的 Claude Code 執行，使用你的 Claude 方案，並適用 Anthropic 的條款。Nimbra 從不讀取你的登入資訊，也不提供任何工具給它。
settings-ai-codex-note = 透過你自己的 Codex 執行，使用你的 ChatGPT 方案或金鑰，並適用 OpenAI 的條款。Nimbra 從不讀取你的登入資訊，如果它試圖使用工具，Nimbra 會將其停止。
settings-ai-gemini-note = 請在 Google AI Studio 中，從已啟用帳單的 Cloud 專案取得金鑰。在 Google 的免費層級，你傳送的內容可能被用來改善 Google 的產品，並可能由其審查人員閱讀。
settings-ai-antigravity-model-detail = 你的 Antigravity 提供的模型。「預設」是它自己選擇的模型。
settings-ai-antigravity-note = 透過你自己的 Antigravity 執行，使用你的 Google 帳戶或金鑰，並適用 Google 的條款。Nimbra 從不讀取你的登入資訊，如果它試圖使用工具，Nimbra 會將其停止。需要 1.5.1 或更新版本。
settings-ai-try = 試試看
settings-ai-try-detail = 讓它修改一個短句，確認它能回答。
settings-ai-try-button = 試試看
settings-ai-try-running = 正在詢問…
# { $answer }: the model's answer.
settings-ai-try-worked = 可以使用：「{ $answer }」
settings-ai-facts = 運作方式
settings-ai-fact-server = Nimbra 沒有 AI 服務，中間也沒有伺服器：它會用你自己的金鑰或登入資訊，直接與你選擇的供應商溝通。
settings-ai-fact-review = 模型不會傳送、移動或更改任何內容。每個回答都會先給你看，由你決定保留什麼。
settings-ai-fact-tools = 模型只會收到你詢問的文字：沒有工具、沒有檔案，也沒有其他郵件。

## The reader's card

ai-card-summary = 摘要
# { $language }: the language's own name, "Deutsch".
ai-card-translation = 翻譯 · { $language }
ai-card-thinking = 正在思考…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
   *[other] 參考了你的 { $count } 封郵件
}
ai-card-copy = 拷貝
ai-card-again = 再試一次
ai-card-close = 關閉
ai-card-open-settings = 打開設定
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = 這會將對話傳送給 { $provider }，並適用其條款。只會詢問你一次。
ai-card-continue = 繼續
ai-card-cancel = 取消
ai-menu-summarize = 摘要
ai-menu-translate = 翻譯郵件
ai-menu-translate-to = 翻譯為…
ai-language-search = 搜尋語言
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = 翻譯為「{ $language }」
ai-review-go = 開始

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = 寫作輔助
ai-menu-write = 撰寫…
ai-menu-reply = 回覆…
ai-menu-tone = 更改語氣…
ai-menu-ask = 提出要求…
ai-menu-back = 返回
ai-action-write = 撰寫
ai-action-reply = 回覆
ai-action-improve = 潤飾
ai-action-fix-grammar = 修正文法
ai-action-shorten = 縮短
ai-action-expand = 擴寫
ai-action-ask = 提出要求
ai-tone-friendlier = 更友善
ai-tone-more-formal = 更正式
ai-tone-more-direct = 更直接
ai-tone-more-confident = 更有自信
ai-card-title = 寫作輔助
ai-ask-write = 要寫些什麼？
ai-ask-reply = 回覆要說些什麼？（選填）
ai-ask-ask = 要改些什麼？
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = 接受
ai-chip-decline = 婉拒
ai-chip-more-time = 請求更多時間
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = 這會將你寫的內容以及你回覆的對話傳送給 { $provider }，並適用其條款。只會詢問你一次。
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = 這會將你寫的內容、你回覆的對話，以及最多 10 封你以前傳送的郵件（作為你寫作方式的範例）傳送給 { $provider }，並適用其條款。只會詢問你一次。
ai-review-nothing = 請先寫點內容，或選取要修改的文字。
ai-review-replace = 取代
ai-review-insert = 插入
ai-review-apply-tip = 放入郵件
ai-review-stop = 停止
ai-review-discard = 捨棄

## What went wrong (`AiError`)

ai-error-not-set-up = 寫作輔助尚未設定：請在「設定 › AI」中選擇供應商和模型。
ai-error-bad-endpoint = 無法使用這個位址。請使用 https://，只有這部{ -device }上的位址才能使用 http://。
ai-error-unreachable = 沒有回應。模型是否正在執行？你是否已連上網路？
ai-error-unauthorized = 金鑰或登入遭到拒絕。
ai-error-rate-limited = 供應商忙碌中，或已達到你方案的上限。請稍後再試。
ai-error-no-such-model = 無法使用這個模型。請在「設定 › AI」中選擇其他模型。
ai-error-too-long = 內容太長，這個模型無法處理。
ai-error-provider = 供應商這次無法回答。
ai-error-bad-answer = 無法讀取回答。
ai-error-cli-missing = 這個程式沒有安裝在 Nimbra 尋找的位置。
ai-error-cli-signed-out = 尚未登入。請先在終端機中打開它並登入。
ai-error-tool-refused = 它試圖使用工具，因此 Nimbra 已將其停止。
ai-error-cli-outdated = 這個版本對 Nimbra 來說太舊了。請更新後再試一次。
ai-error-cli-extras = 它設定了掛鉤或 MCP 伺服器，可能在 Nimbra 能停止它們之前就執行。請移除它們，或選擇其他供應商。
ai-error-timed-out = 未能及時回答。
ai-error-cancelled = 已停止。

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = 回答達到了 { $limit } token 的上限，沒寫完就停了。
ai-limit-change = 變更上限
