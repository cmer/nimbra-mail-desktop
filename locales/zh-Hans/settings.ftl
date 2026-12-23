# Settings › General

settings-language = 语言
settings-language-detail = 菜单、设置和通知。“跟随系统”使用你的{ -device }上设定的语言。
settings-language-system = 跟随系统

# The sections, in the sidebar and as each page's title.
settings-tab-general = 通用
settings-tab-accounts = 账户
settings-tab-appearance = 外观
settings-tab-reading = 阅读
settings-tab-composing = 撰写
settings-tab-notifications = 通知
settings-tab-privacy = 隐私与安全性
settings-tab-assistants = 助手 MCP
settings-tab-shortcuts = 快捷键
settings-tab-about = 关于
settings-tab-diagnostics = 诊断
settings-sections-a11y = 设置分区

settings-cancel = 取消

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = 未命名
settings-address-name-placeholder = 张三
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = 名称
settings-search = 搜索设置
settings-shortcuts-search = 搜索快捷键

# Settings search results.
settings-search-empty = 没有匹配的设置

# Settings › Diagnostics

settings-diagnostics-detail = 一份关于 Nimbra 运行状况的报告，可帮助解决诸如账户无法完成载入之类的问题。报告在这台电脑上生成，在你发送或拷贝之前不会传到任何地方。地址、密码和登录信息均已隐藏，也不包含你的任何邮件。
settings-diagnostics-making = 正在生成报告…
settings-diagnostics-email = 发送邮件给支持团队
# { $address } is support's email address.
settings-diagnostics-emailed = 主窗口中已打开一封发给 { $address } 的邮件，并附有报告。请补充所发生的情况，然后发送。
settings-diagnostics-copy = 拷贝
settings-diagnostics-copied = 已拷贝。请将其粘贴到发给 { $address } 的邮件或 GitHub 上的报告中。
settings-diagnostics-log = 显示日志文件
settings-diagnostics-refresh = 刷新
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = 一份关于 Nimbra 运行状况的报告，可帮助解决诸如账户无法完成载入之类的问题。报告在这台电脑上生成，在你发送或拷贝之前不会传到任何地方。
settings-diagnostics-private = 地址、密码和登录信息均已隐藏，也不包含你的任何邮件。
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = 报告生成于
settings-diagnostics-mailbox = 显示的邮箱
settings-diagnostics-state-sample = 示例邮件
settings-diagnostics-state-signed-out = 已退出登录
settings-diagnostics-state-signing-in = 正在登录
settings-diagnostics-state-loading = 正在载入
settings-diagnostics-state-loaded = 已载入
settings-diagnostics-state-failed = 失败
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
       *[other] 正在等待服务器，已尝试 { $count } 次
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = 尚无账户
settings-diagnostics-shown = 显示中
settings-diagnostics-all-kept = 全部已保存
settings-diagnostics-downloading = 正在下载
settings-diagnostics-paused = 已暂停
settings-diagnostics-stopped = 已停止
settings-diagnostics-not-started = 未开始
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
       *[other] { $count } 个对话
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = 最早至 { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = 上次错误：{ $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = 等待发送
settings-diagnostics-changes =
    { $n ->
       *[other] { $count } 项更改
    }
settings-diagnostics-stuck =
    { $n ->
       *[other] 连续停止 { $count } 次
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = 上次尝试：{ $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = 日志
settings-diagnostics-lines =
    { $n ->
       *[other] { $count } 行
    }
settings-diagnostics-no-log = 此系统上没有日志。
settings-diagnostics-log-empty = 日志为空。
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = 自动换行
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = 清除日志
settings-diagnostics-clear-title = 要清除日志吗？
settings-diagnostics-clear-detail = 这台电脑上的 Nimbra 日志将被清空，新的记录从现在开始。此操作无法撤销。
settings-diagnostics-clear-confirm = 清除
settings-diagnostics-clear-failed = 无法清除日志。

# Settings › Privacy & Security › Blocked senders

settings-blocked = 已阻止的发件人
settings-blocked-what = 他们的邮件会直接进入“已阻止”标签，标记为已读，且不会发出通知。
settings-blocked-how = 要阻止某人，请打开其邮件，然后在该邮件的 ⋯ 菜单中选择“阻止”。
settings-blocked-none = 没有阻止任何人
settings-blocked-unblock = 取消阻止
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = 无

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS 未将 Nimbra 设为默认邮件应用。请稍后再试。
        [windows] Windows 未将 Nimbra 设为默认邮件应用。请稍后再试。
       *[linux] 你的系统未将 Nimbra 设为默认邮件应用。请稍后再试。
    }

# The dialog before removing an account.
settings-sign-out = 退出登录
# { $email } is the account's address.
settings-sign-out-title = 要退出 { $email } 吗？
settings-sign-out-detail = Nimbra 会退出该账户，并从这台{ -device }上删除其邮件。服务器上的邮件以及你的其他账户将保持不变。
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = 停用账户
settings-account-turn-on = 启用账户
# The switch's tip when the account is the only one on.
settings-account-last-on = 至少有一个账户保持启用

# Settings › General

settings-login = 登录时打开 Nimbra
settings-check-every = 检查新邮件
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } 秒
settings-minutes = { $n } 分钟
settings-save-to = 附件存储位置
settings-save-downloads = 下载
# The choice that picks a folder (before one is picked).
settings-save-other = 其他…
settings-save-ask = 每次询问
# The button of the system's folder picker.
settings-save-choose = 选取
# { $folder } is the folder's name.
settings-save-ask-detail = 每个文件都会询问，默认从“{ $folder }”开始。
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] 在菜单栏中显示 Nimbra
       *[other] 将 Nimbra 保留在系统托盘中
    }
settings-tray-detail =
    { $os ->
        [macos] 通过菜单栏中的图标打开 Nimbra、收取邮件或退出。
       *[other] 关闭窗口后，Nimbra 会继续在系统托盘中运行，收取邮件并通知你。从托盘图标的菜单中退出。
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = 你的桌面没有可以保留 Nimbra 的系统托盘，因此关闭窗口会退出 Nimbra。
settings-auto-update = 自动更新
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] 每隔几小时在 nimbra.me 检查新版本，在后台下载，然后请你重新启动。检查时只发送请求本身。
        [windows] 每隔几小时在 GitHub 上的 Nimbra 发布页面检查新版本，在后台下载，然后请你重新启动。检查时只发送请求本身。
       *[linux] 每隔几小时在 nimbra.me 检查新版本并提示你。你的系统会从 Nimbra 的软件包源安装，然后你重新启动即可。检查时只发送请求本身。
    }
settings-mail-app = 默认邮件应用
settings-mail-app-make-default = 设为默认
settings-mail-app-windows = 将打开 Windows 设置，在其中为电子邮件选择 Nimbra。

# Settings › Accounts

settings-account-add = 添加账户
settings-no-account = 尚无账户
settings-drag-to-reorder = 拖移以重新排序
# Tooltips of an account's photo.
settings-account-choose-picture = 选取图片
settings-account-remove-picture = 移除图片
settings-account-sign-in-again = 重新登录
settings-account-sign-in-again-tip = 使用新密码或 API 密钥登录
# A Fastmail account's button, for a new API token.
settings-account-new-token = 新令牌
settings-account-new-token-tip = 使用新的 API 令牌登录
settings-account-photo-sign-in-tip = 以显示你的 Microsoft 照片
settings-account-photo-microsoft = 显示你的 Microsoft 照片
settings-account-photo-microsoft-detail = 点按上方的“重新登录”，让 Microsoft 共享照片。在此之前，你可以选取自己的图片。
settings-account-photo-google = 显示你的 Google 照片
settings-account-photo-google-detail = 在浏览器中使用同一账户，允许访问你的基本个人资料一次。
settings-account-photo-allow = 允许
settings-account-photo-letter = 显示的是字母而不是你的照片？
settings-account-photo-letter-detail = Google 会向每个应用提供此图片。要显示你自己的照片，需要在 Nimbra 的 Google Cloud 项目中启用 People API。
settings-account-photo-check-again = 再次检查
settings-account-photo-none = Google 没有此账户的照片
settings-account-photo-none-detail = 如果你设置过照片，可能是你的 Workspace 管理员不允许应用获取它。

# Settings › Appearance

settings-theme = 主题
settings-theme-system = 跟随系统
settings-theme-light = 浅色
settings-theme-dark = 深色
settings-colors = 配色
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = 自定义
settings-custom-start = 起始配色
settings-custom-start-detail = 复制某套配色的浅色和深色，再从那里修改
settings-custom-start-pick = 选择…
settings-custom-editing = 正在编辑
settings-custom-editing-detail = 浅色和深色主题各有自己的颜色
settings-custom-background = 背景
settings-custom-text = 文字
settings-custom-sidebar = 边栏
settings-custom-sidebar-text = 边栏文字
settings-custom-icons = 边栏图标
settings-custom-icons-detail = 文件夹和标签各用自己的颜色，或全部使用边栏文字的颜色
settings-custom-icons-color = 多色
settings-custom-icons-plain = 单色
settings-custom-accent = 强调色
settings-custom-gradient-end = 渐变终点
settings-custom-alert = 删除和提醒
settings-custom-star = 星标和提醒事项
settings-custom-done = 完成
settings-custom-hex-detail = 十六进制颜色，或从下列选择
settings-custom-low-contrast = 部分文字在其背景上可能难以阅读
settings-custom-send = 发送
settings-interface-size = 界面大小
settings-interface-size-detail = Nimbra 窗口中的所有内容（{ -alt }{ -mod }+ 和 { -alt }{ -mod }−）
settings-follow-text-size = 跟随系统文字大小
settings-follow-text-size-detail = 界面大小随系统辅助功能设置中的文字大小一起变大
settings-text-size = 邮件文字大小
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = 邮件的文字：{ $size }（{ -mod }+ 和 { -mod }−）
settings-contrast = 对比度
settings-contrast-detail = 增强会以更鲜明的方式绘制文字和边缘。跟随系统会遵循系统的辅助功能设置。
settings-contrast-system = 跟随系统
settings-contrast-increased = 增强
settings-scrollbars = 显示滚动条
settings-scrollbars-detail = 在每个可滚动的列表和邮件旁显示滚动条，可看到当前位置并拖动浏览。
settings-app-icon = App 图标
settings-inbox-type = 收件箱类型
settings-inbox-default = 默认
settings-inbox-starred-first = 星标优先
settings-reading-pane = 阅读窗格
settings-pane-right = 列表右侧
settings-pane-no-split = 不分栏
settings-density = 密度
settings-density-default = 默认
settings-density-comfortable = 宽松
settings-density-compact = 紧凑
settings-separation = 邮件之间
settings-separation-none = 无
settings-separation-lines = 线条
settings-separation-stripes = 条纹
settings-subject-own-line = 主题单独一行
settings-subject-own-line-detail = 在邮件列表中，邮件开头显示在主题下方。
settings-two-line-preview = 预览显示两行
settings-two-line-preview-detail = 在主题下方，邮件开头以一行的高度显示两行。
settings-unread-stand-out = 突出显示未读邮件
settings-unread-stand-out-detail = 未读邮件以粗体显示，已读邮件更淡。
settings-account-colors = 账户颜色
settings-account-colors-detail = 在多个账户的列表中（如所有收件箱），每封邮件左侧的细条显示其账户的颜色。
settings-inbox-zero = 收件箱清空
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = 太阳和月亮
settings-inbox-zero-classic = 经典
settings-row-buttons = 对话上的按钮，最多四个
settings-row-button-done = 标记为已完成
settings-row-button-snooze = 稍后提醒
settings-row-button-remind = 无回复时提醒我
settings-row-button-read = 标记为已读或未读
settings-row-button-star = 加星标
settings-row-button-trash = 移到废纸篓
settings-row-button-spam = 举报垃圾邮件
settings-newest-first = 最新邮件在前
settings-newest-first-detail = 打开对话时，最新的邮件显示在顶部。
settings-conversations = 将邮件分组为对话
settings-conversations-detail = 回复合并在同一行。关闭后，列表会单独显示每封邮件。
settings-pictures = 头像

# The mail text size's names, in Settings and over each message.
settings-text-size-small = 小
settings-text-size-default = 默认
settings-text-size-medium = 中
settings-text-size-large = 大
settings-text-size-extra-large = 特大
settings-text-size-huge = 超大
settings-text-size-largest = 最大
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = 文字大小：{ $size }
settings-text-size-back-to-default = 恢复默认

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = 自动
settings-app-icon-nimbra-light = Nimbra 浅色
settings-app-icon-nimbra-dark = Nimbra 深色
settings-app-icon-daybreak = 破晓
settings-app-icon-borealis = 极光
settings-app-icon-ember = 余烬
settings-app-icon-tide = 潮汐
settings-app-icon-graphite = 石墨
settings-app-icon-paper = 纸张
settings-app-icon-full-moon = 满月
settings-app-icon-synthwave = 合成波
settings-app-icon-sakura = 樱花
settings-app-icon-spectrum = 光谱
settings-app-icon-luxe = 奢华
settings-app-icon-blue-moon = 蓝月
settings-app-icon-lunar-tide = 月潮
settings-app-icon-starlight = 星光
settings-app-icon-detail = 显示在{ -dock }中，Nimbra 关闭时也会显示。

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = 通讯录
settings-apple-contacts = Apple 通讯录
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = 重试
settings-contacts-allow = 允许访问
settings-contacts-open-settings = 打开系统设置
settings-encrypted-dns = 加密 DNS
settings-encrypted-dns-detail = 头像查询通过 HTTPS 发送到 1.1.1.1。

# Settings › Reading

settings-mark-read = 标记为已读
settings-mark-read-opened = 打开时
settings-mark-read-after =
    { $n ->
       *[other] { $n } 秒后
    }
settings-mark-read-manually = 手动
settings-space-next-unread = 空格键打开下一封未读
settings-space-next-unread-detail = 到达邮件末尾时，按空格键会转到下一个未读会话。
settings-original = 显示原始格式
settings-original-detail = 按 ⇧V 可切换单封邮件。
settings-images = 载入远程图片
settings-images-detail = 图片可能会让发件人知道你已打开他们的邮件。
settings-images-from = 始终载入图片的发件人
settings-images-from-what = 即使关闭了图片，只要邮件证明确实来自他们，其远程图片也会载入。
settings-images-from-how = 要添加发件人或域名，请在其邮件中“载入图片”下方选择“始终载入”。
settings-images-from-none = 暂无
settings-images-from-remove = 移除
settings-reader-images = 在阅读器视图中显示图片
settings-reader-images-detail = 关闭后可专注阅读文字。仍可单独显示某封邮件的图片。
settings-dark-emails = 在深色主题中调暗邮件
settings-dark-emails-detail = 图片保留原有颜色。

# Settings › Composing

settings-undo-send = 撤销发送
settings-undo-send-off = 关闭
settings-quote = 在回复中包含原始邮件
settings-done-after-answer = 回复或转发后标记为完成
settings-done-after-answer-detail = 邮件发送后，该对话会离开收件箱，与“完成”相同。
settings-send-from = 新邮件的发件地址
settings-send-from-detail = 用于“所有收件箱”和来自其他应用的链接。在单个账户中，使用该账户自己的地址。

# Settings › Composing › Addresses

settings-addresses = 地址
settings-addresses-no-account = 添加账户后即可从其其他地址发送邮件。
settings-addresses-account = 账户
settings-addresses-account-gmail = 此账户可以用来发送邮件的地址，按 Gmail 中的列表显示。
settings-addresses-account-jmap = 此账户可以用来发送邮件的地址，按其服务器中的列表显示，以及你添加的地址。
settings-addresses-account-other = 此账户用来发送邮件的其他地址。回复会从原邮件的收件地址发出。
settings-addresses-name = 你的名字
settings-addresses-name-detail = 从此地址发出的邮件会带上它，例如“John Smith <john@smith.com>”。留空则只发送地址。
settings-always-bcc = 始终密送
settings-always-bcc-detail = 此账户发出的每封邮件（包括回复和转发）都会密送给这些地址。用逗号分隔。可在单封邮件的密送栏中移除。
# { $address } is where replies go.
settings-addresses-reply-to = 回复将发送至 { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = 来自 Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = 通过 { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = 来自 { $server }
settings-addresses-gmail-default = 新邮件默认从此地址发出，与 Gmail 相同。
settings-addresses-remove = 移除地址
settings-addresses-unaligned = Gmail 通过自己的服务器发送此地址的邮件，因此部分收件人可能会将其视为垃圾邮件。请在 Gmail 中通过该地址自己的 SMTP 服务器发送，或将 Gmail 添加到其域名的 SPF 和 DKIM 中。
settings-addresses-add-gmail = 添加地址
settings-addresses-add-gmail-detail = Gmail 会先确认该地址属于你。准备就绪后，Nimbra 会自动获取。
settings-addresses-open-gmail = 打开 Gmail 设置
settings-addresses-add = 添加
# Under the card of addresses.
settings-addresses-caption-gmail = 这些地址来自 Gmail 中的“用这个地址发送邮件”，并与其保持同步。只有在 Gmail 中确认后，Gmail 才会从该地址发送邮件。
settings-addresses-caption-jmap = 请先在服务商的设置中将地址添加为身份。准备就绪后，Nimbra 会自动获取；对于手动输入的地址，只有在某个身份涵盖它时才会从其发送。
settings-addresses-caption-other = 请先在你的邮件服务商处设置该地址。Nimbra 会通过此账户的服务器从该地址发送邮件；不认识该地址的服务器可能会拒绝邮件，或改用你自己的地址发送。
# Why an address typed in could not be added.
settings-addresses-not-an-address = 这不是一个电子邮件地址。
settings-addresses-own-address = 这是账户本身的地址。
settings-addresses-already-there = 该地址已存在。

# Settings › Composing › Signatures

settings-signatures = 签名
settings-signatures-by-address = 按地址设置签名
settings-signature-gmail-own = Gmail 中有此地址的签名。可将其用作账户的默认签名。
settings-signature-use-gmail = 使用 Gmail 的签名
settings-signature-use-gmail-tip = 添加 Gmail 中此地址的签名
settings-signature-account-default = 账户默认
settings-signature-none = 无签名
settings-signatures-no-account = 添加账户后即可为其设置签名。
settings-signatures-account = 每个账户都有自己的签名，以及所有账户共享的签名。
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = 每个账户最多可有 { $n } 个签名。
settings-signature-new = 新建签名
settings-signature-sent-with = 通过 Nimbra 发送
# Beside the default signature, and its badge.
settings-signature-default = 默认
settings-signature-make-default = 设为默认
settings-signature-none-detail-empty = 此账户的邮件没有签名。请通过“新建签名”创建一个。
settings-signature-none-detail = 此账户的邮件开始时不带签名。需要时可在撰写窗口中选择一个。
settings-signature-shared = 在所有账户中使用
settings-signature-shared-detail = 所有账户使用同一签名。在此处所做的更改会显示在每个账户中。
# Over the signature's name field (shown in capitals).
settings-signature-name = 名称
settings-signature-delete = 删除签名
# The editor's three forms.
settings-signature-text = 文本
settings-signature-html = HTML
settings-signature-preview = 预览
settings-signature-mode-a11y = 签名格式
settings-signature-text-hint = 格式与邮件相同：{ -mod }B、{ -mod }I、{ -mod }U，{ -mod }K 添加链接。
settings-signature-html-hint = 存储时会移除脚本、表单和不安全的链接。
settings-signature-preview-hint = 图片保存在这台{ -device }上。
settings-signature-refresh-images = 刷新图片
settings-signature-ai-tip = 用写作辅助生成
settings-signature-ai-placeholder = 描述你的签名：姓名、职位、电话、链接…
settings-signature-ai-change = 提出修改：更小、加个链接、分两栏…
settings-signature-ai-hint = 说明要包含什么：姓名、职位、公司、电话、网站和颜色。如需徽标，请提供它的 https:// 地址。每次回答都会替换签名，“撤销”可恢复上一个。
settings-signature-ai-go = 生成
settings-signature-ai-stop = 停止
settings-signature-ai-writing = 正在撰写签名…
settings-signature-ai-notice = 这会把你的要求和当前签名发送给 { $provider }，并适用其条款。只会询问一次。
settings-signature-ai-undo = 撤销
settings-signature-ai-undo-tip = 恢复到写作辅助修改之前的签名
settings-signature-html-only = 此签名包含文本编辑器无法保留的 HTML。请以 HTML 编辑。
settings-signature-edit-html = 以 HTML 编辑
settings-signature-empty = 此签名为空。
settings-signature-placeholder = 撰写你的签名…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = 图片
settings-signature-picture-detail = 徽标或照片：PNG、JPEG、GIF 或 WebP。它会放在每封邮件里，而不是作为附件。它会插入到光标处：拖动可移动，点按可调整大小。
settings-signature-picture-add = 添加图片…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = 正在添加…
# The Open dialog's button.
settings-signature-picture-prompt = 选择
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = 无法读取该文件。
settings-signature-picture-too-large = 该文件超过 10 MB。请选择更小的文件。
settings-signature-picture-not-picture = Nimbra 无法使用该文件。请选择 PNG、JPEG、GIF 或 WebP 图片。
settings-signature-picture-too-detailed = 这张图片对签名来说太复杂了。简单一些的徽标效果最好。
settings-signature-picture-not-saved = 无法将图片保存到这台{ -device }上。

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = 要删除“{ $name }”吗？
settings-signature-delete-shared = 此签名为共享签名，因此所有账户都会失去它。已发送的邮件和草稿中的签名保持不变。
settings-signature-delete-detail = 新邮件将无法再使用它。已发送的邮件和草稿中的签名保持不变。
settings-signature-delete-confirm = 删除

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = 按键方案
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [1] 有一项与 { $preset } 的不同
       *[other] 有 { $n } 项与 { $preset } 的不同
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = 要重置所有快捷键吗？
settings-shortcuts-reset-confirm = 重置
settings-shortcuts-reset-own =
    { $n ->
        [1] 你更改的那个快捷键将恢复为其原本的按键。
       *[other] 你更改的 { $n } 个快捷键将恢复为其原本的按键。
    }
settings-shortcuts-reset-to =
    { $n ->
        [1] 你更改的那个快捷键将恢复为 { $preset } 的按键。
       *[other] 你更改的 { $n } 个快捷键将恢复为 { $preset } 的按键。
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = 要使用 { $preset } 的快捷键吗？
settings-shortcuts-preset-confirm = 使用 { $preset } 的
settings-shortcuts-preset-detail =
    { $n ->
        [1] 你更改的那个快捷键也将改用 { $preset } 的按键。
       *[other] 你更改的 { $n } 个快捷键也将改用 { $preset } 的按键。
    }

# Settings › Notifications

settings-notify = 收到新邮件时通知我
settings-mute-new-mail = 静音新邮件通知
settings-mute-spaces = 静音空间
# Under a switch the system's settings keep from working.
settings-notifications-blocked = 已在{ -notification-settings }中为 Nimbra 关闭。
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = 发送测试
settings-notification-testing = 正在等待系统…
settings-notification-failed = 无法发送通知。请检查系统设置。
settings-guide-ask = 允许新邮件通知
settings-guide-ask-detail = 你的 { -device } 会询问是否允许 Nimbra 向你发送通知。
settings-guide-allow = 请求权限
settings-guide-prompt = 正在等待权限
settings-guide-prompt-detail = 在 { -os } 的通知请求中选择“允许”。
settings-guide-checking = 正在检查通知设置…
settings-guide-bundle = 打开 Nimbra.app 以设置通知。
settings-guide-unavailable = 无法访问通知设置
settings-guide-manual = 打开“系统设置 › 通知 › Nimbra”，然后返回这里。
settings-guide-blocked = 此 { -device } 上的 Nimbra 通知已关闭
settings-guide-still-blocked = 系统设置中的通知仍处于关闭状态
settings-guide-still-quiet = 系统设置中的横幅仍处于关闭状态
settings-guide-allow-detail = 在“系统设置 › 通知 › Nimbra”中打开“允许通知”。返回这里进行测试。
settings-guide-quiet = 横幅已关闭
settings-guide-banner-detail = 在“系统设置 › 通知 › Nimbra”中选择“横幅”或“提醒”。返回这里进行测试。
settings-guide-open = 打开系统设置
settings-guide-check = 再次检查
settings-guide-ready = 已允许通知
settings-guide-sample = 这是来自 Nimbra 的测试通知。
settings-guide-test-detail = 发送一条测试横幅，不会用到你的任何邮件。
settings-guide-confirm = 你看到测试横幅了吗？
settings-guide-seen = 是，看到了
settings-guide-not-seen = 否
settings-guide-done = 通知正常工作
settings-guide-missing = 检查专注模式和横幅设置
settings-guide-focus = 在控制中心检查专注模式是否将 Nimbra 静音。在“系统设置 › 通知 › Nimbra”中选择“横幅”或“提醒”。然后再试一次。
settings-notify-about = 通知范围
settings-notify-inbox = 收件箱
settings-notify-all-folders = 所有文件夹
settings-notify-all-folders-detail = 也包括你自己的文件夹和标签。但从不包括垃圾邮件、废纸篓或已发送。
settings-sound = 播放声音
settings-sound-hear = 试听
settings-notification-pictures = 显示发件人头像
settings-notification-buttons = 通知按钮
settings-badge = App 图标标记
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = 在菜单栏中显示未读数
settings-menu-bar-count-off = 在“通用”中打开“在菜单栏中显示 Nimbra”后即可使用。
settings-badge-counts = 标记计数
settings-badge-spaces = 计入标记的空间

# Settings › Privacy & Security

settings-mail-here = 这台{ -device }上的邮件
settings-keep-mail = 在这台{ -device }上保留邮件的时长
settings-keep-mail-every = 适用于所有账户。每个账户可在“账户”中它自己的页面上单独设置。
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
       *[other] { $n } 周
    }
settings-keep-months =
    { $n ->
       *[other] { $n } 个月
    }
settings-keep-years =
    { $n ->
       *[other] { $n } 年
    }
settings-keep-everything = 全部
settings-clear = 清除这台{ -device }上保存的邮件
settings-clear-detail = 你的邮件仍保留在服务器上，需要时会重新下载。
settings-clear-detail-contacts = 你的邮件仍保留在服务器上，需要时会重新下载。Nimbra 从 Apple 通讯录中保存的内容也会被删除，并且会关闭 Apple 通讯录。
settings-clear-button = 清除
# Privacy's Clear: every account's mail.
settings-clear-all-button = 全部清除
# The Clear button once clicked, asking for a second click.
settings-clear-armed = 再次点按以清除
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = 这台{ -device }上已使用
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
       *[other] { $messages }，分布在 { $accounts } 个账户中
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
       *[other] { $count } 封邮件
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = 此账户 · { $size }
settings-storage-other-accounts = 其他账户 · { $size }
settings-storage-other-apps = 其他 App · { $size }
settings-storage-free = 可用 · { $free }，共 { $total }
settings-usage-counts = 匿名使用计数
settings-usage-counts-detail = 每次启动时发送一次计数，附带 App 和 { -os } 的版本：不含 ID、不含地址、不含任何有关你邮件的信息。这能让我们知道有多少人在使用 Nimbra。
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = 磁盘加密
settings-fact-encrypted-detail =
    { $os ->
        [macos] 这台{ -device }上的邮件由一个仅保存在你的钥匙串中的密钥加密。
        [windows] 这台{ -device }上的邮件由一个仅保存在 Windows 凭据管理器中的密钥加密。
       *[linux] 这台{ -device }上的邮件由一个仅保存在你的登录密钥环中的密钥加密。
    }
settings-fact-sign-ins =
    { $os ->
        [macos] 登录信息保存在钥匙串中
        [windows] 登录信息保存在凭据管理器中
       *[linux] 登录信息保存在密钥环中
    }
settings-fact-sign-ins-detail = 密码和登录信息从不写入文件。
settings-fact-scopes = 只取所需
settings-fact-scopes-detail = Nimbra 只请求读取、整理和发送权限。永久删除时会单独请求一次。
settings-fact-safe = 安全显示邮件
settings-fact-safe-detail = 脚本从不运行，链接在你的浏览器中打开。远程图片可能会让发件人知道你已打开邮件，是否载入由你在“设置 › 阅读”中决定。
settings-shortcuts-how = 点按快捷键以更改。按 Esc 取消。
settings-shortcuts-search-clear = 清除
settings-shortcuts-no-match = 没有匹配的快捷键
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = 没有名为“{ $query }”的快捷键。请换个词试试。
settings-shortcuts-reset-all = 重置所有快捷键
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = 输入快捷键
settings-shortcuts-no-key = 无按键
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = 重置
settings-shortcuts-replace = 替换
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one }和{ $two }
settings-shortcuts-more = { $one }、{ $two }和另外 { $n } 项
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = 其按键（{ $key }）现在由“{ $names }”使用。要收回吗？
settings-shortcuts-replace-question = { $key } 已由“{ $names }”使用。要替换吗？
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] 此处请使用带 ⌘ 或 ⌃ 的按键，以免输入到你的邮件中。
       *[other] 此处请使用带 Ctrl 的按键，以免输入到你的邮件中。
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } 用于“{ $name }”，无法更改。

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = 版本 { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = 版本 { $version } · { $status }
settings-about-restart = 重新启动以更新
settings-about-update-now = 立即更新
settings-about-updating = 正在更新…
settings-about-check = 检查更新
settings-about-checking = 正在检查…
settings-about-website = 访问网站
# Opens the newsletter question again.
settings-about-news = 获取 Nimbra 资讯
settings-about-privacy = 隐私
settings-about-terms = 条款

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = 你通讯录中联系人名片上的照片。在这台{ -device }上读取，从不发送到任何地方。
settings-source-business = 企业标志
settings-source-business-detail = 公司自己的标志，仅显示在经证实来自该公司的邮件上。
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = 用户在 Gravatar 上设置的图片。Gravatar 会获得其地址的哈希值（可据此匹配到该地址）以及你的 IP 地址。
settings-source-website = 网站图标
settings-source-website-detail = 发件人公司网站的图标。该网站会看到你的 IP 地址。
settings-source-google = Google 图标
settings-source-google-detail = 与 Google 保存的图标相同，用于拒绝应用访问的网站。Google 会看到发件人的域名和你的 IP 地址。
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = 图片
settings-signature-image-alt = 图片：{ $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = 编辑账户
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = 名称
settings-account-nickname-detail = 在侧边栏中代替地址显示。不会被发送。
settings-account-color = 颜色
settings-account-color-detail = 显示此账户时，用此颜色标示侧边栏中的选中项。
settings-account-avatar-color = 头像颜色
settings-account-avatar-color-detail = 没有照片时显示在你的姓名首字母后面，你的邮件中也是如此。
settings-mailbox-behaviors = 邮箱行为
settings-mailbox-behavior = 邮箱行为
settings-mailbox-archive = 归档
settings-mailbox-trash = 废纸篓
settings-mailbox-spam = 垃圾邮件
settings-mailbox-sent = 已发送
settings-mailbox-drafts = 草稿
settings-mailbox-server = 服务器默认
settings-mailbox-default = { $name }（默认）
settings-mailbox-all-mail = 所有邮件
settings-mailbox-gmail-detail = 归档时还可以添加标签。Gmail 保留自己的废纸篓、垃圾邮件、已发送和草稿。
settings-mailbox-missing = 所选文件夹已不在服务器上，因此使用默认文件夹。
settings-mailbox-emptied = 清空会永久删除此文件夹中的所有邮件。
settings-mailbox-trash-title = 要将“{ $folder }”用作废纸篓吗？
settings-mailbox-spam-title = 要将“{ $folder }”用作垃圾邮件吗？
settings-mailbox-use-trash = 用作废纸篓
settings-mailbox-use-spam = 用作垃圾邮件
# The group title above signing in again.
settings-account-sign-in = 登录
settings-account-change-servers = 更改服务器
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = 收件 { $incoming }，发件 { $outgoing }。更改服务器或密码后，Nimbra 会先检查再保存。
settings-account-token-detail = 使用 Fastmail 的 API 令牌登录。旧令牌失效时请新建一个。
settings-account-password-detail = 使用密码或 API 密钥登录。
settings-account-sign-in-microsoft = 在浏览器中使用 Microsoft 登录。
settings-account-sign-in-google = 在浏览器中使用 Google 登录。
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = 共享邮箱
settings-account-shared-detail = 你在 Microsoft 365 中拥有完全访问权限的邮箱，例如 support@。它们显示在边栏的“共享”下。
settings-account-shared-add = 添加
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = 正在检查…
settings-account-shared-remove = 移除共享邮箱
# The group title above the account's mail on this device.
settings-account-storage = 存储空间
settings-account-storage-here = 在这台{ -device }上
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }，自 { $date } 起保存
settings-account-storage-nothing = 尚未保存任何邮件
settings-account-clear = 清除此账户的邮件
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = 可释放约 { $size }。邮件仍保留在服务器上，并会按需重新下载。账户保持登录状态。

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = 正在载入…
settings-assistants-on = 允许助手使用 Nimbra
settings-assistants-on-detail = Claude、Cursor 以及其他支持 MCP 的 App 可以访问你在下方允许的账户。在你为账户选择权限级别之前，不会共享任何内容。
settings-assistants-accounts = 账户
settings-assistants-live = 正在使用 Nimbra
settings-assistants-off = 关闭
settings-assistants-read = 读取
settings-assistants-triage = 整理
settings-assistants-drafts = 草稿
settings-assistants-send = 发送
settings-assistants-off-detail = 助手无法查看此账户。
settings-assistants-read-detail = 助手可以搜索和阅读此账户的邮件和附件。
settings-assistants-triage-detail = 还可以归档、移到废纸篓、加星标或标签，以及标记为已读或未读。
settings-assistants-drafts-detail = 还可以撰写草稿。草稿只会保存在“草稿”中。
settings-assistants-send-detail = 还可以请求发送草稿。Nimbra 会逐封向你显示，只有你同意才会发送。
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = 这台{ -device }上的文件
settings-assistants-files-label = 附加到草稿
settings-assistants-files-none = 无
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = 选取文件夹…
settings-assistants-files-any = 任何文件
settings-assistants-files-none-detail = 助手只能附加你邮件中的文件，以及它们自己编写的文本文件。
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = { $folder } 及其中文件夹里的文件。
settings-assistants-files-any-detail = 你能打开的任何文件，但隐藏文件以及系统和 App 为自己保留的内容除外。
settings-assistants-files-any-warning = 即使是邮件让它这样做，助手也可以把你的任何文件附加到草稿中。发送前请检查每个文件。
# The button of the system's folder picker.
settings-assistants-files-choose = 允许
settings-assistants-connect-title = 连接助手
settings-assistants-claude-code = 在终端中运行一次此命令，即可将 Nimbra 添加到 Claude Code。
settings-assistants-copy = 拷贝
settings-assistants-copied = 已拷贝。请将其粘贴到助手要求的位置。
settings-assistants-connect = 连接
settings-assistants-disconnect = 断开连接
settings-assistants-connected = { $name } 已连接到 Nimbra。
settings-assistants-not-connected = 将 Nimbra 添加到 { $name } 的设置中。
settings-assistants-not-installed = 这台电脑上尚未设置 { $name }。
settings-assistants-restart-app = 已连接。重新启动该 App 即可在其中看到 Nimbra。
settings-assistants-removed = 已断开连接。
settings-assistants-status-connected = 已连接
settings-assistants-status-ready = 未连接
settings-assistants-status-missing = 未安装
settings-assistants-other = 其他 App
settings-assistants-other-detail = 对于任何运行本地 MCP 服务器的 App，请提供此命令。
settings-assistants-clients = 你已回应的助手
settings-assistants-allowed = 已允许
settings-assistants-refused = 不允许
settings-assistants-forget = 移除
settings-assistants-activity = 最近活动
settings-assistants-activity-all = 所有活动
settings-assistants-clear = 清除活动记录
settings-assistants-clear-detail = 移除助手操作的记录。这不会撤销它们已执行的任何操作。
settings-assistants-clear-button = 清除
settings-assistants-clear-armed = 再次点按以清除
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } 查看了你的账户
settings-assistants-did-mailboxes = { $name } 列出了邮箱
settings-assistants-did-list = { $name } 列出了对话
settings-assistants-did-search = { $name } 搜索了你的邮件
settings-assistants-did-read = { $name } 阅读了一个对话
settings-assistants-did-open = { $name } 查看了你打开的邮件
settings-assistants-did-attachments = { $name } 查看了附件
settings-assistants-did-change = { $name } 整理了对话
settings-assistants-did-draft = { $name } 撰写了一份草稿
settings-assistants-did-edit-draft = { $name } 编辑了一份草稿
settings-assistants-did-delete-draft = { $name } 删除了一份草稿
settings-assistants-did-send = { $name } 请求发送一份草稿
settings-assistants-no-activity = 暂无记录。
settings-assistants-was-refused = 已拒绝
settings-assistants-failed = 失败
settings-assistants-facts = 隐私与安全
settings-assistants-fact-provider-title = 你的邮件会发送给助手的提供商
settings-assistants-fact-provider = 助手读取的邮件将按照该提供商的条款处理。Nimbra 绝不会用你的邮件进行训练。
settings-assistants-fact-send-title = 每封邮件都由你批准
settings-assistants-fact-send = 未经你在 Nimbra 中同意，不会发送任何内容；发送后几秒内你仍可撤销。
settings-assistants-fact-never-title = 有些操作始终禁止
settings-assistants-fact-never = 助手永远无法永久删除邮件、更改过滤规则或设置，也无法看到你的登录信息。
settings-assistants-fact-injection-title = 邮件可能包含指令
settings-assistants-fact-injection = 电子邮件可能会试图向助手下达指令。只为每个账户授予所需的权限级别。
settings-sidebar = 边栏
settings-sidebar-inbox-stays = 只有一个账户时，这是通往收件箱的路，所以会保留。
settings-sidebar-hidden-row = 显示已隐藏邮箱的行
settings-sidebar-hidden-row-detail = 在分区末尾显示“4 个已隐藏”，以便暂时显示它们。关闭后，可在这里重新打开。
settings-smime = S/MIME
settings-smime-certificate = 证书
settings-smime-certificate-detail = 为你的邮件签名，并阅读为你加密的邮件。请以 .p12 或 .pfx 文件导入你的证书。
settings-smime-import = 导入…
settings-smime-import-prompt = 导入
settings-smime-import-button = 导入
settings-smime-cancel = 取消
settings-smime-password = { $file } 的密码
settings-smime-password-detail = 导出该文件时使用的密码。Nimbra 将证书保存在{ -secrets }中，从不保存文件或其密码。
settings-smime-password-placeholder = 密码
settings-smime-issued = 由 { $issuer } 颁发，有效期至 { $date }
settings-smime-remove = 移除
settings-smime-remove-ask = 要移除 { $address } 的证书吗？
settings-smime-remove-detail = 在你重新导入之前，为它加密的邮件无法在这台{ -device }上打开。
settings-smime-sign = 为新邮件签名
settings-smime-sign-detail = 收件人可以看到邮件来自你且未被更改。
settings-smime-encrypt = 加密新邮件
settings-smime-encrypt-detail = 只有拥有证书的收件人才能阅读。收件人给你发送签名邮件后，Nimbra 就会有其证书。
settings-smime-unreadable = 无法读取该文件。
settings-smime-wrong-password = 该密码无法打开文件。
settings-smime-no-key = 文件中有证书，但没有私钥。请连同私钥重新导出。
settings-smime-not-for-mail = 此证书不能用于为邮件签名或加密。
settings-smime-not-for-address = 此证书属于另一个地址，而非此账户的地址。
settings-smime-expired = 此证书已过期。
settings-smime-keychain = 无法将证书保存到{ -secrets }。
settings-openpgp = OpenPGP
settings-openpgp-key = 密钥
settings-openpgp-key-detail = 为你的邮件签名，并阅读为你加密的邮件。请创建密钥，或以 .asc、.gpg 或 .key 文件导入你的密钥。
settings-openpgp-create = 创建密钥
settings-openpgp-creating = 正在创建…
settings-openpgp-import = 导入…
settings-openpgp-import-prompt = 导入
settings-openpgp-import-button = 导入
settings-openpgp-cancel = 取消
settings-openpgp-passphrase = { $file } 的密码短语
settings-openpgp-passphrase-detail = 此密钥受密码短语保护。Nimbra 只询问一次，并将密钥保存在{ -secrets }中，从不保存文件或其密码短语。
settings-openpgp-passphrase-placeholder = 密码短语
settings-openpgp-fingerprint = 指纹 { $fingerprint }
settings-openpgp-details = { $algorithm }，创建于 { $created }
settings-openpgp-details-expires = { $algorithm }，创建于 { $created }，{ $expires } 过期
settings-openpgp-public = 公钥
settings-openpgp-public-detail = 分享公钥，让别人可以给你发送加密邮件，并核对你的签名。
settings-openpgp-export = 导出…
settings-openpgp-backup = 备份私钥
settings-openpgp-backup-detail = 任何拿到此文件的人都能阅读为你加密的邮件，并以你的身份签名。请将其保存在安全的地方。
settings-openpgp-backup-button = 备份…
settings-openpgp-backup-passphrase = 备份的密码短语
settings-openpgp-backup-passphrase-detail = 用于保护该文件。再次导入密钥时需要它。留空则不设密码短语，直接存储密钥。
settings-openpgp-backup-file = secret
settings-openpgp-save = 存储…
settings-openpgp-saved = 已存储“{ $name }”。
settings-openpgp-not-saved = 无法存储文件：{ $error }
settings-openpgp-remove = 移除
settings-openpgp-remove-ask = 要移除 { $address } 的 OpenPGP 密钥吗？
settings-openpgp-remove-detail = 在你重新导入之前，为它加密的邮件无法在这台{ -device }上打开。如果这是唯一的副本，请先备份。
settings-openpgp-scheme = 新邮件使用
settings-openpgp-scheme-detail = 这个账户既有 S/MIME 证书，也有 OpenPGP 密钥。请选择为新邮件签名和加密时使用哪一个。
settings-openpgp-sign = 用 OpenPGP 为新邮件签名
settings-openpgp-sign-detail = 收件人可以看到邮件来自你且未被更改。
settings-openpgp-encrypt = 用 OpenPGP 加密新邮件
settings-openpgp-encrypt-detail = 只有 Nimbra 拥有其 OpenPGP 密钥的收件人才能阅读。
settings-openpgp-unreadable = 该文件不是 OpenPGP 密钥。
settings-openpgp-wrong-passphrase = 该密码短语无法解锁密钥。
settings-openpgp-no-secret = 这是公钥。请导入私钥，以便签名和阅读加密邮件。
settings-openpgp-not-for-address = 此密钥属于另一个地址，而非此账户的地址。
settings-openpgp-unusable = 此密钥已过期、已被吊销，或无法使用。
settings-openpgp-keychain = 无法将密钥保存到{ -secrets }。
settings-openpgp-not-created = 无法创建密钥：{ $error }
settings-openpgp-people = 他人的 OpenPGP 密钥
settings-openpgp-people-detail = Nimbra 用这些密钥为发给他人的邮件加密，并核对他们的签名。
settings-openpgp-people-import-title = 导入公钥
settings-openpgp-people-empty = 还没有密钥
settings-openpgp-people-empty-detail = 当你导入密钥、在写邮件时找到密钥，或从邮件中添加密钥时，Nimbra 会添加它。
settings-openpgp-people-added =
    { $count ->
       *[other] 已添加 { $count } 个密钥。
    }
settings-openpgp-origin-imported = 已导入
settings-openpgp-origin-autocrypt = 来自对方的邮件
settings-openpgp-origin-wkd = 来自对方的域名
settings-openpgp-origin-keyserver = 来自 keys.openpgp.org
settings-openpgp-origin-attached = 附在邮件中
settings-openpgp-origin-manual = 由你添加
settings-openpgp-trust-unverified = 未验证
settings-openpgp-trust-verified = 已验证
settings-openpgp-trust-changed = 已更改
settings-openpgp-verify = 验证…
settings-openpgp-verify-ask = 与 { $address } 核对此指纹
settings-openpgp-verify-detail = 请对方当面或在通话中把他们的指纹读给你听。只有每一组都一致时，才标记为已验证。
settings-openpgp-mark-verified = 标记为已验证
settings-openpgp-remove-key-ask = 要移除 { $address } 的密钥吗？
settings-openpgp-remove-key-detail = 在 Nimbra 再次拥有对方的密钥之前，无法加密发给 { $address } 的邮件。
settings-attachment-reminder = 附件提醒
settings-attachment-reminder-detail = 发送前，如果邮件提到附件却没有附件，会先询问。
settings-compose-in-window = 在新窗口中打开新邮件和回复
