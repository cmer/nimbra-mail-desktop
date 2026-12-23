# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = JMAPに切り替え
accounts-convert-wait = 先に下書きと保留中の変更を済ませてください。
accounts-convert-later = 先に送信予定とスヌーズを解除してください。
accounts-convert-failed = 切り替えられませんでした。IMAPはそのままです。
accounts-convert-busy = 前回の切り替えがまだ終わっていません。少し待ってからもう一度お試しください。
accounts-convert-restart = Nimbraを再起動して前回の切り替えを完了してから、もう一度お試しください。
accounts-convert-save = 切り替えが中断されました。IMAPのデータは保持されています。
accounts-check-jmap = JMAPを確認
accounts-checking-jmap = JMAPを確認中…
accounts-jmap-missing = このサーバはJMAPに対応していません。
accounts-jmap-unreachable = JMAPを確認するためにサーバに接続できませんでした。
accounts-jmap-found = このサーバはJMAPにも対応しています。
accounts-protocol = プロトコル

accounts-no-microsoft = このアカウントはMicrosoftでサインインしますが、この{ -device }ではMicrosoftが設定されていません（NIMBRA_MICROSOFT_CLIENT_ID）。
accounts-google-not-set-up = Gmailアカウントを追加するには、先にGoogleサインインの設定が必要です。
accounts-sign-in-other = ブラウザでもう一方のアカウントにサインインしてください。
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = アカウントは追加されませんでした：{ $error }
accounts-already-there = そのアカウントはすでにNimbraにあります。
accounts-picture-not-yet = このアカウントの画像はまだ保存できません。しばらくしてからもう一度お試しください。
# The button of the file picker for an account’s picture.
accounts-choose = 選択
accounts-continues-in-browser = メインウインドウとブラウザで続行します。
accounts-allow-profile = ブラウザでプロフィールへのアクセスを許可してから、戻ってきてください。
accounts-photo-not-added = 写真は追加されませんでした：{ $error }
accounts-allow-deletion = ブラウザで完全な削除を許可してから、戻ってきてください。
accounts-nothing-deleted = 何も削除されませんでした：{ $error }
accounts-cleared = この{ -device }に保存されたメールを消去しました。必要に応じて再ダウンロードされます。
accounts-still-sending = このアカウントのメッセージをまだ送信中です。しばらくしてからもう一度サインアウトしてください。
# { $email } is the account’s address.
accounts-removed = { $email }を削除しました。メールはこの{ -device }から削除されました。
# { $email } is the account’s address.
accounts-turned-off = { $email }をオフにしました。「設定 › アカウント」でもう一度オンにできます。
accounts-still-sending-off = このアカウントのメッセージをまだ送信中です。しばらくしてからもう一度オフにしてください。
accounts-signed-out-other = そのアカウントからサインアウトしました。メールはこの{ -device }から削除されました。
accounts-signed-out = サインアウトしました。この{ -device }に保存されたメールは削除されました。
accounts-picture-not-opened = そのファイルを開けませんでした。別の画像を選択してください。
accounts-picture-not-read = そのファイルを読み込めませんでした。別の画像を選択してください。

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = 最初からプライベート。
accounts-add-inbox = 受信ボックスを追加
accounts-add-another-inbox = 別の受信ボックスを追加
accounts-another-address = その他のアドレス
accounts-close = 閉じる
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = アカウント
accounts-add-account = アカウントを追加
accounts-card-google = GmailとGoogle Workspace。Googleのページでサインインします。
accounts-card-google-app-password = Googleアカウントのアプリパスワードを使うGmail。
accounts-card-microsoft = Outlook.com、HotmailとMicrosoft 365。Microsoftのページでサインインします。
accounts-card-other = Fastmail、iCloud、Zoho、独自ドメイン。サーバーはNimbraが探します。
accounts-fastmail-title = FastmailはAPIトークンでサインインします
accounts-fastmail-body = Fastmailの設定で、メールへのアクセスと、Nimbraが送信できるようメール送信へのアクセスを付けてトークンを作成してください。パスワードはFastmailの外に出ません。
accounts-jmap-title = このサーバーはJMAPに対応しています
accounts-jmap-body = パスワードでサインインしてください。プロバイダがアプリパスワードやAPIキーを発行している場合は、それも使えます。
accounts-jmap-foreign = { $asked } のJMAPサーバーとして示されているのは、別の組織の { $name } です。誰かがプロバイダーになりすましてパスワードを得ようとしているおそれがあります。プロバイダーから伝えられたサーバーである場合にのみ、そのサーバーで続けてください。
accounts-make-api-token = APIトークンを作成
accounts-google-review-title = GoogleはまだNimbraを審査中です
accounts-google-review-body = それまでは、アプリパスワードでGmailを追加してください。1分ほどで済み、2段階認証プロセスをオンにする必要があります。
accounts-make-app-password = アプリパスワードを作成
accounts-make-app-specific-password = App用パスワードを作成
accounts-step-by-step = 手順を見る
# Under the form: another way to sign in to the same address.
accounts-rather-imap = IMAPを使いますか？
accounts-use-password-instead = 代わりにパスワードを使う
accounts-use-imap-instead = 代わりにIMAPを使う
accounts-takes-tokens = このサーバーはAPIトークンにも対応しています。
accounts-use-token-instead = 代わりにAPIトークンを使う
accounts-has-jmap = このサーバーはJMAPにも対応しています。
accounts-use-jmap-instead = 代わりにJMAPを使う
accounts-manual-prompt = サーバー設定をご存じですか？
accounts-manual-setup = 手動で設定

## The form’s fields and buttons.

accounts-email = メール
accounts-password = パスワード
accounts-app-password = アプリパスワード
accounts-api-token = APIトークン
accounts-user-name = ユーザ名
accounts-jmap-server = JMAPサーバー
accounts-incoming = 受信（IMAP）
accounts-outgoing = 送信（SMTP）
accounts-port = ポート
accounts-security = セキュリティ
accounts-smtp-own-login = 送信サーバー（SMTP）に別のログイン情報を使う
accounts-password-hint = パスワードまたはアプリパスワード
accounts-username-hint = 通常はメールアドレス
# The Gmail form’s app password field.
accounts-app-password-hint = Googleが発行する16文字
accounts-token-hint = ここにトークンをペースト
accounts-secret-hint = パスワード、アプリパスワード、APIキー
accounts-back = 戻る
accounts-help = ヘルプ
accounts-checking = 確認中…
accounts-add = 追加

## What the form says under its fields.

accounts-finish-microsoft = ブラウザでMicrosoftへのサインインを完了してください…
accounts-checking-token = サーバーを探してトークンを確認しています…
accounts-checking-jmap-password = サーバーを探してパスワードを確認しています…
accounts-checking-password = サーバーを探してパスワードを確認しています…
accounts-kept-token = { $os ->
        [macos] Macのキーチェーン
        [windows] Windows資格情報マネージャー
       *[linux] ログインキーリング
    }に保存されます。Fastmailでいつでも取り消せます。
accounts-kept-jmap = { $os ->
        [macos] キーチェーン
        [windows] Windows資格情報マネージャー
       *[linux] ログインキーリング
    }に保存されます。2段階認証を使う場合は、アプリパスワードかAPIキーが必要です。
accounts-kept-password = { $os ->
        [macos] Macのキーチェーン
        [windows] Windows資格情報マネージャー
       *[linux] ログインキーリング
    }に保存されます。2段階認証を使う場合は、アプリパスワードが必要です。

## What went wrong while adding an account.

accounts-servers-not-found = このアカウントのサーバーが見つかりませんでした。上の設定を確認してください。
accounts-whole-address = メールアドレス全体を入力してください。
accounts-paste-token = APIトークンをペーストしてください。
accounts-type-password = アカウントのパスワードを入力してください。
accounts-smtp-login-missing = 送信サーバーのユーザ名とパスワードを入力してください。
accounts-smtp-login-refused = 送信（SMTP）サーバーがそのユーザ名とパスワードを受け付けませんでした。
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider }のアカウントには{ $provider }独自のサインインが必要ですが、Nimbraはまだ対応していません。
accounts-microsoft-off = このプレビュー版では、Microsoftでのサインインはオフになっています。
accounts-microsoft-unreachable = Microsoftのメールサーバーに接続できませんでした。接続を確認して、もう一度お試しください。
accounts-no-jmap = このアドレスのJMAPサーバーが見つかりませんでした。アドレスを確認するか、「その他のアドレス」からパスワードで追加してください。
accounts-jmap-not-found = このアドレスのJMAPサーバーが見つかりませんでした。上にサーバーのアドレスを入力するか、IMAPに切り替えてください。
accounts-jmap-server-missing = JMAPサーバーのアドレスを入力してください。
accounts-jmap-server-https = JMAPサーバーはHTTPSを使用する必要があります。
accounts-jmap-server-invalid = 有効なJMAPサーバーのアドレスではありません。
accounts-google-app-password-only = Googleアカウントのアプリパスワードを入力してください。新しいアカウントではまだGoogleサインインを使えません。
accounts-server-unreachable = サーバーに接続できませんでした。接続を確認して、もう一度お試しください。
accounts-icloud-custom-domain = 独自ドメインのアドレスの場合、iCloudではこのアドレスではなくiCloudアドレスでサインインします。それを下の「ユーザ名」に入力し（末尾は@icloud.com、@me.com、@mac.com）、account.apple.comで作成したApp用パスワードを使ってください。
accounts-use-app-password-google = Googleのパスワードではなく、Googleアカウントのアプリパスワードを使ってください。
accounts-use-app-password-yahoo = ここではYahooのパスワードではなく、アプリパスワードのみ使えます。Yahooの「アカウントセキュリティ」設定で作成して、ペーストしてください。
accounts-use-app-password-aol = ここではAOLのパスワードではなく、アプリパスワードのみ使えます。AOLの「アカウントセキュリティ」設定で作成して、ペーストしてください。
accounts-use-app-password-apple = ここではApple Accountのパスワードではなく、App用パスワードのみ使えます。account.apple.comの「サインインとセキュリティ」で作成して、ペーストしてください。
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = サーバーの応答：「{ $said }」。
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] 受信（IMAP）サーバーがそのパスワードを受け付けませんでした。{ $reason }アカウントでIMAPがオンになっているか確認し、2段階認証を使う場合はアプリパスワードを使ってください。
       *[outgoing] 送信（SMTP）サーバーがそのパスワードを受け付けませんでした。{ $reason }アカウントでIMAPがオンになっているか確認し、2段階認証を使う場合はアプリパスワードを使ってください。
    }
accounts-server-not-reached = { $which ->
        [incoming] 受信（IMAP）サーバーに接続できませんでした。サーバー名とポートを確認してください。
       *[outgoing] 送信（SMTP）サーバーに接続できませんでした。サーバー名とポートを確認してください。
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] 受信（IMAP）サーバー：{ $error }
       *[outgoing] 送信（SMTP）サーバー：{ $error }
    }
accounts-port-number = { $which ->
        [incoming] 受信ポートは993や465などの数字です。
       *[outgoing] 送信ポートは993や465などの数字です。
    }
accounts-already-with-google = そのアドレスはすでにGoogle経由でNimbraにあります。
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] 受信（IMAP）サーバーの証明書は別の名前 { $name } 用です。Nimbra はその名前を使い、証明書をいつもどおり確認します。
       *[outgoing] 送信（SMTP）サーバーの証明書は別の名前 { $name } 用です。Nimbra はその名前を使い、証明書をいつもどおり確認します。
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] { $asked } の受信（IMAP）サーバーが、別の組織の名前 { $name } の証明書を示しました。誰かがプロバイダーになりすましてパスワードを得ようとしているおそれがあります。プロバイダーから伝えられた名前である場合にのみ、その名前で続けてください。
       *[outgoing] { $asked } の送信（SMTP）サーバーが、別の組織の名前 { $name } の証明書を示しました。誰かがプロバイダーになりすましてパスワードを得ようとしているおそれがあります。プロバイダーから伝えられた名前である場合にのみ、その名前で続けてください。
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] このコンピュータ上の受信（IMAP）サーバー（{ $host }）は、Proton Mail Bridge のように独自の証明書を使っています。そのようなプログラムを設定した場合にのみ信頼してください。SHA-256: { $fingerprint }
       *[outgoing] このコンピュータ上の送信（SMTP）サーバー（{ $host }）は、Proton Mail Bridge のように独自の証明書を使っています。そのようなプログラムを設定した場合にのみ信頼してください。SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = { $name } を使う
# The button under accounts-certificate-local.
accounts-certificate-trust = この証明書を信頼
accounts-incoming-port-a11y = ポート、受信（IMAP）
accounts-outgoing-port-a11y = ポート、送信（SMTP）
accounts-incoming-security-a11y = セキュリティ、受信（IMAP）
accounts-outgoing-security-a11y = セキュリティ、送信（SMTP）
accounts-outgoing-user-name-a11y = ユーザ名、送信（SMTP）
accounts-outgoing-password-a11y = パスワード、送信（SMTP）
