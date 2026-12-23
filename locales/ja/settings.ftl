# Settings › General

settings-language = 言語
settings-language-detail = メニュー、設定、通知の言語です。「システム」を選ぶと、お使いの{ -device }で設定されている言語を使います。
settings-language-system = システム

# The sections, in the sidebar and as each page's title.
settings-tab-general = 一般
settings-tab-accounts = アカウント
settings-tab-appearance = 外観
settings-tab-reading = 閲覧
settings-tab-composing = 作成
settings-tab-notifications = 通知
settings-tab-privacy = プライバシーとセキュリティ
settings-tab-assistants = アシスタント MCP
settings-tab-shortcuts = ショートカット
settings-tab-about = 情報
settings-tab-diagnostics = 診断
settings-sections-a11y = 設定のセクション

settings-cancel = キャンセル

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = 名称未設定
settings-address-name-placeholder = 山田 太郎
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = 名前
settings-search = 設定を検索
settings-shortcuts-search = ショートカットを検索

# Settings search results.
settings-search-empty = 一致する設定はありません

# Settings › Diagnostics

settings-diagnostics-detail = Nimbraの状態をまとめたレポートです。読み込みが終わらないアカウントなどの問題の解決に役立ちます。レポートはこのコンピュータで作成され、送信またはコピーするまでどこにも送られません。アドレス、パスワード、サインイン情報は伏せられ、メールは一切含まれません。
settings-diagnostics-making = レポートを作成中…
settings-diagnostics-email = サポートにメール
# { $address } is support's email address.
settings-diagnostics-emailed = レポートを添付した{ $address }宛てのメッセージがメインウインドウで開いています。起きたことを書き添えて送信してください。
settings-diagnostics-copy = コピー
settings-diagnostics-copied = コピーしました。{ $address }宛てのメッセージか、GitHubの報告にペーストしてください。
settings-diagnostics-log = ログファイルを表示
settings-diagnostics-refresh = 更新
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Nimbraの状態をまとめたレポートです。読み込みが終わらないアカウントなどの問題の解決に役立ちます。レポートはこのコンピュータで作成され、送信またはコピーするまでどこにも送られません。
settings-diagnostics-private = アドレス、パスワード、サインイン情報は伏せられ、メールは一切含まれません。
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = レポート作成
settings-diagnostics-mailbox = 表示中のメールボックス
settings-diagnostics-state-sample = サンプルメール
settings-diagnostics-state-signed-out = サインアウト済み
settings-diagnostics-state-signing-in = サインイン中
settings-diagnostics-state-loading = 読み込み中
settings-diagnostics-state-loaded = 読み込み済み
settings-diagnostics-state-failed = 失敗
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
       *[other] サーバーを待機中（{ $count }回試行）
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = まだアカウントがありません
settings-diagnostics-shown = 表示中
settings-diagnostics-all-kept = すべて保存済み
settings-diagnostics-downloading = ダウンロード中
settings-diagnostics-paused = 一時停止中
settings-diagnostics-stopped = 停止
settings-diagnostics-not-started = 未開始
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
       *[other] { $count }件の会話
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = { $month }まで
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = 最後のエラー：{ $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = 送信待ち
settings-diagnostics-changes =
    { $n ->
       *[other] { $count }件の変更
    }
settings-diagnostics-stuck =
    { $n ->
       *[other] { $count }回続けて停止
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = 最後の試行：{ $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = ログ
settings-diagnostics-lines =
    { $n ->
       *[other] { $count }行
    }
settings-diagnostics-no-log = このシステムにはログがありません。
settings-diagnostics-log-empty = ログは空です。
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = 行を折り返す
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = ログを消去
settings-diagnostics-clear-title = ログを消去しますか？
settings-diagnostics-clear-detail = このコンピュータにあるNimbraのログが空になり、新しい行はここから記録されます。この操作は取り消せません。
settings-diagnostics-clear-confirm = 消去
settings-diagnostics-clear-failed = ログを消去できませんでした。

# Settings › Privacy & Security › Blocked senders

settings-blocked = ブロックした送信者
settings-blocked-what = その送信者からのメールは既読としてそのまま「ブロック中」ラベルに入り、通知されません。
settings-blocked-how = ブロックするには、その人のメッセージを開いて、そのメッセージの⋯メニューで「ブロック」を選択します。
settings-blocked-none = ブロックしている人はいません
settings-blocked-unblock = ブロック解除
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = なし

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOSでNimbraをデフォルトのメールアプリにできませんでした。しばらくしてからもう一度お試しください。
        [windows] WindowsでNimbraを既定のメールアプリにできませんでした。しばらくしてからもう一度お試しください。
       *[linux] システムでNimbraをデフォルトのメールアプリにできませんでした。しばらくしてからもう一度お試しください。
    }

# The dialog before removing an account.
settings-sign-out = サインアウト
# { $email } is the account's address.
settings-sign-out-title = { $email }からサインアウトしますか？
settings-sign-out-detail = Nimbraはこのアカウントからサインアウトし、そのメールをこの{ -device }から削除します。サーバー上のメールとほかのアカウントはそのまま残ります。
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = アカウントをオフにする
settings-account-turn-on = アカウントをオンにする
# The switch's tip when the account is the only one on.
settings-account-last-on = 少なくとも1つのアカウントはオンのままになります

# Settings › General

settings-login = ログイン時にNimbraを開く
settings-check-every = 新着メールを確認
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n }秒
settings-minutes = { $n }分
settings-save-to = 添付ファイルの保存先
settings-save-downloads = ダウンロード
# The choice that picks a folder (before one is picked).
settings-save-other = その他…
settings-save-ask = 毎回確認
# The button of the system's folder picker.
settings-save-choose = 選択
# { $folder } is the folder's name.
settings-save-ask-detail = ファイルごとに保存先を確認します。最初は{ $folder }が開きます。
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] メニューバーにNimbraを表示
       *[other] 通知領域にNimbraを常駐させる
    }
settings-tray-detail =
    { $os ->
        [macos] メニューバーのアイコンから、Nimbraを開いたり、新着メールを確認したり、終了したりできます。
       *[other] ウインドウを閉じてもNimbraは通知領域で動作を続け、新着メールを確認して通知します。終了するには、アイコンのメニューを使います。
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = お使いのデスクトップにはNimbraを常駐させる通知領域がないため、ウインドウを閉じるとNimbraは終了します。
settings-auto-update = 自動的にアップデート
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] 数時間ごとにnimbra.meで新しいバージョンを確認し、バックグラウンドでダウンロードしてから、再起動を求めます。確認の際にはリクエスト以外何も送信されません。
        [windows] 数時間ごとにGitHub上のNimbraのリリースで新しいバージョンを確認し、バックグラウンドでダウンロードしてから、再起動を求めます。確認の際にはリクエスト以外何も送信されません。
       *[linux] 数時間ごとにnimbra.meで新しいバージョンを確認してお知らせします。システムがNimbraのパッケージソースからインストールしたら、再起動してください。確認の際にはリクエスト以外何も送信されません。
    }
settings-mail-app = デフォルトのメールアプリ
settings-mail-app-make-default = デフォルトにする
settings-mail-app-windows = Windowsの設定が開きます。そこでメールにNimbraを選択してください。

# Settings › Accounts

settings-account-add = アカウントを追加
settings-no-account = アカウントはまだありません
settings-drag-to-reorder = ドラッグして並べ替え
# Tooltips of an account's photo.
settings-account-choose-picture = 画像を選択
settings-account-remove-picture = 画像を削除
settings-account-sign-in-again = もう一度サインイン
settings-account-sign-in-again-tip = 新しいパスワードまたはAPIキーでサインイン
# A Fastmail account's button, for a new API token.
settings-account-new-token = 新しいトークン
settings-account-new-token-tip = 新しいAPIトークンでサインイン
settings-account-photo-sign-in-tip = Microsoftの写真を表示するため
settings-account-photo-microsoft = Microsoftの写真を表示
settings-account-photo-microsoft-detail = Microsoftが写真を共有できるよう、上の「もう一度サインイン」をクリックしてください。それまでは、自分で画像を選択できます。
settings-account-photo-google = Googleの写真を表示
settings-account-photo-google-detail = このアカウントで、ブラウザで基本プロフィールへのアクセスを一度許可してください。
settings-account-photo-allow = 許可
settings-account-photo-letter = 写真ではなく文字が表示されていますか？
settings-account-photo-letter-detail = Googleはすべてのアプリにこの画像を渡します。ご自身の写真を表示するには、NimbraのGoogle CloudプロジェクトでPeople APIが有効になっている必要があります。
settings-account-photo-check-again = もう一度確認
settings-account-photo-none = Googleにはこのアカウントの写真がありません
settings-account-photo-none-detail = 写真を設定している場合は、Workspaceの管理者がアプリへの公開を制限している可能性があります。

# Settings › Appearance

settings-theme = テーマ
settings-theme-system = システム
settings-theme-light = ライト
settings-theme-dark = ダーク
settings-colors = カラー
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = カスタム
settings-custom-start = 元にするセット
settings-custom-start-detail = セットのライトとダークの色をコピーし、そこから変更します
settings-custom-start-pick = 選択…
settings-custom-editing = 編集中
settings-custom-editing-detail = ライトとダークのテーマにはそれぞれ独自の色があります
settings-custom-background = 背景
settings-custom-text = テキスト
settings-custom-sidebar = サイドバー
settings-custom-sidebar-text = サイドバーのテキスト
settings-custom-icons = サイドバーのアイコン
settings-custom-icons-detail = フォルダとラベルをそれぞれの色で、またはすべてサイドバーのテキストの色で表示
settings-custom-icons-color = マルチカラー
settings-custom-icons-plain = 単色
settings-custom-accent = アクセント
settings-custom-gradient-end = グラデーションの終点
settings-custom-alert = 削除と警告
settings-custom-star = スターとリマインダー
settings-custom-done = 完了
settings-custom-hex-detail = 16進カラー、またはこれらから選択
settings-custom-low-contrast = 背景によっては読みにくいテキストがあります
settings-custom-send = 送信
settings-interface-size = インターフェイスのサイズ
settings-interface-size-detail = Nimbraのウインドウ内のすべて（{ -alt }{ -mod }+と{ -alt }{ -mod }−）
settings-follow-text-size = システムの文字サイズに合わせる
settings-follow-text-size-detail = システムのアクセシビリティ設定の文字サイズに合わせてインターフェイスのサイズが大きくなります
settings-text-size = メールの文字サイズ
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = メール本文の文字：{ $size }（{ -mod }+と{ -mod }−）
settings-contrast = コントラスト
settings-contrast-detail = 高くすると文字と境界線がよりはっきり描かれます。システムはシステムのアクセシビリティ設定に従います。
settings-contrast-system = システム
settings-contrast-increased = 高く
settings-scrollbars = スクロールバーを表示
settings-scrollbars-detail = スクロールするリストやメールの横にバーを表示します。位置がわかり、ドラッグして移動できます。
settings-app-icon = アプリのアイコン
settings-inbox-type = 受信ボックスの種類
settings-inbox-default = デフォルト
settings-inbox-starred-first = スター付きを先頭に
settings-reading-pane = 閲覧ウインドウ
settings-pane-right = リストの右
settings-pane-no-split = 分割しない
settings-density = 表示密度
settings-density-default = デフォルト
settings-density-comfortable = ゆったり
settings-density-compact = コンパクト
settings-separation = メッセージの区切り
settings-separation-none = なし
settings-separation-lines = 線
settings-separation-stripes = 縞模様
settings-subject-own-line = 件名を別の行に表示
settings-subject-own-line-detail = メッセージリストで、メールの冒頭を件名の下に表示します。
settings-two-line-preview = プレビューを2行で表示
settings-two-line-preview-detail = 件名の下に、メールの冒頭を1行分の高さで2行表示します。
settings-unread-stand-out = 未読メールを目立たせる
settings-unread-stand-out-detail = 未読メールを太字に、既読メールを控えめにします。
settings-account-colors = アカウントの色
settings-account-colors-detail = 「すべての受信ボックス」など複数アカウントの一覧で、各メールの左に細いバーでアカウントの色を表示します。
settings-inbox-zero = インボックスゼロ
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = 太陽と月
settings-inbox-zero-classic = クラシック
settings-row-buttons = 会話のボタン（最大4つ）
settings-row-button-done = 完了にする
settings-row-button-snooze = スヌーズ
settings-row-button-remind = 返信がなければリマインド
settings-row-button-read = 既読または未読にする
settings-row-button-star = スター
settings-row-button-trash = ゴミ箱に移動
settings-row-button-spam = 迷惑メールを報告
settings-newest-first = 新しいメッセージを先頭に
settings-newest-first-detail = 会話を開くと、最新のメッセージがいちばん上に表示されます。
settings-conversations = メッセージを会話にまとめる
settings-conversations-detail = 返信を1行にまとめて表示します。オフにすると、メールを1通ずつ表示します。
settings-pictures = プロフィール画像

# The mail text size's names, in Settings and over each message.
settings-text-size-small = 小
settings-text-size-default = デフォルト
settings-text-size-medium = 中
settings-text-size-large = 大
settings-text-size-extra-large = 特大
settings-text-size-huge = 超特大
settings-text-size-largest = 最大
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = 文字サイズ：{ $size }
settings-text-size-back-to-default = デフォルトに戻す

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = 自動
settings-app-icon-nimbra-light = Nimbra ライト
settings-app-icon-nimbra-dark = Nimbra ダーク
settings-app-icon-daybreak = 夜明け
settings-app-icon-borealis = オーロラ
settings-app-icon-ember = 残り火
settings-app-icon-tide = 潮
settings-app-icon-graphite = グラファイト
settings-app-icon-paper = 紙
settings-app-icon-full-moon = 満月
settings-app-icon-synthwave = シンセウェーブ
settings-app-icon-sakura = 桜
settings-app-icon-spectrum = スペクトル
settings-app-icon-luxe = リュクス
settings-app-icon-blue-moon = ブルームーン
settings-app-icon-lunar-tide = 月の潮
settings-app-icon-starlight = 星明かり
settings-app-icon-detail = Nimbraを閉じているときも{ -dock }に表示されます。

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = 連絡先
settings-apple-contacts = Apple連絡先
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = もう一度試す
settings-contacts-allow = アクセスを許可
settings-contacts-open-settings = システム設定を開く
settings-encrypted-dns = 暗号化DNS
settings-encrypted-dns-detail = 画像の検索はHTTPS経由で1.1.1.1に送られます。

# Settings › Reading

settings-mark-read = 既読にする
settings-mark-read-opened = 開いたとき
settings-mark-read-after =
    { $n ->
       *[other] { $n }秒後
    }
settings-mark-read-manually = 手動
settings-space-next-unread = スペースキーで次の未読を開く
settings-space-next-unread-detail = メッセージの最後でスペースキーを押すと、次の未読の会話に移動します。
settings-original = オリジナルのフォーマットで表示
settings-original-detail = ⇧Vを押すと、1件のメッセージだけ切り替えられます。
settings-images = リモート画像を読み込む
settings-images-detail = 画像を読み込むと、メールを開いたことが送信者に伝わる場合があります。
settings-images-from = 常に画像を読み込む送信者
settings-images-from-what = 画像をオフにしていても、メールが本人からと確認できれば、リモート画像が読み込まれます。
settings-images-from-how = 送信者やドメインを追加するには、そのメールの「画像を読み込む」の下にある「常に読み込む」を選びます。
settings-images-from-none = まだいません
settings-images-from-remove = 削除
settings-reader-images = リーダー表示で画像を表示
settings-reader-images-detail = オフにすると文章に集中して読めます。画像はメールごとに表示できます。
settings-dark-emails = ダークテーマでメールを暗くする
settings-dark-emails-detail = 写真の色はそのままです。

# Settings › Composing

settings-undo-send = 送信取り消し
settings-undo-send-off = オフ
settings-quote = 返信に元のメッセージを含める
settings-done-after-answer = 返信または転送後に完了にする
settings-done-after-answer-detail = 送信されると、「完了」と同じように会話が受信ボックスから消えます。
settings-send-from = 新規メッセージの送信元
settings-send-from-detail = 「すべての受信ボックス」とほかのアプリからのリンクで使われます。個別のアカウントでは、そのアカウントのアドレスが使われます。

# Settings › Composing › Addresses

settings-addresses = アドレス
settings-addresses-no-account = ほかのアドレスから送信するには、アカウントを追加してください。
settings-addresses-account = アカウント
settings-addresses-account-gmail = Gmailに登録されている、このアカウントの送信元アドレスです。
settings-addresses-account-jmap = サーバーに登録されている、このアカウントの送信元アドレスと、追加したアドレスです。
settings-addresses-account-other = このアカウントで使うほかの送信元アドレスです。返信は、元のメッセージの宛先だったアドレスから送信されます。
settings-addresses-name = 名前
settings-addresses-name-detail = このアドレスからのメールには、「山田 太郎 <taro@yamada.jp>」のように名前が付きます。空欄にするとアドレスのみで送信します。
settings-always-bcc = 常にBcc
settings-always-bcc-detail = このアカウントから送るすべてのメッセージ（返信と転送も）は、これらのアドレスにBccで届きます。カンマで区切ってください。メッセージごとにBcc欄から外せます。
# { $address } is where replies go.
settings-addresses-reply-to = 返信先：{ $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Gmailから
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = { $server }経由
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = { $server }から
settings-addresses-gmail-default = Gmailと同じく、新規メッセージはこのアドレスから送信されます。
settings-addresses-remove = アドレスを削除
settings-addresses-unaligned = Gmailは自身のサーバーからこのアドレスで送信するため、一部の受信者には迷惑メールとして扱われる可能性があります。Gmailで、このアドレス独自のSMTPサーバー経由で送信するよう設定するか、ドメインのSPFとDKIMにGmailを追加してください。
settings-addresses-add-gmail = アドレスを追加
settings-addresses-add-gmail-detail = Gmailが最初に本人のアドレスか確認します。準備ができるとNimbraに反映されます。
settings-addresses-open-gmail = Gmailの設定を開く
settings-addresses-add = 追加
# Under the card of addresses.
settings-addresses-caption-gmail = これらはGmailの送信元アドレスの設定から取得され、Gmailと同期されます。Gmailは確認済みのアドレスからのみ送信します。
settings-addresses-caption-jmap = 先にプロバイダの設定でアドレスをIDとして追加してください。準備ができるとNimbraに反映されます。入力したアドレスからは、IDで扱われる場合にのみ送信します。
settings-addresses-caption-other = 先にメールプロバイダでアドレスを設定してください。Nimbraはこのアカウントのサーバー経由で送信します。アドレスを認識しないサーバーは、メッセージを拒否するか、アカウント自体のアドレスから送信することがあります。
# Why an address typed in could not be added.
settings-addresses-not-an-address = メールアドレスではありません。
settings-addresses-own-address = それはアカウント自体のアドレスです。
settings-addresses-already-there = そのアドレスはすでにあります。

# Settings › Composing › Signatures

settings-signatures = 署名
settings-signatures-by-address = アドレスごとの署名
settings-signature-gmail-own = このアドレスにはGmailの署名があります。アカウントのデフォルトとして使えます。
settings-signature-use-gmail = Gmailの署名を使う
settings-signature-use-gmail-tip = このアドレスのGmailの署名を追加します
settings-signature-account-default = アカウントのデフォルト
settings-signature-none = 署名なし
settings-signatures-no-account = 署名を設定するには、アカウントを追加してください。
settings-signatures-account = 各アカウントの署名と、すべてのアカウントで共有する署名です。
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = 1つのアカウントで使える署名は{ $n }個までです。
settings-signature-new = 新規署名
settings-signature-sent-with = Nimbra から送信
# Beside the default signature, and its badge.
settings-signature-default = デフォルト
settings-signature-make-default = デフォルトにする
settings-signature-none-detail-empty = このアカウントのメッセージには署名がありません。「新規署名」で作成してください。
settings-signature-none-detail = このアカウントのメッセージは署名なしで始まります。必要なときに作成画面で選択してください。
settings-signature-shared = すべてのアカウントで使う
settings-signature-shared-detail = すべてのアカウントで同じ署名を使います。ここでの変更はすべてに反映されます。
# Over the signature's name field (shown in capitals).
settings-signature-name = 名前
settings-signature-delete = 署名を削除
# The editor's three forms.
settings-signature-text = テキスト
settings-signature-html = HTML
settings-signature-preview = プレビュー
settings-signature-mode-a11y = 署名の形式
settings-signature-text-hint = メッセージと同じように書式を設定できます：{ -mod }B、{ -mod }I、{ -mod }U、リンクは{ -mod }K。
settings-signature-html-hint = 保存時にスクリプト、フォーム、安全でないリンクは取り除かれます。
settings-signature-preview-hint = 画像はこの{ -device }に保存されます。
settings-signature-refresh-images = 画像を更新
settings-signature-ai-tip = 文章作成サポートで作成
settings-signature-ai-placeholder = 署名の内容を入力：名前、役職、電話番号、リンク…
settings-signature-ai-change = 変更を依頼：小さく、リンクを追加、2列に…
settings-signature-ai-hint = 入れたい内容を伝えてください：名前、役職、会社、電話番号、ウェブサイト、色。ロゴは https:// のアドレスを指定してください。回答ごとに署名が置き換わり、「取り消す」で前の署名に戻せます。
settings-signature-ai-go = 作成
settings-signature-ai-stop = 停止
settings-signature-ai-writing = 署名を作成中…
settings-signature-ai-notice = 依頼内容と現在の署名が { $provider } に送られ、その規約が適用されます。確認は一度だけです。
settings-signature-ai-undo = 取り消す
settings-signature-ai-undo-tip = 文章作成サポートが変更する前の署名に戻す
settings-signature-html-only = この署名には、テキストエディタで保持できないHTMLが含まれています。HTMLで編集してください。
settings-signature-edit-html = HTMLで編集
settings-signature-empty = この署名は空です。
settings-signature-placeholder = 署名を入力…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = 画像
settings-signature-picture-detail = ロゴや写真：PNG、JPEG、GIF、WebP。添付ファイルではなく、各メッセージの中に入ります。カーソルの位置に入ります。ドラッグで移動、クリックでサイズを変更できます。
settings-signature-picture-add = 画像を追加…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = 追加中…
# The Open dialog's button.
settings-signature-picture-prompt = 選択
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = ファイルを読み込めませんでした。
settings-signature-picture-too-large = このファイルは10 MBを超えています。もっと小さいファイルを選んでください。
settings-signature-picture-not-picture = Nimbraはこのファイルを使用できません。PNG、JPEG、GIF、WebPの画像を選んでください。
settings-signature-picture-too-detailed = この画像は署名には細かすぎます。シンプルなロゴがおすすめです。
settings-signature-picture-not-saved = 画像をこの{ -device }に保存できませんでした。

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = 「{ $name }」を削除しますか？
settings-signature-delete-shared = 共有されている署名のため、すべてのアカウントから削除されます。送信済みのメッセージと下書きはそのまま残ります。
settings-signature-delete-detail = 新規メッセージでは使えなくなります。送信済みのメッセージと下書きはそのまま残ります。
settings-signature-delete-confirm = 削除

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = キー配置
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
       *[other] { $preset }から{ $n }個変更済み
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = すべてのショートカットをリセットしますか？
settings-shortcuts-reset-confirm = リセット
settings-shortcuts-reset-own =
    { $n ->
       *[other] 変更した{ $n }個のショートカットが元のキーに戻ります。
    }
settings-shortcuts-reset-to =
    { $n ->
       *[other] 変更した{ $n }個のショートカットが{ $preset }のキーに戻ります。
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = { $preset }のショートカットを使いますか？
settings-shortcuts-preset-confirm = { $preset }のキーを使う
settings-shortcuts-preset-detail =
    { $n ->
       *[other] 変更した{ $n }個のショートカットも{ $preset }のキーになります。
    }

# Settings › Notifications

settings-notify = 新着メールを通知
settings-mute-new-mail = 新着メールの通知をミュート
settings-mute-spaces = スペースをミュート
# Under a switch the system's settings keep from working.
settings-notifications-blocked = { -notification-settings }でNimbraの通知がオフになっています。
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = テストを送信
settings-notification-testing = システムを待っています…
settings-notification-failed = 通知を送信できませんでした。システム設定を確認してください。
settings-guide-ask = 新着メールの通知を許可
settings-guide-ask-detail = Nimbraが通知を送信してよいか、{ -device }から確認が表示されます。
settings-guide-allow = 許可をリクエスト
settings-guide-prompt = 許可を待っています
settings-guide-prompt-detail = { -os }の通知リクエストで「許可」を選択してください。
settings-guide-checking = 通知設定を確認しています…
settings-guide-bundle = 通知を設定するにはNimbra.appを開いてください。
settings-guide-unavailable = 通知設定にアクセスできませんでした
settings-guide-manual = システム設定 › 通知 › Nimbraを開き、ここに戻ってください。
settings-guide-blocked = この{ -device }ではNimbraの通知がオフになっています
settings-guide-still-blocked = システム設定で通知がまだオフです
settings-guide-still-quiet = システム設定でバナーがまだオフです
settings-guide-allow-detail = システム設定 › 通知 › Nimbraで「通知を許可」をオンにしてください。テストするにはここに戻ってください。
settings-guide-quiet = バナーがオフです
settings-guide-banner-detail = システム設定 › 通知 › Nimbraで「バナー」または「通知パネル」を選択してください。テストするにはここに戻ってください。
settings-guide-open = システム設定を開く
settings-guide-check = もう一度確認
settings-guide-ready = 通知は許可されています
settings-guide-sample = これはNimbraからのテスト通知です。
settings-guide-test-detail = メールを使わずにテストバナーを送信します。
settings-guide-confirm = テストバナーは表示されましたか？
settings-guide-seen = はい、表示されました
settings-guide-not-seen = いいえ
settings-guide-done = 通知は機能しています
settings-guide-missing = 集中モードとバナーの設定を確認
settings-guide-focus = コントロールセンターで、集中モードがNimbraを消音していないか確認してください。システム設定 › 通知 › Nimbraで「バナー」または「通知パネル」を選択してから、もう一度お試しください。
settings-notify-about = 通知の対象
settings-notify-inbox = 受信ボックス
settings-notify-all-folders = すべてのフォルダ
settings-notify-all-folders-detail = 自分で作成したフォルダとラベルも含みます。迷惑メール、ゴミ箱、送信済みは対象外です。
settings-sound = サウンドを再生
settings-sound-hear = 再生
settings-notification-pictures = 送信者の画像を表示
settings-notification-buttons = 通知のボタン
settings-badge = アプリアイコンにバッジを表示
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = メニューバーに未読数を表示
settings-menu-bar-count-off = 使用するには、「一般」で「メニューバーにNimbraを表示」をオンにしてください。
settings-badge-counts = バッジの数
settings-badge-spaces = バッジに含めるスペース

# Settings › Privacy & Security

settings-mail-here = この{ -device }上のメール
settings-keep-mail = この{ -device }にメールを保存する期間
settings-keep-mail-every = すべてのアカウントに適用されます。アカウントごとの設定は「アカウント」の各ページで選べます。
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
       *[other] { $n }週間
    }
settings-keep-months =
    { $n ->
       *[other] { $n }か月
    }
settings-keep-years =
    { $n ->
       *[other] { $n }年
    }
settings-keep-everything = すべて
settings-clear = この{ -device }に保存されたメールを消去
settings-clear-detail = メールはサーバーに残り、必要に応じて再ダウンロードされます。
settings-clear-detail-contacts = メールはサーバーに残り、必要に応じて再ダウンロードされます。NimbraがApple連絡先から保存したデータも削除され、Apple連絡先はオフになります。
settings-clear-button = 消去
# Privacy's Clear: every account's mail.
settings-clear-all-button = すべて消去
# The Clear button once clicked, asking for a second click.
settings-clear-armed = もう一度クリックして消去
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = この{ -device }で使用中
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
       *[other] { $messages }（{ $accounts }件のアカウント）
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
       *[other] { $count }件のメッセージ
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = このアカウント · { $size }
settings-storage-other-accounts = ほかのアカウント · { $size }
settings-storage-other-apps = ほかのアプリ · { $size }
settings-storage-free = 空き · { $total }中{ $free }
settings-usage-counts = 匿名の利用カウント
settings-usage-counts-detail = 起動ごとに、アプリと{ -os }のバージョンを添えたカウントを1つ送信します。ID、アドレス、メールに関する情報は一切含まれません。Nimbraの利用者数を知るためのものです。
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = ディスク上で暗号化
settings-fact-encrypted-detail =
    { $os ->
        [macos] この{ -device }上のメールは、キーチェーンにのみ保存された鍵でロックされます。
        [windows] この{ -device }上のメールは、Windows資格情報マネージャーにのみ保存された鍵でロックされます。
       *[linux] この{ -device }上のメールは、ログインキーリングにのみ保存された鍵でロックされます。
    }
settings-fact-sign-ins =
    { $os ->
        [macos] サインイン情報はキーチェーンに
        [windows] サインイン情報は資格情報マネージャーに
       *[linux] サインイン情報はキーリングに
    }
settings-fact-sign-ins-detail = パスワードとサインイン情報がファイルに書き込まれることはありません。
settings-fact-scopes = 必要な権限のみ
settings-fact-scopes-detail = Nimbraが求めるのは、読み取り、整理、送信の権限です。完全な削除は一度だけ許可を求めます。
settings-fact-safe = メールを安全に表示
settings-fact-safe-detail = スクリプトは実行されず、リンクはブラウザで開きます。メールを開いたことが送信者に伝わる可能性のあるリモート画像は、「設定 › 閲覧」で選択できます。
settings-shortcuts-how = ショートカットをクリックして変更します。escキーでキャンセルします。
settings-shortcuts-search-clear = 消去
settings-shortcuts-no-match = 一致するショートカットはありません
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = 「{ $query }」という名前のものはありません。別の語句をお試しください。
settings-shortcuts-reset-all = すべてのショートカットをリセット
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = ショートカットを入力
settings-shortcuts-no-key = キーなし
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = リセット
settings-shortcuts-replace = 置き換える
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one }と{ $two }
settings-shortcuts-more = { $one }、{ $two }、ほか{ $n }個
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = このキー（{ $key }）は現在{ $names }に使われています。元に戻しますか？
settings-shortcuts-replace-question = { $key }は{ $names }に使われています。置き換えますか？
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] メッセージに文字が入力されないよう、ここでは⌘または⌃と組み合わせたキーを使ってください。
       *[other] メッセージに文字が入力されないよう、ここではCtrlと組み合わせたキーを使ってください。
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key }は{ $name }に使われているため、変更できません。

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = バージョン { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = バージョン { $version } · { $status }
settings-about-restart = 再起動してアップデート
settings-about-update-now = 今すぐアップデート
settings-about-updating = アップデート中…
settings-about-check = アップデートを確認
settings-about-checking = 確認中…
settings-about-website = Webサイトを見る
# Opens the newsletter question again.
settings-about-news = Nimbraのお知らせを受け取る
settings-about-privacy = プライバシー
settings-about-terms = 利用規約

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = 連絡先にある、その人のカードの写真です。この{ -device }上で読み取られ、どこにも送信されません。
settings-source-business = 企業ロゴ
settings-source-business-detail = 企業自身のロゴです。その企業から送られたことが証明されたメールにのみ表示されます。
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = Gravatarで設定された画像です。Gravatarには相手のアドレスのハッシュ（アドレスと照合可能）と、お使いのIPアドレスが送られます。
settings-source-website = Webサイトのアイコン
settings-source-website-detail = 送信者の企業のWebサイトのアイコンです。そのWebサイトにはお使いのIPアドレスが伝わります。
settings-source-google = Googleのアイコン
settings-source-google-detail = Googleが保存しているものと同じアイコンです。アプリからのアクセスを拒否するWebサイト向けです。Googleには送信者のドメインとお使いのIPアドレスが伝わります。
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = 画像
settings-signature-image-alt = 画像：{ $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = アカウントを編集
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = 名前
settings-account-nickname-detail = サイドバーでアドレスの代わりに表示されます。送信されることはありません。
settings-account-color = カラー
settings-account-color-detail = このアカウントの表示中、サイドバーの選択をこの色で示します。
settings-account-avatar-color = アバターの色
settings-account-avatar-color-detail = 写真がない場所でイニシャルの背景に使われます。自分のメールにも反映されます。
settings-mailbox-behaviors = メールボックスの動作
settings-mailbox-behavior = メールボックスの動作
settings-mailbox-archive = アーカイブ
settings-mailbox-trash = ゴミ箱
settings-mailbox-spam = 迷惑メール
settings-mailbox-sent = 送信済み
settings-mailbox-drafts = 下書き
settings-mailbox-server = サーバーの既定
settings-mailbox-default = { $name }（既定）
settings-mailbox-all-mail = すべてのメール
settings-mailbox-gmail-detail = アーカイブ時にラベルを付けることもできます。ゴミ箱、迷惑メール、送信済み、下書きは Gmail のものが使われます。
settings-mailbox-missing = 選んだフォルダがサーバーにないため、既定のものが使われます。
settings-mailbox-emptied = 空にすると、このフォルダ内のすべてが完全に削除されます。
settings-mailbox-trash-title = 「{ $folder }」をゴミ箱として使いますか？
settings-mailbox-spam-title = 「{ $folder }」を迷惑メールとして使いますか？
settings-mailbox-use-trash = ゴミ箱として使う
settings-mailbox-use-spam = 迷惑メールとして使う
# The group title above signing in again.
settings-account-sign-in = サインイン
settings-account-change-servers = サーバを変更
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = 受信 { $incoming }、送信 { $outgoing }。サーバやパスワードを変更すると、Nimbra が確認してから保存します。
settings-account-token-detail = Fastmail の API トークンでサインインします。古いものが使えなくなったら新しく作成してください。
settings-account-password-detail = パスワードまたは API キーでサインインします。
settings-account-sign-in-microsoft = ブラウザで Microsoft にサインインします。
settings-account-sign-in-google = ブラウザで Google にサインインします。
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = 共有メールボックス
settings-account-shared-detail = Microsoft 365 でフル アクセス権を持つメールボックス (support@ など) です。サイドバーの「共有」の下に表示されます。
settings-account-shared-add = 追加
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = 確認中…
settings-account-shared-remove = 共有メールボックスを削除
# The group title above the account's mail on this device.
settings-account-storage = ストレージ
settings-account-storage-here = この{ -device }上
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }、{ $date }から保存
settings-account-storage-nothing = まだ何も保存されていません
settings-account-clear = このアカウントのメールを消去
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = 約{ $size }の空きができます。メールはサーバーに残り、必要に応じて再ダウンロードされます。アカウントはサインインしたままです。

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = 読み込み中…
settings-assistants-on = アシスタントにNimbraの使用を許可
settings-assistants-on-detail = Claude、CursorなどMCPに対応したアプリは、下で許可したアカウントにアクセスできます。アカウントごとにレベルを選ぶまで、何も共有されません。
settings-assistants-accounts = アカウント
settings-assistants-live = 現在Nimbraを使用中
settings-assistants-off = オフ
settings-assistants-read = 読み取り
settings-assistants-triage = 整理
settings-assistants-drafts = 下書き
settings-assistants-send = 送信
settings-assistants-off-detail = アシスタントはこのアカウントを見ることができません。
settings-assistants-read-detail = アシスタントはメールと添付ファイルを検索して読むことができます。
settings-assistants-triage-detail = さらに、アーカイブ、ゴミ箱への移動、スターやラベルを付ける、既読・未読にする操作もできます。
settings-assistants-drafts-detail = さらに、下書きも作成できます。下書きは「下書き」に保存されるだけです。
settings-assistants-send-detail = さらに、下書きの送信を依頼できます。Nimbraがメッセージを1通ずつ表示し、あなたが承認したときだけ送信されます。
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = この{ -device }上のファイル
settings-assistants-files-label = 下書きへの添付
settings-assistants-files-none = なし
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = フォルダを選択…
settings-assistants-files-any = すべてのファイル
settings-assistants-files-none-detail = アシスタントが添付できるのは、メール内のファイルと、アシスタント自身が書いたテキストファイルだけです。
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = { $folder } とその中のフォルダにあるファイル。
settings-assistants-files-any-detail = 開くことができるすべてのファイル。ただし、隠しファイルと、システムやアプリが自分用に保管しているものは除きます。
settings-assistants-files-any-warning = アシスタントは、メールに指示された場合でも、あなたのどのファイルでも下書きに添付できます。送信する前にすべてのファイルを確認してください。
# The button of the system's folder picker.
settings-assistants-files-choose = 許可
settings-assistants-connect-title = アシスタントを接続
settings-assistants-claude-code = ターミナルでこれを一度実行すると、Claude CodeにNimbraが追加されます。
settings-assistants-copy = コピー
settings-assistants-copied = コピーしました。アシスタントが求める場所に貼り付けてください。
settings-assistants-connect = 接続
settings-assistants-disconnect = 接続解除
settings-assistants-connected = { $name }はNimbraに接続されています。
settings-assistants-not-connected = { $name }の設定にNimbraを追加します。
settings-assistants-not-installed = { $name }はまだこのコンピュータに設定されていません。
settings-assistants-restart-app = 接続しました。アプリを再起動すると、Nimbraが表示されます。
settings-assistants-removed = 接続を解除しました。
settings-assistants-status-connected = 接続済み
settings-assistants-status-ready = 未接続
settings-assistants-status-missing = 未インストール
settings-assistants-other = ほかのアプリ
settings-assistants-other-detail = ローカルのMCPサーバーを実行するアプリには、このコマンドを指定してください。
settings-assistants-clients = 応答したアシスタント
settings-assistants-allowed = 許可済み
settings-assistants-refused = 不許可
settings-assistants-forget = 削除
settings-assistants-activity = 最近のアクティビティ
settings-assistants-activity-all = すべてのアクティビティ
settings-assistants-clear = アクティビティを消去
settings-assistants-clear-detail = アシスタントが行った操作の記録を削除します。行われた操作そのものは元に戻りません。
settings-assistants-clear-button = 消去
settings-assistants-clear-armed = もう一度クリックして消去
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }がアカウントを確認しました
settings-assistants-did-mailboxes = { $name }がメールボックスを一覧表示しました
settings-assistants-did-list = { $name }が会話を一覧表示しました
settings-assistants-did-search = { $name }がメールを検索しました
settings-assistants-did-read = { $name }が会話を読みました
settings-assistants-did-open = { $name }が開いているメールを確認しました
settings-assistants-did-attachments = { $name }が添付ファイルを確認しました
settings-assistants-did-change = { $name }が会話を整理しました
settings-assistants-did-draft = { $name }が下書きを作成しました
settings-assistants-did-edit-draft = { $name }が下書きを編集しました
settings-assistants-did-delete-draft = { $name }が下書きを削除しました
settings-assistants-did-send = { $name }が下書きの送信を依頼しました
settings-assistants-no-activity = まだありません。
settings-assistants-was-refused = 拒否
settings-assistants-failed = 失敗
settings-assistants-facts = プライバシーと安全性
settings-assistants-fact-provider-title = メールはアシスタントの提供元に送られます
settings-assistants-fact-provider = アシスタントが読んだメールは、その提供元の規約に従って扱われます。Nimbraがあなたのメールを学習に使うことはありません。
settings-assistants-fact-send-title = すべてのメッセージをあなたが承認します
settings-assistants-fact-send = Nimbraであなたが承認しない限り、何も送信されません。送信後も数秒間は取り消せます。
settings-assistants-fact-never-title = 一部の操作はできません
settings-assistants-fact-never = アシスタントは、メールを完全に削除したり、フィルタや設定を変更したり、サインイン情報を見たりすることはできません。
settings-assistants-fact-injection-title = メールに指示が含まれていることがあります
settings-assistants-fact-injection = メールがアシスタントに指示を与えようとすることがあります。各アカウントには必要なレベルだけを与えてください。
settings-sidebar = サイドバー
settings-sidebar-inbox-stays = アカウントが1つの場合は受信ボックスへの入り口なので、表示されたままです。
settings-sidebar-hidden-row = 非表示のメールボックスの行を表示
settings-sidebar-hidden-row-detail = セクションの最後に「4件を非表示」を表示し、一時的に表示できます。オフにした場合は、ここで再び表示できます。
settings-smime = S/MIME
settings-smime-certificate = 証明書
settings-smime-certificate-detail = メールに署名し、あなた宛てに暗号化されたメールを読めるようにします。証明書を.p12または.pfxファイルとして読み込んでください。
settings-smime-import = 読み込む…
settings-smime-import-prompt = 読み込む
settings-smime-import-button = 読み込む
settings-smime-cancel = キャンセル
settings-smime-password = { $file }のパスワード
settings-smime-password-detail = ファイルを書き出したときのパスワードです。Nimbraは証明書を{ -secrets }に保管し、ファイルやそのパスワードは保管しません。
settings-smime-password-placeholder = パスワード
settings-smime-issued = 発行元: { $issuer }、有効期限: { $date }
settings-smime-remove = 削除
settings-smime-remove-ask = { $address }の証明書を削除しますか？
settings-smime-remove-detail = もう一度読み込むまで、この証明書宛てに暗号化されたメールはこの{ -device }で開けません。
settings-smime-sign = 新規メッセージに署名
settings-smime-sign-detail = メッセージがあなたからのもので、変更されていないことを受信者が確認できます。
settings-smime-encrypt = 新規メッセージを暗号化
settings-smime-encrypt-detail = 証明書を持つ受信者だけが読めます。受信者から署名付きメールが届くと、Nimbraはその受信者の証明書を取得します。
settings-smime-unreadable = ファイルを読み取れませんでした。
settings-smime-wrong-password = このパスワードではファイルを開けません。
settings-smime-no-key = ファイルに証明書はありますが、秘密鍵がありません。鍵を含めてもう一度書き出してください。
settings-smime-not-for-mail = この証明書はメールの署名や暗号化用ではありません。
settings-smime-not-for-address = この証明書はこのアカウントとは別のアドレスのものです。
settings-smime-expired = この証明書は有効期限が切れています。
settings-smime-keychain = 証明書を{ -secrets }に保存できませんでした。
settings-openpgp = OpenPGP
settings-openpgp-key = 鍵
settings-openpgp-key-detail = メールに署名し、あなた宛てに暗号化されたメールを読めるようにします。鍵を作成するか、お持ちの鍵を.asc、.gpg、.keyファイルとして読み込んでください。
settings-openpgp-create = 鍵を作成
settings-openpgp-creating = 作成中…
settings-openpgp-import = 読み込む…
settings-openpgp-import-prompt = 読み込む
settings-openpgp-import-button = 読み込む
settings-openpgp-cancel = キャンセル
settings-openpgp-passphrase = { $file }のパスフレーズ
settings-openpgp-passphrase-detail = この鍵はパスフレーズで保護されています。Nimbraはパスフレーズを一度だけ尋ね、鍵を{ -secrets }に保管します。ファイルやそのパスフレーズは保管しません。
settings-openpgp-passphrase-placeholder = パスフレーズ
settings-openpgp-fingerprint = フィンガープリント { $fingerprint }
settings-openpgp-details = { $algorithm }、作成日: { $created }
settings-openpgp-details-expires = { $algorithm }、作成日: { $created }、有効期限: { $expires }
settings-openpgp-public = 公開鍵
settings-openpgp-public-detail = 共有すると、相手があなた宛てのメールを暗号化したり、あなたの署名を確認したりできます。
settings-openpgp-export = 書き出す…
settings-openpgp-backup = 秘密鍵をバックアップ
settings-openpgp-backup-detail = このファイルがあれば誰でも、あなた宛てに暗号化されたメールを読み、あなたとして署名できます。安全な場所に保管してください。
settings-openpgp-backup-button = バックアップ…
settings-openpgp-backup-passphrase = バックアップのパスフレーズ
settings-openpgp-backup-passphrase-detail = ファイルを保護します。鍵をもう一度読み込むときに必要です。空のままにすると、パスフレーズなしで鍵を保存します。
settings-openpgp-backup-file = secret
settings-openpgp-save = 保存…
settings-openpgp-saved = 「{ $name }」を保存しました。
settings-openpgp-not-saved = ファイルを保存できませんでした：{ $error }
settings-openpgp-remove = 削除
settings-openpgp-remove-ask = { $address }のOpenPGP鍵を削除しますか？
settings-openpgp-remove-detail = もう一度読み込むまで、この鍵宛てに暗号化されたメールはこの{ -device }で開けません。これが唯一のコピーなら、先にバックアップしてください。
settings-openpgp-scheme = 新規メールで使用
settings-openpgp-scheme-detail = このアカウントにはS/MIME証明書とOpenPGP鍵があります。新規メッセージの署名と暗号化に使う方を選んでください。
settings-openpgp-sign = 新規メッセージにOpenPGPで署名
settings-openpgp-sign-detail = メッセージがあなたからのもので、変更されていないことを受信者が確認できます。
settings-openpgp-encrypt = 新規メッセージをOpenPGPで暗号化
settings-openpgp-encrypt-detail = NimbraがOpenPGP鍵を持っている受信者だけが読めます。
settings-openpgp-unreadable = このファイルはOpenPGP鍵ではありません。
settings-openpgp-wrong-passphrase = このパスフレーズでは鍵のロックを解除できません。
settings-openpgp-no-secret = これは公開鍵です。署名したり暗号化されたメールを読んだりするには、秘密鍵を読み込んでください。
settings-openpgp-not-for-address = この鍵はこのアカウントとは別のアドレスのものです。
settings-openpgp-unusable = この鍵は有効期限が切れているか、失効しているか、使用できません。
settings-openpgp-keychain = 鍵を{ -secrets }に保存できませんでした。
settings-openpgp-not-created = 鍵を作成できませんでした：{ $error }
settings-openpgp-people = 他の人のOpenPGP鍵
settings-openpgp-people-detail = Nimbraが相手宛てのメールを暗号化し、相手の署名を確認するのに使う鍵です。
settings-openpgp-people-import-title = 公開鍵を読み込む
settings-openpgp-people-empty = 鍵はまだありません
settings-openpgp-people-empty-detail = 鍵を読み込んだとき、メール作成中に見つけたとき、またはメッセージから追加したときに、Nimbraが鍵を追加します。
settings-openpgp-people-added =
    { $count ->
       *[other] { $count }個の鍵を追加しました。
    }
settings-openpgp-origin-imported = 読み込み済み
settings-openpgp-origin-autocrypt = 相手のメールから
settings-openpgp-origin-wkd = 相手のドメインから
settings-openpgp-origin-keyserver = keys.openpgp.orgから
settings-openpgp-origin-attached = メッセージに添付
settings-openpgp-origin-manual = 自分で追加
settings-openpgp-trust-unverified = 未検証
settings-openpgp-trust-verified = 検証済み
settings-openpgp-trust-changed = 変更あり
settings-openpgp-verify = 検証…
settings-openpgp-verify-ask = このフィンガープリントを{ $address }と照合
settings-openpgp-verify-detail = 直接会うか通話で、相手に自分のフィンガープリントを読み上げてもらってください。すべてのグループが一致した場合のみ、検証済みにしてください。
settings-openpgp-mark-verified = 検証済みにする
settings-openpgp-remove-key-ask = { $address }の鍵を削除しますか？
settings-openpgp-remove-key-detail = Nimbraが再び鍵を持つまで、{ $address }宛てのメールは暗号化できません。
settings-attachment-reminder = 添付ファイルのリマインダー
settings-attachment-reminder-detail = 送信前に、本文で添付に触れているのに添付がない場合に確認します。
settings-compose-in-window = 新規メッセージと返信を新しいウインドウで開く
