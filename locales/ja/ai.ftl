# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = この{ -device }上
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = その他のサービス
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = この{ -device }上

## Settings › AI

settings-tab-ai = AI
settings-ai-on = 文章作成サポート
settings-ai-on-detail = 選んだモデルによる要約、翻訳、編集。Nimbraは独自のサーバーを持たず、リクエストは下で選んだ送信先にだけ送られます。
settings-ai-missing-model = 下でモデルを選んでください。それまでは、メールに文章作成サポートは表示されません。
settings-ai-missing-key = 下で API キーを追加してください。それまでは、メールに文章作成サポートは表示されません。
settings-ai-missing-program = Nimbra が探す場所にプログラムがインストールされていません。インストールしてサインインするか、別のプロバイダを選んでください。それまでは、メールに文章作成サポートは表示されません。
settings-ai-missing-address = このアドレスは使えません。https か、localhost への通常の http が必要です。直るまでは、メールに文章作成サポートは表示されません。
settings-ai-provider = リクエストの送信先
settings-ai-provider-label = プロバイダ
settings-ai-stays-local = この{ -device }内で完結し、メールはどこにも送信されません。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = 質問したメールを{ $provider }に送信します。送信先の利用規約が適用されます。
settings-ai-voice = 自分らしく書く
settings-ai-voice-detail-local = 送信済みのメールを最大10通モデルに見せ、あなたらしい文章にします。メールはこの{ -device }内にとどまります。
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = 送信済みのメールを最大10通モデルに見せ、あなたらしい文章にします。メールは依頼と一緒に{ $provider }に送信されます。
settings-ai-address = アドレス
settings-ai-address-local-detail = この{ -device }でOllama、LM Studio、llama.cpp、Janが待ち受けているアドレスです。
settings-ai-address-detail = サービスのOpenAI互換アドレス（https://で始まるもの）です。
settings-ai-address-invalid = https://のアドレスを使ってください。http://はこの{ -device }上のアドレスにのみ使えます。
settings-ai-detecting = OllamaとLM Studioを探しています…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = 実行中: { $runtimes }
settings-ai-detected-none = 通常のアドレスでは何も実行されていません。
settings-ai-install-hint = OllamaまたはLM Studioをインストールし、qwen3.5:9bやgemma4:12bなどのモデルをダウンロードしてください。
settings-ai-key = APIキー
settings-ai-key-placeholder = APIキーを貼り付け
settings-ai-key-detail = { -secrets }に保管され、再び表示されることはありません。
settings-ai-key-optional = サービスが求める場合のみ。{ -secrets }に保管されます。
settings-ai-key-saved = { -secrets }に保存済みです。
settings-ai-key-save = 保存
settings-ai-key-forget = 削除
settings-ai-model = モデル
settings-ai-model-default = デフォルト
settings-ai-model-detail = このプロバイダで使えるモデルです。
settings-ai-models-loading = モデルを読み込み中…
settings-ai-models-unavailable = モデルがありません
settings-ai-models-none = 使えるモデルがありません。
settings-ai-models-none-local = モデルがまだありません。ダウンロードしてから「更新」を押してください。
settings-ai-models-no-runtime = 何も実行されていません。OllamaまたはLM Studioを起動してから「更新」を押してください。
settings-ai-models-no-key = 先にAPIキーを保存してください。
settings-ai-models-refused = キーが拒否されました。
settings-ai-refresh = 更新
settings-ai-limit = 回答の長さの上限
settings-ai-limit-detail = モデルが1回の回答で書ける最大量です（トークン数、思考も含む）。回答が途中で止まる場合は上げてください。
settings-ai-cli-program = プログラム
settings-ai-cli-missing = 見つかりません。インストールしてサインインしてから、もう一度開いてください。
settings-ai-cli-model-detail = 「デフォルト」はClaude Codeが選ぶモデルです。ほかは常にその種類の最新モデルです。
settings-ai-codex-model-detail = Codexが選ぶモデルです。
settings-ai-claude-code-note = ご自身のClaude Codeを通じて、Claudeのプランで、Anthropicの利用規約のもとで実行されます。Nimbraがサインイン情報を読むことはなく、ツールも渡しません。
settings-ai-codex-note = ご自身のCodexを通じて、ChatGPTのプランまたはキーで、OpenAIの利用規約のもとで実行されます。Nimbraがサインイン情報を読むことはなく、ツールを使おうとした場合は停止します。
settings-ai-gemini-note = キーはGoogle AI Studioで、課金を有効にしたCloudプロジェクトから取得してください。Googleの無料枠では、送った内容がGoogleの製品改善に使われ、レビュー担当者に読まれることがあります。
settings-ai-antigravity-model-detail = お使いのAntigravityで使えるモデルです。「デフォルト」はAntigravityが選ぶモデルです。
settings-ai-antigravity-note = ご自身のAntigravityを通じて、Googleアカウントまたはキーで、Googleの利用規約のもとで実行されます。Nimbraがサインイン情報を読むことはなく、ツールを使おうとした場合は停止します。バージョン1.5.1以降が必要です。
settings-ai-try = 試してみる
settings-ai-try-detail = 短い文を直させて、応答するか確かめます。
settings-ai-try-button = 試す
settings-ai-try-running = 問い合わせ中…
# { $answer }: the model's answer.
settings-ai-try-worked = 動作しています:「{ $answer }」
settings-ai-facts = しくみ
settings-ai-fact-server = NimbraにはAIサービスも中継サーバーもありません。ご自身のキーやサインインで、選んだプロバイダと直接やり取りします。
settings-ai-fact-review = モデルが何かを送信、移動、変更することはありません。答えはすべて先に表示され、残すものはご自身で選べます。
settings-ai-fact-tools = モデルに渡るのは質問したテキストだけです。ツールもファイルもほかのメールも渡りません。

## The reader's card

ai-card-summary = 要約
# { $language }: the language's own name, "Deutsch".
ai-card-translation = 翻訳 · { $language }
ai-card-thinking = 考え中…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
   *[other] あなたのメール{ $count }通を参考
}
ai-card-copy = コピー
ai-card-again = もう一度試す
ai-card-close = 閉じる
ai-card-open-settings = 設定を開く
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = この会話を{ $provider }に送信します。送信先の利用規約が適用されます。確認は今回だけです。
ai-card-continue = 続ける
ai-card-cancel = キャンセル
ai-menu-summarize = 要約
ai-menu-translate = メッセージを翻訳
ai-menu-translate-to = 翻訳先を選ぶ…
ai-language-search = 言語を検索
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = 「{ $language }」に翻訳
ai-review-go = 実行

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = 文章作成サポート
ai-menu-write = 書く…
ai-menu-reply = 返信…
ai-menu-tone = トーンを変える…
ai-menu-ask = 指示する…
ai-menu-back = 戻る
ai-action-write = 書く
ai-action-reply = 返信
ai-action-improve = 改善
ai-action-fix-grammar = 文法を修正
ai-action-shorten = 短くする
ai-action-expand = 長くする
ai-action-ask = 指示
ai-tone-friendlier = より親しみやすく
ai-tone-more-formal = よりフォーマルに
ai-tone-more-direct = より率直に
ai-tone-more-confident = より自信をもって
ai-card-title = 文章作成サポート
ai-ask-write = 何を書きますか？
ai-ask-reply = 返信の内容は？（省略可）
ai-ask-ask = どう変えますか？
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = 承諾する
ai-chip-decline = 丁寧に断る
ai-chip-more-time = 時間をもらう
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = 書いた内容と返信先の会話を{ $provider }に送信します。送信先の利用規約が適用されます。確認は今回だけです。
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = 書いた内容、返信先の会話、そして書き方の例として過去に送信したメール最大10通を{ $provider }に送信します。送信先の利用規約が適用されます。確認は今回だけです。
ai-review-nothing = 先に何か書くか、変更するテキストを選択してください。
ai-review-replace = 置き換え
ai-review-insert = 挿入
ai-review-apply-tip = メッセージに入れる
ai-review-stop = 停止
ai-review-discard = 破棄

## What went wrong (`AiError`)

ai-error-not-set-up = 文章作成サポートはまだ準備されていません。「設定 › AI」でプロバイダとモデルを選んでください。
ai-error-bad-endpoint = そのアドレスは使えません。https://を使ってください。http://はこの{ -device }上でのみ使えます。
ai-error-unreachable = 応答がありません。モデルは実行中で、オンラインになっていますか？
ai-error-unauthorized = キーまたはサインインが拒否されました。
ai-error-rate-limited = プロバイダが混み合っているか、プランの上限に達しています。あとでもう一度お試しください。
ai-error-no-such-model = そのモデルは使えません。「設定 › AI」で別のモデルを選んでください。
ai-error-too-long = このモデルには長すぎます。
ai-error-provider = 今回はプロバイダが応答できませんでした。
ai-error-bad-answer = 答えを読み取れませんでした。
ai-error-cli-missing = Nimbraが探す場所にプログラムがインストールされていません。
ai-error-cli-signed-out = サインインしていません。ターミナルで開いて、先にサインインしてください。
ai-error-tool-refused = ツールを使おうとしたため、Nimbraが停止しました。
ai-error-cli-outdated = このバージョンはNimbraには古すぎます。アップデートしてから、もう一度お試しください。
ai-error-cli-extras = フックまたはMCPサーバーが設定されていて、Nimbraが止める前に動き出すおそれがあります。それらを削除するか、別のプロバイダを選んでください。
ai-error-timed-out = 時間内に応答がありませんでした。
ai-error-cancelled = 停止しました。

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = 回答が上限の{ $limit }トークンに達し、途中で止まりました。
ai-limit-change = 上限を変更
