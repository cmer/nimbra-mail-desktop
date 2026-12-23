# Settings › General

settings-language = 語言
settings-language-detail = 選單、設定和通知。「系統」會使用你{ -device }上設定的語言。
settings-language-system = 系統

# The sections, in the sidebar and as each page's title.
settings-tab-general = 一般
settings-tab-accounts = 帳號
settings-tab-appearance = 外觀
settings-tab-reading = 閱讀
settings-tab-composing = 撰寫
settings-tab-notifications = 通知
settings-tab-privacy = 隱私權與安全性
settings-tab-assistants = 助理 MCP
settings-tab-shortcuts = 快速鍵
settings-tab-about = 關於
settings-tab-diagnostics = 診斷
settings-sections-a11y = 設定分區

settings-cancel = 取消

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = 未命名
settings-address-name-placeholder = 王小明
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = 名稱
settings-search = 搜尋設定
settings-shortcuts-search = 搜尋快速鍵

# Settings search results.
settings-search-empty = 沒有相符的設定

# Settings › Diagnostics

settings-diagnostics-detail = 一份關於 Nimbra 運作狀況的報告，可協助解決問題，例如帳號一直無法載入完成。報告在這部電腦上產生，在你寄出或拷貝之前不會傳送到任何地方。地址、密碼和登入資訊都會隱藏，也不包含你的任何郵件。
settings-diagnostics-making = 正在產生報告…
settings-diagnostics-email = 寄給客服
# { $address } is support's email address.
settings-diagnostics-emailed = 主視窗中已打開一封寄給 { $address } 的郵件，並附上報告。請加入發生的情況，然後寄出。
settings-diagnostics-copy = 拷貝
settings-diagnostics-copied = 已拷貝。請將它貼到寄給 { $address } 的郵件中，或貼到 GitHub 上的問題回報。
settings-diagnostics-log = 顯示記錄檔
settings-diagnostics-refresh = 重新整理
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = 一份關於 Nimbra 運作狀況的報告，可協助解決問題，例如帳號一直無法載入完成。報告在這部電腦上產生，在你寄出或拷貝之前不會傳送到任何地方。
settings-diagnostics-private = 地址、密碼和登入資訊都會隱藏，也不包含你的任何郵件。
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = 報告產生於
settings-diagnostics-mailbox = 顯示的信箱
settings-diagnostics-state-sample = 範例郵件
settings-diagnostics-state-signed-out = 已登出
settings-diagnostics-state-signing-in = 正在登入
settings-diagnostics-state-loading = 正在載入
settings-diagnostics-state-loaded = 已載入
settings-diagnostics-state-failed = 失敗
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
       *[other] 正在等候伺服器，已嘗試 { $count } 次
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = 尚無帳號
settings-diagnostics-shown = 顯示中
settings-diagnostics-all-kept = 全部已保存
settings-diagnostics-downloading = 正在下載
settings-diagnostics-paused = 已暫停
settings-diagnostics-stopped = 已停止
settings-diagnostics-not-started = 未開始
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
       *[other] { $count } 個對話
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = 最早至 { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = 上次錯誤：{ $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = 等待寄出
settings-diagnostics-changes =
    { $n ->
       *[other] { $count } 項變更
    }
settings-diagnostics-stuck =
    { $n ->
       *[other] 連續停止 { $count } 次
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = 上次嘗試：{ $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = 記錄
settings-diagnostics-lines =
    { $n ->
       *[other] { $count } 行
    }
settings-diagnostics-no-log = 此系統上沒有記錄。
settings-diagnostics-log-empty = 記錄是空的。
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = 自動換行
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = 清除記錄
settings-diagnostics-clear-title = 要清除記錄嗎？
settings-diagnostics-clear-detail = 這部電腦上的 Nimbra 記錄將被清空，新的記錄從現在開始。此動作無法復原。
settings-diagnostics-clear-confirm = 清除
settings-diagnostics-clear-failed = 無法清除記錄。

# Settings › Privacy & Security › Blocked senders

settings-blocked = 已封鎖的寄件人
settings-blocked-what = 他們的郵件會直接進入「已封鎖」標籤，標示為已讀，且永遠不會通知你。
settings-blocked-how = 若要封鎖某人，請打開他的郵件，然後在該郵件的 ⋯ 選單中選擇「封鎖」。
settings-blocked-none = 沒有封鎖任何人
settings-blocked-unblock = 解除封鎖
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = 無

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS 未將 Nimbra 設為預設郵件應用程式。請稍後再試一次。
        [windows] Windows 未將 Nimbra 設為預設郵件應用程式。請稍後再試一次。
       *[linux] 你的系統未將 Nimbra 設為預設郵件應用程式。請稍後再試一次。
    }

# The dialog before removing an account.
settings-sign-out = 登出
# { $email } is the account's address.
settings-sign-out-title = 要登出 { $email } 嗎？
settings-sign-out-detail = Nimbra 會登出此帳號，並從這部{ -device }刪除其郵件。伺服器上的郵件和你的其他帳號都會保持不變。
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = 停用帳號
settings-account-turn-on = 啟用帳號
# The switch's tip when the account is the only one on.
settings-account-last-on = 至少有一個帳號保持啟用

# Settings › General

settings-login = 登入時打開 Nimbra
settings-check-every = 收取新郵件
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } 秒
settings-minutes = { $n } 分鐘
settings-save-to = 附件儲存位置
settings-save-downloads = { $os ->
        [macos] 下載項目
       *[other] 下載
    }
# The choice that picks a folder (before one is picked).
settings-save-other = 其他…
settings-save-ask = 每次都詢問
# The button of the system's folder picker.
settings-save-choose = 選擇
# { $folder } is the folder's name.
settings-save-ask-detail = 每個檔案都會詢問，從「{ $folder }」開始。
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] 在選單列中顯示 Nimbra
       *[other] 將 Nimbra 保留在系統匣中
    }
settings-tray-detail =
    { $os ->
        [macos] 透過選單列中的圖像打開 Nimbra、收取郵件或結束。
       *[other] 關閉視窗後，Nimbra 會繼續在系統匣中執行，收取郵件並通知你。從系統匣圖像的選單中結束。
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = 你的桌面環境沒有可以保留 Nimbra 的系統匣，因此關閉視窗會結束 Nimbra。
settings-auto-update = 自動更新
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] 每隔幾小時在 nimbra.me 檢查新版本，在背景下載，並請你重新啟動。檢查時只會送出請求本身。
        [windows] 每隔幾小時在 GitHub 上的 Nimbra 版本頁面檢查新版本，在背景下載，並請你重新啟動。檢查時只會送出請求本身。
       *[linux] 每隔幾小時在 nimbra.me 檢查新版本並提示你。你的系統會從 Nimbra 的套件來源安裝，然後你再重新啟動。檢查時只會送出請求本身。
    }
settings-mail-app = 預設郵件應用程式
settings-mail-app-make-default = 設為預設
settings-mail-app-windows = 將開啟 Windows 設定，請在其中選擇 Nimbra 作為電子郵件應用程式。

# Settings › Accounts

settings-account-add = 加入帳號
settings-no-account = 尚無帳號
settings-drag-to-reorder = 拖移以重新排序
# Tooltips of an account's photo.
settings-account-choose-picture = 選擇圖片
settings-account-remove-picture = 移除圖片
settings-account-sign-in-again = 重新登入
settings-account-sign-in-again-tip = 使用新的密碼或 API 金鑰登入
# A Fastmail account's button, for a new API token.
settings-account-new-token = 新權杖
settings-account-new-token-tip = 使用新的 API 權杖登入
settings-account-photo-sign-in-tip = 以顯示你的 Microsoft 照片
settings-account-photo-microsoft = 顯示你的 Microsoft 照片
settings-account-photo-microsoft-detail = 請按一下上方的「重新登入」，讓 Microsoft 分享照片。在此之前，你可以選擇自己的圖片。
settings-account-photo-google = 顯示你的 Google 照片
settings-account-photo-google-detail = 請在瀏覽器中使用同一個帳號，允許存取你的基本個人資料一次。
settings-account-photo-allow = 允許
settings-account-photo-letter = 顯示的是字母而不是你的照片？
settings-account-photo-letter-detail = Google 會提供這張圖片給每個應用程式。若要顯示你自己的照片，Nimbra 的 Google Cloud 專案需要開啟 People API。
settings-account-photo-check-again = 再次檢查
settings-account-photo-none = Google 沒有此帳號的照片
settings-account-photo-none-detail = 如果你已設定照片，可能是你的 Workspace 管理員禁止應用程式取用。

# Settings › Appearance

settings-theme = 主題
settings-theme-system = 系統
settings-theme-light = 淺色
settings-theme-dark = 深色
settings-colors = 顏色
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = 自訂
settings-custom-start = 起始配色
settings-custom-start-detail = 複製某套配色的淺色和深色，再從那裡修改
settings-custom-start-pick = 選擇…
settings-custom-editing = 正在編輯
settings-custom-editing-detail = 淺色和深色主題各有自己的顏色
settings-custom-background = 背景
settings-custom-text = 文字
settings-custom-sidebar = 側邊欄
settings-custom-sidebar-text = 側邊欄文字
settings-custom-icons = 側邊欄圖示
settings-custom-icons-detail = 檔案夾和標籤各用自己的顏色，或全部使用側邊欄文字的顏色
settings-custom-icons-color = 多色
settings-custom-icons-plain = 單色
settings-custom-accent = 強調色
settings-custom-gradient-end = 漸層終點
settings-custom-alert = 刪除和提醒
settings-custom-star = 星號和提醒事項
settings-custom-done = 完成
settings-custom-hex-detail = 十六進位顏色，或從下列選擇
settings-custom-low-contrast = 部分文字在其背景上可能難以閱讀
settings-custom-send = 傳送
settings-interface-size = 介面大小
settings-interface-size-detail = Nimbra 視窗中的所有內容（{ -alt }{ -mod }+ 和 { -alt }{ -mod }−）
settings-follow-text-size = 跟隨系統文字大小
settings-follow-text-size-detail = 介面大小會隨系統輔助使用設定中的文字大小一起變大
settings-text-size = 郵件文字大小
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = 你的郵件文字：{ $size }（{ -mod }+ 和 { -mod }−）
settings-contrast = 對比
settings-contrast-detail = 增強會以更鮮明的方式繪製文字和邊緣。系統會遵循系統的輔助使用設定。
settings-contrast-system = 系統
settings-contrast-increased = 增強
settings-scrollbars = 顯示捲軸
settings-scrollbars-detail = 在每個可捲動的列表和郵件旁顯示捲軸，可看到目前位置並拖曳瀏覽。
settings-app-icon = App 圖像
settings-inbox-type = 收件匣類型
settings-inbox-default = 預設
settings-inbox-starred-first = 已加星號優先
settings-reading-pane = 閱讀窗格
settings-pane-right = 列表右側
settings-pane-no-split = 不分割
settings-density = 密度
settings-density-default = 預設
settings-density-comfortable = 寬鬆
settings-density-compact = 緊密
settings-separation = 郵件之間
settings-separation-none = 無
settings-separation-lines = 線條
settings-separation-stripes = 條紋
settings-subject-own-line = 主旨獨立一行
settings-subject-own-line-detail = 在郵件列表中，郵件的開頭會顯示在主旨下方。
settings-two-line-preview = 預覽顯示兩行
settings-two-line-preview-detail = 在主旨下方，郵件的開頭以一行的高度顯示兩行。
settings-unread-stand-out = 突顯未讀郵件
settings-unread-stand-out-detail = 未讀郵件以粗體顯示，已讀郵件較淡。
settings-account-colors = 帳號顏色
settings-account-colors-detail = 在多個帳號的列表中（如所有收件匣），每封郵件左側的細條會顯示其帳號的顏色。
settings-inbox-zero = 收件匣清空
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = 太陽和月亮
settings-inbox-zero-classic = 經典
settings-row-buttons = 對話上的按鈕，最多四個
settings-row-button-done = 標示為已完成
settings-row-button-snooze = 稍後提醒
settings-row-button-remind = 無回覆時提醒我
settings-row-button-read = 標示為已讀或未讀
settings-row-button-star = 加上星號
settings-row-button-trash = 移到垃圾桶
settings-row-button-spam = 回報垃圾郵件
settings-newest-first = 最新郵件優先
settings-newest-first-detail = 打開對話時，最新的郵件會顯示在最上方。
settings-conversations = 將郵件分組為對話
settings-conversations-detail = 回覆會合併在同一列。關閉後，列表會個別顯示每封郵件。
settings-pictures = 個人資料圖片

# The mail text size's names, in Settings and over each message.
settings-text-size-small = 小
settings-text-size-default = 預設
settings-text-size-medium = 中
settings-text-size-large = 大
settings-text-size-extra-large = 特大
settings-text-size-huge = 超大
settings-text-size-largest = 最大
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = 文字大小：{ $size }
settings-text-size-back-to-default = 回到預設

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = 自動
settings-app-icon-nimbra-light = Nimbra 淺色
settings-app-icon-nimbra-dark = Nimbra 深色
settings-app-icon-daybreak = 破曉
settings-app-icon-borealis = 極光
settings-app-icon-ember = 餘燼
settings-app-icon-tide = 潮汐
settings-app-icon-graphite = 石墨
settings-app-icon-paper = 紙張
settings-app-icon-full-moon = 滿月
settings-app-icon-synthwave = 合成波
settings-app-icon-sakura = 櫻花
settings-app-icon-spectrum = 光譜
settings-app-icon-luxe = 奢華
settings-app-icon-blue-moon = 藍月
settings-app-icon-lunar-tide = 月潮
settings-app-icon-starlight = 星光
settings-app-icon-detail = 顯示在{ -dock }中，Nimbra 關閉時也會顯示。

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = 聯絡人
settings-apple-contacts = Apple 聯絡人
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = 再試一次
settings-contacts-allow = 允許存取
settings-contacts-open-settings = 打開系統設定
settings-encrypted-dns = 加密 DNS
settings-encrypted-dns-detail = 圖片查詢會透過 HTTPS 傳送至 1.1.1.1。

# Settings › Reading

settings-mark-read = 標示為已讀
settings-mark-read-opened = 打開時
settings-mark-read-after =
    { $n ->
       *[other] { $n } 秒後
    }
settings-mark-read-manually = 手動
settings-space-next-unread = 空白鍵開啟下一封未讀
settings-space-next-unread-detail = 到達郵件結尾時，按空白鍵會前往下一個未讀對話。
settings-original = 顯示原始格式
settings-original-detail = 按 ⇧V 可切換單封郵件。
settings-images = 載入遠端圖片
settings-images-detail = 圖片可能會讓寄件人知道你打開了郵件。
settings-images-from = 一律載入圖片的寄件人
settings-images-from-what = 即使關閉圖片，只要郵件證明確實來自對方，其遠端圖片也會載入。
settings-images-from-how = 若要新增寄件人或網域，請在對方郵件的「載入圖片」下方選擇「一律載入」。
settings-images-from-none = 尚無
settings-images-from-remove = 移除
settings-reader-images = 在閱讀器檢視中顯示圖片
settings-reader-images-detail = 關閉後可專心閱讀文字。仍可單獨顯示某封郵件的圖片。
settings-dark-emails = 在深色主題中將郵件調暗
settings-dark-emails-detail = 圖片會保留原本的顏色。

# Settings › Composing

settings-undo-send = 取消寄出
settings-undo-send-off = 關閉
settings-quote = 回覆時包含原始郵件
settings-done-after-answer = 回覆或轉寄後標示為完成
settings-done-after-answer-detail = 寄出後，對話會離開收件匣，就像按下「完成」一樣。
settings-send-from = 新郵件的寄件地址
settings-send-from-detail = 用於「所有收件匣」和來自其他應用程式的連結。在單一帳號中，會使用該帳號自己的地址。

# Settings › Composing › Addresses

settings-addresses = 地址
settings-addresses-no-account = 加入帳號後，即可從其其他地址寄信。
settings-addresses-account = 帳號
settings-addresses-account-gmail = 此帳號可用來寄信的地址，依 Gmail 所列。
settings-addresses-account-jmap = 此帳號可用來寄信的地址，依其伺服器所列，以及你自行加入的地址。
settings-addresses-account-other = 此帳號用來寄信的其他地址。回覆會從原郵件的收件地址寄出。
settings-addresses-name = 你的名字
settings-addresses-name-detail = 從此地址寄出的郵件會附上這個名字，例如「王小明 <ming@example.com>」。留空則只寄出地址。
settings-always-bcc = 一律密件副本
settings-always-bcc-detail = 此帳號寄出的每封郵件（包括回覆與轉寄）都會以密件副本寄給這些地址。以逗號分隔。可在單封郵件的密件副本欄中移除。
# { $address } is where replies go.
settings-addresses-reply-to = 回覆會寄到 { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = 來自 Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = 經由 { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = 來自 { $server }
settings-addresses-gmail-default = 新郵件會預設從此地址寄出，與 Gmail 相同。
settings-addresses-remove = 移除地址
settings-addresses-unaligned = Gmail 會從自己的伺服器寄出此地址的郵件，因此部分收件人可能會將其視為垃圾郵件。請在 Gmail 中改用此地址自己的 SMTP 伺服器寄出，或將 Gmail 加入其網域的 SPF 和 DKIM。
settings-addresses-add-gmail = 加入地址
settings-addresses-add-gmail-detail = Gmail 會先確認地址屬於你。準備就緒後，Nimbra 就會自動取得。
settings-addresses-open-gmail = 打開 Gmail 設定
settings-addresses-add = 加入
# Under the card of addresses.
settings-addresses-caption-gmail = 這些地址來自 Gmail 的「以這個地址寄送郵件」，並與其保持同步。地址必須先在 Gmail 中確認，Gmail 才會從該地址寄信。
settings-addresses-caption-jmap = 請先在服務供應商的設定中將地址加入為身分。準備就緒後，Nimbra 就會自動取得；手動輸入的地址只有在某個身分涵蓋時才會用來寄信。
settings-addresses-caption-other = 請先在你的郵件服務供應商設定此地址。Nimbra 會透過此帳號的伺服器從該地址寄信；如果伺服器不認得此地址，可能會拒絕郵件，或改用你自己的地址寄出。
# Why an address typed in could not be added.
settings-addresses-not-an-address = 這不是電子郵件地址。
settings-addresses-own-address = 這是帳號本身的地址。
settings-addresses-already-there = 此地址已存在。

# Settings › Composing › Signatures

settings-signatures = 簽名
settings-signatures-by-address = 依地址設定簽名
settings-signature-gmail-own = Gmail 中有此地址的簽名。可將它用作此帳號的預設簽名。
settings-signature-use-gmail = 使用 Gmail 的簽名
settings-signature-use-gmail-tip = 加入 Gmail 中此地址的簽名
settings-signature-account-default = 帳號預設
settings-signature-none = 無簽名
settings-signatures-no-account = 加入帳號後，即可為其設定簽名。
settings-signatures-account = 每個帳號都有自己的簽名，以及所有帳號共用的簽名。
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = 每個帳號最多可有 { $n } 個簽名。
settings-signature-new = 新增簽名
settings-signature-sent-with = 透過 Nimbra 傳送
# Beside the default signature, and its badge.
settings-signature-default = 預設
settings-signature-make-default = 設為預設
settings-signature-none-detail-empty = 此帳號的郵件沒有簽名。請使用「新增簽名」建立一個。
settings-signature-none-detail = 此帳號的郵件預設不含簽名。需要時可在撰寫視窗中選擇。
settings-signature-shared = 在所有帳號中使用
settings-signature-shared-detail = 你的所有帳號使用同一個簽名。在此所做的變更會套用到每個帳號。
# Over the signature's name field (shown in capitals).
settings-signature-name = 名稱
settings-signature-delete = 刪除簽名
# The editor's three forms.
settings-signature-text = 文字
settings-signature-html = HTML
settings-signature-preview = 預覽
settings-signature-mode-a11y = 簽名格式
settings-signature-text-hint = 格式與郵件相同：{ -mod }B、{ -mod }I、{ -mod }U，以及用於連結的 { -mod }K。
settings-signature-html-hint = 儲存時會移除指令碼、表單和不安全的連結。
settings-signature-preview-hint = 圖片會保存在這部{ -device }上。
settings-signature-refresh-images = 重新整理圖片
settings-signature-ai-tip = 用寫作輔助產生
settings-signature-ai-placeholder = 描述你的簽名：姓名、職稱、電話、連結…
settings-signature-ai-change = 提出修改：更小、加個連結、分兩欄…
settings-signature-ai-hint = 說明要包含什麼：姓名、職稱、公司、電話、網站和顏色。如需標誌，請提供它的 https:// 位址。每次回答都會取代簽名，「還原」可恢復上一個。
settings-signature-ai-go = 產生
settings-signature-ai-stop = 停止
settings-signature-ai-writing = 正在撰寫簽名…
settings-signature-ai-notice = 這會把你的要求和目前的簽名傳送給 { $provider }，並適用其條款。只會詢問一次。
settings-signature-ai-undo = 還原
settings-signature-ai-undo-tip = 回到寫作輔助修改之前的簽名
settings-signature-html-only = 此簽名包含文字編輯器無法保留的 HTML。請以 HTML 編輯。
settings-signature-edit-html = 以 HTML 編輯
settings-signature-empty = 此簽名是空的。
settings-signature-placeholder = 撰寫你的簽名…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = 圖片
settings-signature-picture-detail = 標誌或照片：PNG、JPEG、GIF 或 WebP。它會放在每封郵件裡，而不是作為附件。它會插入到游標處：拖曳可移動，點按可調整大小。
settings-signature-picture-add = 加入圖片…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = 正在加入…
# The Open dialog's button.
settings-signature-picture-prompt = 選擇
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = 無法讀取該檔案。
settings-signature-picture-too-large = 該檔案超過 10 MB。請選擇較小的檔案。
settings-signature-picture-not-picture = Nimbra 無法使用該檔案。請選擇 PNG、JPEG、GIF 或 WebP 圖片。
settings-signature-picture-too-detailed = 這張圖片用於簽名太過複雜。簡單一點的標誌效果最好。
settings-signature-picture-not-saved = 無法將圖片保存到這部{ -device }上。

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = 要刪除「{ $name }」嗎？
settings-signature-delete-shared = 這是共用簽名，因此所有帳號都會失去它。已寄出的郵件和草稿會保持原樣。
settings-signature-delete-detail = 新郵件將無法再使用此簽名。已寄出的郵件和草稿會保持原樣。
settings-signature-delete-confirm = 刪除

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = 按鍵配置
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
       *[other] 有 { $n } 個與 { $preset } 不同
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = 要重置所有快速鍵嗎？
settings-shortcuts-reset-confirm = 重置
settings-shortcuts-reset-own =
    { $n ->
        [1] 你更改過的那個快速鍵會恢復為原本的按鍵。
       *[other] 你更改過的 { $n } 個快速鍵會恢復為原本的按鍵。
    }
settings-shortcuts-reset-to =
    { $n ->
        [1] 你更改過的那個快速鍵會恢復為 { $preset } 的按鍵。
       *[other] 你更改過的 { $n } 個快速鍵會恢復為 { $preset } 的按鍵。
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = 要使用 { $preset } 的快速鍵嗎？
settings-shortcuts-preset-confirm = 使用 { $preset } 的
settings-shortcuts-preset-detail =
    { $n ->
        [1] 你更改過的那個快速鍵也會改用 { $preset } 的按鍵。
       *[other] 你更改過的 { $n } 個快速鍵也會改用 { $preset } 的按鍵。
    }

# Settings › Notifications

settings-notify = 收到新郵件時通知我
settings-mute-new-mail = 將新郵件通知設為靜音
settings-mute-spaces = 將空間設為靜音
# Under a switch the system's settings keep from working.
settings-notifications-blocked = 已在「{ -notification-settings }」中為 Nimbra 關閉。
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = 傳送測試
settings-notification-testing = 正在等待系統…
settings-notification-failed = 無法傳送通知。請檢查系統設定。
settings-guide-ask = 允許新郵件通知
settings-guide-ask-detail = 你的 { -device } 會詢問是否允許 Nimbra 傳送通知給你。
settings-guide-allow = 請求權限
settings-guide-prompt = 正在等待權限
settings-guide-prompt-detail = 在 { -os } 的通知請求中選擇「允許」。
settings-guide-checking = 正在檢查通知設定…
settings-guide-bundle = 打開 Nimbra.app 以設定通知。
settings-guide-unavailable = 無法存取通知設定
settings-guide-manual = 打開「系統設定 › 通知 › Nimbra」，然後返回這裡。
settings-guide-blocked = 此 { -device } 上的 Nimbra 通知已關閉
settings-guide-still-blocked = 系統設定中的通知仍為關閉
settings-guide-still-quiet = 系統設定中的橫幅仍為關閉
settings-guide-allow-detail = 在「系統設定 › 通知 › Nimbra」中開啟「允許通知」。返回這裡進行測試。
settings-guide-quiet = 橫幅已關閉
settings-guide-banner-detail = 在「系統設定 › 通知 › Nimbra」中選擇「橫幅」或「提示」。返回這裡進行測試。
settings-guide-open = 打開系統設定
settings-guide-check = 再次檢查
settings-guide-ready = 已允許通知
settings-guide-sample = 這是來自 Nimbra 的測試通知。
settings-guide-test-detail = 傳送一則測試橫幅，不會用到你的任何郵件。
settings-guide-confirm = 你看到測試橫幅了嗎？
settings-guide-seen = 是，看到了
settings-guide-not-seen = 否
settings-guide-done = 通知運作正常
settings-guide-missing = 檢查專注模式和橫幅設定
settings-guide-focus = 在控制中心檢查專注模式是否將 Nimbra 靜音。在「系統設定 › 通知 › Nimbra」中選擇「橫幅」或「提示」。然後再試一次。
settings-notify-about = 通知範圍
settings-notify-inbox = 收件匣
settings-notify-all-folders = 所有資料夾
settings-notify-all-folders-detail = 也包括你自己的資料夾和標籤。不包括垃圾郵件、垃圾桶和寄件備份。
settings-sound = 播放聲音
settings-sound-hear = 試聽
settings-notification-pictures = 顯示寄件人圖片
settings-notification-buttons = 通知按鈕
settings-badge = 在 App 圖像上顯示標記
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = 在選單列中顯示未讀數量
settings-menu-bar-count-off = 在「一般」中開啟「在選單列中顯示 Nimbra」後即可使用。
settings-badge-counts = 標記計數
settings-badge-spaces = 計入標記的空間

# Settings › Privacy & Security

settings-mail-here = 這部{ -device }上的郵件
settings-keep-mail = 在這部{ -device }上保存郵件的期間
settings-keep-mail-every = 適用於所有帳號。每個帳號可在「帳號」中自己的頁面上另外設定。
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
       *[other] { $n } 週
    }
settings-keep-months =
    { $n ->
       *[other] { $n } 個月
    }
settings-keep-years =
    { $n ->
       *[other] { $n } 年
    }
settings-keep-everything = 全部
settings-clear = 清除保存在這部{ -device }上的郵件
settings-clear-detail = 你的郵件會保留在伺服器上，需要時會重新下載。
settings-clear-detail-contacts = 你的郵件會保留在伺服器上，需要時會重新下載。Nimbra 從 Apple 聯絡人保存的資料也會刪除，並關閉 Apple 聯絡人。
settings-clear-button = 清除
# Privacy's Clear: every account's mail.
settings-clear-all-button = 全部清除
# The Clear button once clicked, asking for a second click.
settings-clear-armed = 再按一下以清除
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = 這部{ -device }已使用
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
       *[other] { $messages }，分布在 { $accounts } 個帳號
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
       *[other] { $count } 封郵件
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = 此帳號 · { $size }
settings-storage-other-accounts = 其他帳號 · { $size }
settings-storage-other-apps = 其他 App · { $size }
settings-storage-free = 可用 · { $free }，共 { $total }
settings-usage-counts = 匿名使用次數統計
settings-usage-counts-detail = 每次啟動會送出一次計數，附帶 App 和 { -os } 的版本：沒有 ID、沒有地址，也不含任何郵件相關資訊。這能讓我們知道有多少人在使用 Nimbra。
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = 磁碟上加密
settings-fact-encrypted-detail =
    { $os ->
        [macos] 這部{ -device }上的郵件以只保存在你鑰匙圈中的金鑰鎖定。
        [windows] 這部{ -device }上的郵件以只保存在 Windows 認證管理員中的金鑰鎖定。
       *[linux] 這部{ -device }上的郵件以只保存在你登入金鑰圈中的金鑰鎖定。
    }
settings-fact-sign-ins =
    { $os ->
        [macos] 登入資訊保存在鑰匙圈中
        [windows] 登入資訊保存在認證管理員中
       *[linux] 登入資訊保存在金鑰圈中
    }
settings-fact-sign-ins-detail = 密碼和登入資訊永遠不會寫入檔案。
settings-fact-scopes = 只取所需
settings-fact-scopes-detail = Nimbra 只要求讀取、整理和寄送的權限。永久刪除時才會另外詢問一次。
settings-fact-safe = 安全地顯示郵件
settings-fact-safe-detail = 指令碼永遠不會執行，連結會在你的瀏覽器中打開。遠端圖片可能會讓寄件人知道你打開了郵件，是否載入由你在「設定 › 閱讀」中決定。
settings-shortcuts-how = 按一下快速鍵即可更改。按 Esc 取消。
settings-shortcuts-search-clear = 清除
settings-shortcuts-no-match = 沒有相符的快速鍵
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = 沒有名為「{ $query }」的項目。請試試其他字詞。
settings-shortcuts-reset-all = 重置所有快速鍵
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = 輸入快速鍵
settings-shortcuts-no-key = 無按鍵
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = 重置
settings-shortcuts-replace = 取代
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one }和{ $two }
settings-shortcuts-more = { $one }、{ $two }及其他 { $n } 個
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = 其按鍵（{ $key }）目前由「{ $names }」使用。要收回嗎？
settings-shortcuts-replace-question = { $key } 由「{ $names }」使用。要取代嗎？
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] 請在此使用搭配 ⌘ 或 ⌃ 的按鍵，以免輸入到你的郵件中。
       *[other] 請在此使用搭配 Ctrl 的按鍵，以免輸入到你的郵件中。
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } 是「{ $name }」，無法更改。

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = 版本 { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = 版本 { $version } · { $status }
settings-about-restart = 重新啟動以更新
settings-about-update-now = 立即更新
settings-about-updating = 正在更新…
settings-about-check = 檢查更新項目
settings-about-checking = 正在檢查…
settings-about-website = 前往網站
# Opens the newsletter question again.
settings-about-news = 取得 Nimbra 消息
settings-about-privacy = 隱私權
settings-about-terms = 條款

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = 聯絡人中對方名片上的照片。只在這部{ -device }上讀取，絕不會傳送到任何地方。
settings-source-business = 企業標誌
settings-source-business-detail = 公司自己的標誌，只會顯示在經證實來自該公司的郵件上。
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = 使用者在 Gravatar 上設定的圖片。Gravatar 會取得其地址的雜湊值（可用來比對出地址）以及你的 IP 位址。
settings-source-website = 網站圖像
settings-source-website-detail = 寄件人公司網站的圖像。該網站會看到你的 IP 位址。
settings-source-google = Google 圖像
settings-source-google-detail = Google 保存的同一個圖像，用於拒絕應用程式存取的網站。Google 會看到寄件人的網域和你的 IP 位址。
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = 圖片
settings-signature-image-alt = 圖片：{ $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = 編輯帳號
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = 名稱
settings-account-nickname-detail = 在側邊欄中取代地址顯示。不會被寄出。
settings-account-color = 顏色
settings-account-color-detail = 顯示此帳號時，以此顏色標示側邊欄中的選取項目。
settings-account-avatar-color = 頭像顏色
settings-account-avatar-color-detail = 沒有照片時顯示在你的姓名首字母後方，你的郵件中也是如此。
settings-mailbox-behaviors = 郵件匣行為
settings-mailbox-behavior = 郵件匣行為
settings-mailbox-archive = 封存
settings-mailbox-trash = 垃圾桶
settings-mailbox-spam = 垃圾郵件
settings-mailbox-sent = 寄件備份
settings-mailbox-drafts = 草稿
settings-mailbox-server = 伺服器預設
settings-mailbox-default = { $name }（預設）
settings-mailbox-all-mail = 所有郵件
settings-mailbox-gmail-detail = 封存時也可以加上標籤。Gmail 保留自己的垃圾桶、垃圾郵件、寄件備份和草稿。
settings-mailbox-missing = 所選資料夾已不在伺服器上，因此使用預設資料夾。
settings-mailbox-emptied = 清空會永久刪除此資料夾中的所有郵件。
settings-mailbox-trash-title = 要將「{ $folder }」用作垃圾桶嗎？
settings-mailbox-spam-title = 要將「{ $folder }」用作垃圾郵件嗎？
settings-mailbox-use-trash = 用作垃圾桶
settings-mailbox-use-spam = 用作垃圾郵件
# The group title above signing in again.
settings-account-sign-in = 登入
settings-account-change-servers = 變更伺服器
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = 收件 { $incoming }，寄件 { $outgoing }。變更伺服器或密碼後，Nimbra 會先檢查再儲存。
settings-account-token-detail = 使用 Fastmail 的 API 權杖登入。舊權杖失效時請新增一個。
settings-account-password-detail = 使用密碼或 API 金鑰登入。
settings-account-sign-in-microsoft = 在瀏覽器中使用 Microsoft 登入。
settings-account-sign-in-google = 在瀏覽器中使用 Google 登入。
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = 共用信箱
settings-account-shared-detail = 你在 Microsoft 365 中擁有完整存取權的信箱，例如 support@。它們會顯示在側邊欄的「共用」下。
settings-account-shared-add = 加入
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = 正在檢查…
settings-account-shared-remove = 移除共用信箱
# The group title above the account's mail on this device.
settings-account-storage = 儲存空間
settings-account-storage-here = 在這部{ -device }上
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }，自 { $date } 起保留
settings-account-storage-nothing = 尚未保留任何郵件
settings-account-clear = 清除此帳號的郵件
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = 約可釋放 { $size }。郵件仍保留在伺服器上，會視需要重新下載。帳號會維持登入狀態。

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = 正在載入…
settings-assistants-on = 允許助理使用 Nimbra
settings-assistants-on-detail = Claude、Cursor 和其他支援 MCP 的 App 可以存取你在下方允許的帳號。在你為帳號選擇權限等級之前，不會分享任何內容。
settings-assistants-accounts = 帳號
settings-assistants-live = 正在使用 Nimbra
settings-assistants-off = 關閉
settings-assistants-read = 讀取
settings-assistants-triage = 整理
settings-assistants-drafts = 草稿
settings-assistants-send = 寄出
settings-assistants-off-detail = 助理無法查看此帳號。
settings-assistants-read-detail = 助理可以搜尋並閱讀此帳號的郵件和附件。
settings-assistants-triage-detail = 還可以封存、丟到垃圾桶、加上星號或標籤，以及標示為已讀或未讀。
settings-assistants-drafts-detail = 還可以撰寫草稿。草稿只會儲存在「草稿」中。
settings-assistants-send-detail = 還可以要求寄出草稿。Nimbra 會逐封顯示給你確認，只有你同意才會寄出。
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = 這部{ -device }上的檔案
settings-assistants-files-label = 附加到草稿
settings-assistants-files-none = 無
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = 選擇檔案夾…
settings-assistants-files-any = 任何檔案
settings-assistants-files-none-detail = 助理只能附加你郵件中的檔案，以及它們自己撰寫的文字檔案。
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = { $folder } 及其中檔案夾裡的檔案。
settings-assistants-files-any-detail = 你能打開的任何檔案，但隱藏檔案以及系統和 App 為自己保留的內容除外。
settings-assistants-files-any-warning = 即使是郵件叫它這樣做，助理也可以把你的任何檔案附加到草稿中。傳送前請檢查每個檔案。
# The button of the system's folder picker.
settings-assistants-files-choose = 允許
settings-assistants-connect-title = 連線助理
settings-assistants-claude-code = 在終端機中執行一次這個指令，即可將 Nimbra 加入 Claude Code。
settings-assistants-copy = 拷貝
settings-assistants-copied = 已拷貝。請貼到助理要求的位置。
settings-assistants-connect = 連線
settings-assistants-disconnect = 中斷連線
settings-assistants-connected = { $name } 已連線至 Nimbra。
settings-assistants-not-connected = 將 Nimbra 加入 { $name } 的設定。
settings-assistants-not-installed = 這部電腦尚未設定 { $name }。
settings-assistants-restart-app = 已連線。重新啟動該 App 即可在其中看到 Nimbra。
settings-assistants-removed = 已中斷連線。
settings-assistants-status-connected = 已連線
settings-assistants-status-ready = 未連線
settings-assistants-status-missing = 未安裝
settings-assistants-other = 其他 App
settings-assistants-other-detail = 任何執行本機 MCP 伺服器的 App，請提供這個指令。
settings-assistants-clients = 你已回覆的助理
settings-assistants-allowed = 已允許
settings-assistants-refused = 不允許
settings-assistants-forget = 移除
settings-assistants-activity = 最近活動
settings-assistants-activity-all = 所有活動
settings-assistants-clear = 清除活動記錄
settings-assistants-clear-detail = 移除助理操作的記錄。這不會還原它們做過的任何操作。
settings-assistants-clear-button = 清除
settings-assistants-clear-armed = 再按一下以清除
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } 查看了你的帳號
settings-assistants-did-mailboxes = { $name } 列出了信箱
settings-assistants-did-list = { $name } 列出了對話
settings-assistants-did-search = { $name } 搜尋了你的郵件
settings-assistants-did-read = { $name } 閱讀了一個對話
settings-assistants-did-open = { $name } 查看了你開啟的郵件
settings-assistants-did-attachments = { $name } 查看了附件
settings-assistants-did-change = { $name } 整理了對話
settings-assistants-did-draft = { $name } 撰寫了一份草稿
settings-assistants-did-edit-draft = { $name } 編輯了一份草稿
settings-assistants-did-delete-draft = { $name } 刪除了一份草稿
settings-assistants-did-send = { $name } 要求寄出一份草稿
settings-assistants-no-activity = 目前沒有記錄。
settings-assistants-was-refused = 已拒絕
settings-assistants-failed = 失敗
settings-assistants-facts = 隱私權與安全
settings-assistants-fact-provider-title = 你的郵件會傳送給助理的供應商
settings-assistants-fact-provider = 助理讀取的郵件會依該供應商的條款處理。Nimbra 絕不會用你的郵件來訓練。
settings-assistants-fact-send-title = 每封郵件都由你核准
settings-assistants-fact-send = 未經你在 Nimbra 中同意，不會寄出任何郵件；寄出後的幾秒內你仍可還原。
settings-assistants-fact-never-title = 有些事永遠不允許
settings-assistants-fact-never = 助理永遠無法永久刪除郵件、變更過濾規則或設定，也無法看到你的登入資訊。
settings-assistants-fact-injection-title = 郵件可能夾帶指令
settings-assistants-fact-injection = 電子郵件可能會試圖對助理下指令。每個帳號只給予所需的權限等級。
settings-sidebar = 側邊欄
settings-sidebar-inbox-stays = 只有一個帳號時，這是通往收件匣的路，所以會保留。
settings-sidebar-hidden-row = 顯示已隱藏信箱的列
settings-sidebar-hidden-row-detail = 在區段末尾顯示「4 個已隱藏」，以便暫時顯示它們。關閉後，可在這裡重新開啟。
settings-smime = S/MIME
settings-smime-certificate = 憑證
settings-smime-certificate-detail = 簽署你的郵件，並閱讀為你加密的郵件。請以 .p12 或 .pfx 檔案輸入你的憑證。
settings-smime-import = 輸入…
settings-smime-import-prompt = 輸入
settings-smime-import-button = 輸入
settings-smime-cancel = 取消
settings-smime-password = { $file } 的密碼
settings-smime-password-detail = 輸出該檔案時使用的密碼。Nimbra 會將憑證保存在{ -secrets }中，從不保存檔案或其密碼。
settings-smime-password-placeholder = 密碼
settings-smime-issued = 由 { $issuer } 發行，有效期限至 { $date }
settings-smime-remove = 移除
settings-smime-remove-ask = 要移除 { $address } 的憑證嗎？
settings-smime-remove-detail = 在你重新輸入之前，為它加密的郵件無法在這部{ -device }上打開。
settings-smime-sign = 簽署新郵件
settings-smime-sign-detail = 收件人可以看到郵件來自你且未經變更。
settings-smime-encrypt = 加密新郵件
settings-smime-encrypt-detail = 只有擁有憑證的收件人才能閱讀。收件人寄給你簽署的郵件後，Nimbra 就會有其憑證。
settings-smime-unreadable = 無法讀取該檔案。
settings-smime-wrong-password = 此密碼無法打開檔案。
settings-smime-no-key = 檔案中有憑證，但沒有私密金鑰。請連同金鑰重新輸出。
settings-smime-not-for-mail = 此憑證不能用於簽署或加密郵件。
settings-smime-not-for-address = 此憑證屬於另一個地址，而非此帳號的地址。
settings-smime-expired = 此憑證已過期。
settings-smime-keychain = 無法將憑證儲存到{ -secrets }。
settings-openpgp = OpenPGP
settings-openpgp-key = 金鑰
settings-openpgp-key-detail = 簽署你的郵件，並閱讀為你加密的郵件。請建立金鑰，或以 .asc、.gpg 或 .key 檔案輸入你的金鑰。
settings-openpgp-create = 建立金鑰
settings-openpgp-creating = 正在建立…
settings-openpgp-import = 輸入…
settings-openpgp-import-prompt = 輸入
settings-openpgp-import-button = 輸入
settings-openpgp-cancel = 取消
settings-openpgp-passphrase = { $file } 的密碼片語
settings-openpgp-passphrase-detail = 此金鑰受密碼片語保護。Nimbra 只會詢問一次，並將金鑰保存在{ -secrets }中，從不保存檔案或其密碼片語。
settings-openpgp-passphrase-placeholder = 密碼片語
settings-openpgp-fingerprint = 指紋 { $fingerprint }
settings-openpgp-details = { $algorithm }，建立於 { $created }
settings-openpgp-details-expires = { $algorithm }，建立於 { $created }，{ $expires } 到期
settings-openpgp-public = 公開金鑰
settings-openpgp-public-detail = 分享公開金鑰，讓別人可以寄加密郵件給你，並核對你的簽章。
settings-openpgp-export = 輸出…
settings-openpgp-backup = 備份私密金鑰
settings-openpgp-backup-detail = 任何拿到此檔案的人都能閱讀為你加密的郵件，並以你的身分簽署。請將它存放在安全的地方。
settings-openpgp-backup-button = 備份…
settings-openpgp-backup-passphrase = 備份的密碼片語
settings-openpgp-backup-passphrase-detail = 用來保護檔案。再次輸入金鑰時需要它。留空則不設密碼片語，直接儲存金鑰。
settings-openpgp-backup-file = secret
settings-openpgp-save = 儲存…
settings-openpgp-saved = 已儲存「{ $name }」。
settings-openpgp-not-saved = 無法儲存檔案：{ $error }
settings-openpgp-remove = 移除
settings-openpgp-remove-ask = 要移除 { $address } 的 OpenPGP 金鑰嗎？
settings-openpgp-remove-detail = 在你重新輸入之前，為它加密的郵件無法在這部{ -device }上打開。如果這是唯一的副本，請先備份。
settings-openpgp-scheme = 新郵件使用
settings-openpgp-scheme-detail = 此帳號同時有 S/MIME 憑證和 OpenPGP 金鑰。請選擇簽署和加密新郵件時要使用哪一個。
settings-openpgp-sign = 用 OpenPGP 簽署新郵件
settings-openpgp-sign-detail = 收件人可以看到郵件來自你且未經變更。
settings-openpgp-encrypt = 用 OpenPGP 加密新郵件
settings-openpgp-encrypt-detail = 只有 Nimbra 擁有其 OpenPGP 金鑰的收件人才能閱讀。
settings-openpgp-unreadable = 該檔案不是 OpenPGP 金鑰。
settings-openpgp-wrong-passphrase = 此密碼片語無法解鎖金鑰。
settings-openpgp-no-secret = 這是公開金鑰。請輸入私密金鑰，以便簽署和閱讀加密郵件。
settings-openpgp-not-for-address = 此金鑰屬於另一個地址，而非此帳號的地址。
settings-openpgp-unusable = 此金鑰已過期、已被撤銷，或無法使用。
settings-openpgp-keychain = 無法將金鑰儲存到{ -secrets }。
settings-openpgp-not-created = 無法建立金鑰：{ $error }
settings-openpgp-people = 他人的 OpenPGP 金鑰
settings-openpgp-people-detail = Nimbra 用這些金鑰為寄給他人的郵件加密，並核對他們的簽章。
settings-openpgp-people-import-title = 輸入公開金鑰
settings-openpgp-people-empty = 尚無金鑰
settings-openpgp-people-empty-detail = 當你輸入金鑰、在撰寫郵件時找到金鑰，或從郵件中加入金鑰時，Nimbra 會加入它。
settings-openpgp-people-added =
    { $count ->
       *[other] 已加入 { $count } 把金鑰。
    }
settings-openpgp-origin-imported = 已輸入
settings-openpgp-origin-autocrypt = 來自對方的郵件
settings-openpgp-origin-wkd = 來自對方的網域
settings-openpgp-origin-keyserver = 來自 keys.openpgp.org
settings-openpgp-origin-attached = 附在郵件中
settings-openpgp-origin-manual = 由你加入
settings-openpgp-trust-unverified = 未驗證
settings-openpgp-trust-verified = 已驗證
settings-openpgp-trust-changed = 已變更
settings-openpgp-verify = 驗證…
settings-openpgp-verify-ask = 與 { $address } 核對此指紋
settings-openpgp-verify-detail = 請對方當面或在通話中把他們的指紋唸給你聽。只有每一組都相符時，才標示為已驗證。
settings-openpgp-mark-verified = 標示為已驗證
settings-openpgp-remove-key-ask = 要移除 { $address } 的金鑰嗎？
settings-openpgp-remove-key-detail = 在 Nimbra 再次擁有對方的金鑰之前，無法加密寄給 { $address } 的郵件。
settings-attachment-reminder = 附件提醒
settings-attachment-reminder-detail = 傳送前，如果郵件提到附件卻沒有附件，會先詢問。
settings-compose-in-window = 在新視窗中打開新郵件和回覆
