# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = 切换到 JMAP
accounts-convert-wait = 请先处理完草稿和待处理的更改。
accounts-convert-later = 请先取消已安排的发送和延后。
accounts-convert-failed = 无法切换。IMAP 保持不变。
accounts-convert-busy = 上一次切换仍在完成中。请稍后再试。
accounts-convert-restart = 请重新启动 Nimbra 以完成上一次切换，然后再试一次。
accounts-convert-save = 切换已中断。IMAP 数据已保留。
accounts-check-jmap = 检查 JMAP
accounts-checking-jmap = 正在检查 JMAP…
accounts-jmap-missing = 此服务器不提供 JMAP。
accounts-jmap-unreachable = 无法连接服务器以检查 JMAP。
accounts-jmap-found = 此服务器也提供 JMAP。
accounts-protocol = 协议

accounts-no-microsoft = 此账户使用 Microsoft 登录，但这台{ -device }上尚未设置（NIMBRA_MICROSOFT_CLIENT_ID）。
accounts-google-not-set-up = 添加 Gmail 账户需要先设置 Google 登录。
accounts-sign-in-other = 请在浏览器中登录另一个账户。
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = 未添加账户：{ $error }
accounts-already-there = 该账户已在 Nimbra 中。
accounts-picture-not-yet = Nimbra 暂时无法为此账户保存图片。请稍后再试。
# The button of the file picker for an account’s picture.
accounts-choose = 选取
accounts-continues-in-browser = Nimbra 将在其主窗口和你的浏览器中继续。
accounts-allow-profile = 请在浏览器中允许访问你的个人资料，然后返回。
accounts-photo-not-added = 未添加照片：{ $error }
accounts-allow-deletion = 请在浏览器中允许永久删除，然后返回。
accounts-nothing-deleted = 未删除任何内容：{ $error }
accounts-cleared = 已清除这台{ -device }上保存的邮件。需要时会重新下载。
accounts-still-sending = 此账户仍有一封邮件正在发送。请稍后再退出登录。
# { $email } is the account’s address.
accounts-removed = 已移除 { $email }。其邮件已从这台{ -device }上移除。
# { $email } is the account’s address.
accounts-turned-off = 已停用 { $email }。可在“设置 › 账户”中重新启用。
accounts-still-sending-off = 此账户仍有一封邮件正在发送。请稍后再停用。
accounts-signed-out-other = 已退出该账户。其邮件已从这台{ -device }上移除。
accounts-signed-out = 已退出登录。这台{ -device }上保存的邮件已移除。
accounts-picture-not-opened = Nimbra 无法打开该文件。请选取其他图片。
accounts-picture-not-read = Nimbra 无法读取该文件。请选取其他图片。

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = 默认保护隐私。
accounts-add-inbox = 添加收件箱
accounts-add-another-inbox = 添加另一个收件箱
accounts-another-address = 其他地址
accounts-close = 关闭
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = 账户
accounts-add-account = 添加账户
accounts-card-google = Gmail 和 Google Workspace。在 Google 的页面上登录。
accounts-card-google-app-password = Gmail，使用 Google 账号中的 App 密码。
accounts-card-microsoft = Outlook.com、Hotmail 和 Microsoft 365。在 Microsoft 的页面上登录。
accounts-card-other = Fastmail、iCloud、Zoho 或你自己的域名。Nimbra 会自动查找服务器。
accounts-fastmail-title = Fastmail 使用 API 令牌登录
accounts-fastmail-body = 在 Fastmail 的设置中创建一个令牌，授予“邮件”权限，以及“邮件提交”权限以便 Nimbra 发送邮件。你的密码只留在 Fastmail。
accounts-jmap-title = 此服务器支持 JMAP
accounts-jmap-body = 使用你的密码登录。如果你的服务商提供 App 密码或 API 密钥，也可以使用。
accounts-jmap-foreign = { $asked } 所列的 JMAP 服务器是 { $name }，它属于另一个组织。可能有人冒充你的服务提供商来获取你的密码。只有在服务提供商告诉过你这个服务器时，才用它继续。
accounts-make-api-token = 创建 API 令牌
accounts-google-review-title = Google 仍在审核 Nimbra
accounts-google-review-body = 在此之前，请使用 App 密码添加 Gmail。只需一分钟，但需要开启两步验证。
accounts-make-app-password = 创建 App 密码
accounts-make-app-specific-password = 创建 App 专用密码
accounts-step-by-step = 分步说明
# Under the form: another way to sign in to the same address.
accounts-rather-imap = 想使用 IMAP？
accounts-use-password-instead = 改用密码
accounts-use-imap-instead = 改用 IMAP
accounts-takes-tokens = 此服务器也接受 API 令牌。
accounts-use-token-instead = 改用 API 令牌
accounts-has-jmap = 此服务器也支持 JMAP。
accounts-use-jmap-instead = 改用 JMAP
accounts-manual-prompt = 知道服务器设置？
accounts-manual-setup = 手动设置

## The form’s fields and buttons.

accounts-email = 电子邮件
accounts-password = 密码
accounts-app-password = App 密码
accounts-api-token = API 令牌
accounts-user-name = 用户名
accounts-jmap-server = JMAP 服务器
accounts-incoming = 收件（IMAP）
accounts-outgoing = 发件（SMTP）
accounts-port = 端口
accounts-security = 安全性
accounts-smtp-own-login = 发件服务器 (SMTP) 使用不同的登录信息
accounts-password-hint = 密码或 App 密码
accounts-username-hint = 通常是你的邮件地址
# The Gmail form’s app password field.
accounts-app-password-hint = Google 提供的 16 个字母
accounts-token-hint = 在此粘贴令牌
accounts-secret-hint = 密码、App 密码或 API 密钥
accounts-back = 返回
accounts-help = 帮助
accounts-checking = 正在检查…
accounts-add = 添加

## What the form says under its fields.

accounts-finish-microsoft = 请在浏览器中完成 Microsoft 登录…
accounts-checking-token = 正在查找服务器并检查令牌…
accounts-checking-jmap-password = 正在查找服务器并检查密码…
accounts-checking-password = 正在查找服务器并检查密码…
accounts-kept-token = 存储在{ $os ->
        [macos]你的 Mac 钥匙串
        [windows] Windows 凭据管理器
       *[linux]你的登录密钥环
    }中。可随时在 Fastmail 中撤销。
accounts-kept-jmap = 存储在{ $os ->
        [macos]你的钥匙串
        [windows] Windows 凭据管理器
       *[linux]你的登录密钥环
    }中。两步登录需要 App 密码或 API 密钥。
accounts-kept-password = 存储在{ $os ->
        [macos]你的 Mac 钥匙串
        [windows] Windows 凭据管理器
       *[linux]你的登录密钥环
    }中。两步登录需要 App 密码。

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra 找不到此账户的服务器。请检查上方的服务器设置。
accounts-whole-address = 请输入完整的电子邮件地址。
accounts-paste-token = 请粘贴 API 令牌。
accounts-type-password = 请输入账户的密码。
accounts-smtp-login-missing = 请输入发件服务器的用户名和密码。
accounts-smtp-login-refused = 发件（SMTP）服务器不接受它的用户名和密码。
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider } 账户需要使用 { $provider } 自己的登录方式，Nimbra 尚不支持。
accounts-microsoft-off = 此预览版已关闭 Microsoft 登录。
accounts-microsoft-unreachable = 无法连接 Microsoft 的邮件服务器。请检查网络连接后重试。
accounts-no-jmap = Nimbra 找不到此地址的 JMAP 服务器。请检查地址，或在“其他地址”中使用密码添加。
accounts-jmap-not-found = Nimbra 找不到此地址的 JMAP 服务器。请在上方输入服务器地址，或切换到 IMAP。
accounts-jmap-server-missing = 请输入 JMAP 服务器的地址。
accounts-jmap-server-https = JMAP 服务器必须使用 HTTPS。
accounts-jmap-server-invalid = 这不是有效的 JMAP 服务器地址。
accounts-google-app-password-only = 请输入 Google 账号中的 App 密码。Nimbra 暂时无法为新账户使用 Google 登录。
accounts-server-unreachable = 无法连接服务器。请检查网络连接后重试。
accounts-icloud-custom-domain = 对于你自己域名上的地址，iCloud 使用你的 iCloud 地址登录，而不是这个地址。请在下方“用户名”中输入它（以 @icloud.com、@me.com 或 @mac.com 结尾），并使用在 account.apple.com 创建的 App 专用密码。
accounts-use-app-password-google = 请使用 Google 账号中的 App 密码，而不是你的 Google 密码。
accounts-use-app-password-yahoo = 此处 Yahoo 只接受 App 密码，而不是你的 Yahoo 密码。请在 Yahoo 的“账户安全”设置中创建一个并粘贴到这里。
accounts-use-app-password-aol = 此处 AOL 只接受 App 密码，而不是你的 AOL 密码。请在 AOL 的“账户安全”设置中创建一个并粘贴到这里。
accounts-use-app-password-apple = 此处 iCloud 只接受 App 专用密码，而不是你的 Apple 账户密码。请在 account.apple.com 的“登录与安全”下创建一个并粘贴到这里。
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = 服务器回复：“{ $said }”。
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] 收件（IMAP）服务器不接受该密码。{ $reason }请检查该账户是否已开启 IMAP；如果使用两步登录，请使用 App 密码。
       *[outgoing] 发件（SMTP）服务器不接受该密码。{ $reason }请检查该账户是否已开启 IMAP；如果使用两步登录，请使用 App 密码。
    }
accounts-server-not-reached = { $which ->
        [incoming] 无法连接收件（IMAP）服务器。请检查其名称和端口。
       *[outgoing] 无法连接发件（SMTP）服务器。请检查其名称和端口。
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] 收件（IMAP）服务器：{ $error }
       *[outgoing] 发件（SMTP）服务器：{ $error }
    }
accounts-port-number = { $which ->
        [incoming] 收件端口应为数字，例如 993 或 465。
       *[outgoing] 发件端口应为数字，例如 993 或 465。
    }
accounts-already-with-google = 该地址已通过 Google 添加到 Nimbra 中。
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] 收件（IMAP）服务器的证书属于另一个名称：{ $name }。Nimbra 可以改用该名称，并照常检查证书。
       *[outgoing] 发件（SMTP）服务器的证书属于另一个名称：{ $name }。Nimbra 可以改用该名称，并照常检查证书。
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] { $asked } 的收件（IMAP）服务器出示了 { $name } 的证书，该名称属于另一个组织。可能有人冒充你的服务提供商来获取你的密码。只有在服务提供商告诉过你这个名称时，才用它继续。
       *[outgoing] { $asked } 的发件（SMTP）服务器出示了 { $name } 的证书，该名称属于另一个组织。可能有人冒充你的服务提供商来获取你的密码。只有在服务提供商告诉过你这个名称时，才用它继续。
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] 此电脑上的收件（IMAP）服务器（{ $host }）使用自己的证书，就像 Proton Mail Bridge 一样。仅当你设置了此类程序时才信任它。SHA-256：{ $fingerprint }
       *[outgoing] 此电脑上的发件（SMTP）服务器（{ $host }）使用自己的证书，就像 Proton Mail Bridge 一样。仅当你设置了此类程序时才信任它。SHA-256：{ $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = 使用 { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = 信任此证书
accounts-incoming-port-a11y = 端口，收件（IMAP）
accounts-outgoing-port-a11y = 端口，发件（SMTP）
accounts-incoming-security-a11y = 安全性，收件（IMAP）
accounts-outgoing-security-a11y = 安全性，发件（SMTP）
accounts-outgoing-user-name-a11y = 用户名，发件（SMTP）
accounts-outgoing-password-a11y = 密码，发件（SMTP）
