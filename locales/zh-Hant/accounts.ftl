# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = 切換到 JMAP
accounts-convert-wait = 請先處理完草稿和待處理的變更。
accounts-convert-later = 請先取消已排程的傳送和延後。
accounts-convert-failed = 無法切換。IMAP 維持不變。
accounts-convert-busy = 上一次切換仍在完成中。請稍後再試。
accounts-convert-restart = 請重新啟動 Nimbra 以完成上一次切換，然後再試一次。
accounts-convert-save = 切換已中斷。IMAP 資料已保留。
accounts-check-jmap = 檢查 JMAP
accounts-checking-jmap = 正在檢查 JMAP…
accounts-jmap-missing = 此伺服器不提供 JMAP。
accounts-jmap-unreachable = 無法連線至伺服器以檢查 JMAP。
accounts-jmap-found = 此伺服器也提供 JMAP。
accounts-protocol = 通訊協定

accounts-no-microsoft = 此帳號使用 Microsoft 登入，但這部{ -device }尚未設定（NIMBRA_MICROSOFT_CLIENT_ID）。
accounts-google-not-set-up = 加入 Gmail 帳號前，需要先設定 Google 登入。
accounts-sign-in-other = 請在瀏覽器中登入另一個帳號。
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = 未加入任何帳號：{ $error }
accounts-already-there = 該帳號已在 Nimbra 中。
accounts-picture-not-yet = Nimbra 目前還無法保存此帳號的圖片。請稍後再試一次。
# The button of the file picker for an account’s picture.
accounts-choose = 選擇
accounts-continues-in-browser = Nimbra 會在主視窗和你的瀏覽器中繼續。
accounts-allow-profile = 請在瀏覽器中允許存取你的個人資料，然後再回來。
accounts-photo-not-added = 未加入照片：{ $error }
accounts-allow-deletion = 請在瀏覽器中允許永久刪除，然後再回來。
accounts-nothing-deleted = 未刪除任何項目：{ $error }
accounts-cleared = 已清除保存在這部{ -device }上的郵件。需要時會重新下載。
accounts-still-sending = 此帳號仍有郵件正在寄出。請稍後再登出一次。
# { $email } is the account’s address.
accounts-removed = 已移除 { $email }。其郵件已從這部{ -device }移除。
# { $email } is the account’s address.
accounts-turned-off = 已停用 { $email }。可在「設定 › 帳號」中重新啟用。
accounts-still-sending-off = 此帳號仍有郵件正在寄出。請稍後再停用一次。
accounts-signed-out-other = 已登出該帳號。其郵件已從這部{ -device }移除。
accounts-signed-out = 已登出。保存在這部{ -device }上的郵件已移除。
accounts-picture-not-opened = Nimbra 無法打開該檔案。請選擇其他圖片。
accounts-picture-not-read = Nimbra 無法讀取該檔案。請選擇其他圖片。

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = 預設即保護隱私。
accounts-add-inbox = 加入收件匣
accounts-add-another-inbox = 加入另一個收件匣
accounts-another-address = 其他地址
accounts-close = 關閉
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = 帳號
accounts-add-account = 加入帳號
accounts-card-google = Gmail 和 Google Workspace。在 Google 的頁面上登入。
accounts-card-google-app-password = Gmail，使用你 Google 帳戶的應用程式密碼。
accounts-card-microsoft = Outlook.com、Hotmail 和 Microsoft 365。在 Microsoft 的頁面上登入。
accounts-card-other = Fastmail、iCloud、Zoho 或你自己的網域。Nimbra 會自動找到伺服器。
accounts-fastmail-title = Fastmail 使用 API 權杖登入
accounts-fastmail-body = 在 Fastmail 的設定中建立一個權杖，授予「郵件」存取權，以及「電子郵件提交」權限讓 Nimbra 能寄信。你的密碼會留在 Fastmail。
accounts-jmap-title = 此伺服器支援 JMAP
accounts-jmap-body = 使用你的密碼登入。如果你的服務供應商提供應用程式密碼或 API 金鑰，也可以使用。
accounts-jmap-foreign = { $asked } 所列的 JMAP 伺服器是 { $name }，它屬於另一個組織。可能有人冒充你的服務供應商來取得你的密碼。只有在服務供應商告訴過你這個伺服器時，才用它繼續。
accounts-make-api-token = 建立 API 權杖
accounts-google-review-title = Google 仍在審查 Nimbra
accounts-google-review-body = 在此之前，請使用應用程式密碼加入 Gmail。只需要一分鐘，但必須開啟兩步驟驗證。
accounts-make-app-password = 建立應用程式密碼
accounts-make-app-specific-password = 建立 App 專用密碼
accounts-step-by-step = 逐步說明
# Under the form: another way to sign in to the same address.
accounts-rather-imap = 想改用 IMAP？
accounts-use-password-instead = 改用密碼
accounts-use-imap-instead = 改用 IMAP
accounts-takes-tokens = 此伺服器也接受 API 權杖。
accounts-use-token-instead = 改用 API 權杖
accounts-has-jmap = 此伺服器也支援 JMAP。
accounts-use-jmap-instead = 改用 JMAP
accounts-manual-prompt = 知道伺服器設定？
accounts-manual-setup = 手動設定

## The form’s fields and buttons.

accounts-email = 電子郵件
accounts-password = 密碼
accounts-app-password = 應用程式密碼
accounts-api-token = API 權杖
accounts-user-name = 使用者名稱
accounts-jmap-server = JMAP 伺服器
accounts-incoming = 收件（IMAP）
accounts-outgoing = 寄件（SMTP）
accounts-port = 埠
accounts-security = 安全性
accounts-smtp-own-login = 寄件伺服器 (SMTP) 使用不同的登入資訊
accounts-password-hint = 密碼或應用程式密碼
accounts-username-hint = 通常是你的地址
# The Gmail form’s app password field.
accounts-app-password-hint = Google 提供的 16 個字母
accounts-token-hint = 在此貼上權杖
accounts-secret-hint = 密碼、應用程式密碼或 API 金鑰
accounts-back = 返回
accounts-help = 說明
accounts-checking = 正在檢查…
accounts-add = 加入

## What the form says under its fields.

accounts-finish-microsoft = 請在瀏覽器中完成 Microsoft 登入…
accounts-checking-token = 正在尋找伺服器並檢查權杖…
accounts-checking-jmap-password = 正在尋找伺服器並檢查密碼…
accounts-checking-password = 正在尋找伺服器並檢查密碼…
accounts-kept-token = 保存在{ $os ->
        [macos] 你 Mac 的鑰匙圈
        [windows] Windows 認證管理員
       *[linux] 你的登入金鑰圈
    }中。你可以隨時在 Fastmail 撤銷。
accounts-kept-jmap = 保存在{ $os ->
        [macos] 你的鑰匙圈
        [windows] Windows 認證管理員
       *[linux] 你的登入金鑰圈
    }中。兩步驟登入需要應用程式密碼或 API 金鑰。
accounts-kept-password = 保存在{ $os ->
        [macos] 你 Mac 的鑰匙圈
        [windows] Windows 認證管理員
       *[linux] 你的登入金鑰圈
    }中。兩步驟登入需要應用程式密碼。

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra 找不到此帳號的伺服器。請檢查上方的設定。
accounts-whole-address = 請輸入完整的電子郵件地址。
accounts-paste-token = 請貼上 API 權杖。
accounts-type-password = 請輸入帳號的密碼。
accounts-smtp-login-missing = 請輸入寄件伺服器的使用者名稱和密碼。
accounts-smtp-login-refused = 寄件（SMTP）伺服器不接受它的使用者名稱和密碼。
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider } 帳號需要使用 { $provider } 自己的登入方式，Nimbra 目前尚未支援。
accounts-microsoft-off = 此預覽版已關閉 Microsoft 登入。
accounts-microsoft-unreachable = 無法連線到 Microsoft 的郵件伺服器。請檢查連線後再試一次。
accounts-no-jmap = Nimbra 找不到此地址的 JMAP 伺服器。請檢查地址，或在「其他地址」下使用密碼加入。
accounts-jmap-not-found = Nimbra 找不到此地址的 JMAP 伺服器。請在上方輸入伺服器地址，或切換到 IMAP。
accounts-jmap-server-missing = 請輸入 JMAP 伺服器的地址。
accounts-jmap-server-https = JMAP 伺服器必須使用 HTTPS。
accounts-jmap-server-invalid = 這不是有效的 JMAP 伺服器地址。
accounts-google-app-password-only = 請輸入你 Google 帳戶的應用程式密碼。Nimbra 目前還無法為新帳號使用 Google 登入。
accounts-server-unreachable = 無法連線到伺服器。請檢查連線後再試一次。
accounts-icloud-custom-domain = 使用你自己網域的地址時，iCloud 需要以你的 iCloud 地址登入，而不是此地址。請將它輸入到下方的「使用者名稱」（結尾為 @icloud.com、@me.com 或 @mac.com），並使用在 account.apple.com 建立的 App 專用密碼。
accounts-use-app-password-google = 請使用你 Google 帳戶的應用程式密碼，而不是你的 Google 密碼。
accounts-use-app-password-yahoo = Yahoo 在此只接受應用程式密碼，而不是你的 Yahoo 密碼。請在 Yahoo 的「帳號安全性」設定中建立一個，然後貼上。
accounts-use-app-password-aol = AOL 在此只接受應用程式密碼，而不是你的 AOL 密碼。請在 AOL 的「帳號安全性」設定中建立一個，然後貼上。
accounts-use-app-password-apple = iCloud 在此只接受 App 專用密碼，而不是你的 Apple 帳號密碼。請在 account.apple.com 的「登入與安全性」下建立一個，然後貼上。
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = 伺服器回應：「{ $said }」。
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] 收件（IMAP）伺服器不接受該密碼。{ $reason }請確認帳號已開啟 IMAP；如果使用兩步驟登入，請使用應用程式密碼。
       *[outgoing] 寄件（SMTP）伺服器不接受該密碼。{ $reason }請確認帳號已開啟 IMAP；如果使用兩步驟登入，請使用應用程式密碼。
    }
accounts-server-not-reached = { $which ->
        [incoming] 無法連線到收件（IMAP）伺服器。請檢查其名稱和埠。
       *[outgoing] 無法連線到寄件（SMTP）伺服器。請檢查其名稱和埠。
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] 收件（IMAP）伺服器：{ $error }
       *[outgoing] 寄件（SMTP）伺服器：{ $error }
    }
accounts-port-number = { $which ->
        [incoming] 收件埠必須是數字，例如 993 或 465。
       *[outgoing] 寄件埠必須是數字，例如 993 或 465。
    }
accounts-already-with-google = 該地址已透過 Google 加入 Nimbra。
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] 收件（IMAP）伺服器的憑證屬於另一個名稱：{ $name }。Nimbra 可以改用該名稱，並照常檢查憑證。
       *[outgoing] 寄件（SMTP）伺服器的憑證屬於另一個名稱：{ $name }。Nimbra 可以改用該名稱，並照常檢查憑證。
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] { $asked } 的收件（IMAP）伺服器出示了 { $name } 的憑證，該名稱屬於另一個組織。可能有人冒充你的服務供應商來取得你的密碼。只有在服務供應商告訴過你這個名稱時，才用它繼續。
       *[outgoing] { $asked } 的寄件（SMTP）伺服器出示了 { $name } 的憑證，該名稱屬於另一個組織。可能有人冒充你的服務供應商來取得你的密碼。只有在服務供應商告訴過你這個名稱時，才用它繼續。
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] 這台電腦上的收件（IMAP）伺服器（{ $host }）使用自己的憑證，就像 Proton Mail Bridge 一樣。僅在你設定了這類程式時才信任它。SHA-256：{ $fingerprint }
       *[outgoing] 這台電腦上的寄件（SMTP）伺服器（{ $host }）使用自己的憑證，就像 Proton Mail Bridge 一樣。僅在你設定了這類程式時才信任它。SHA-256：{ $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = 使用 { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = 信任此憑證
accounts-incoming-port-a11y = 埠，收件（IMAP）
accounts-outgoing-port-a11y = 埠，寄件（SMTP）
accounts-incoming-security-a11y = 安全性，收件（IMAP）
accounts-outgoing-security-a11y = 安全性，寄件（SMTP）
accounts-outgoing-user-name-a11y = 使用者名稱，寄件（SMTP）
accounts-outgoing-password-a11y = 密碼，寄件（SMTP）
