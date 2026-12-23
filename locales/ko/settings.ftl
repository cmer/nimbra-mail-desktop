# Settings › General

settings-language = 언어
settings-language-detail = 메뉴, 설정 및 알림에 사용됩니다. 시스템을 선택하면 { -device }에 설정된 언어를 사용합니다.
settings-language-system = 시스템

# The sections, in the sidebar and as each page's title.
settings-tab-general = 일반
settings-tab-accounts = 계정
settings-tab-appearance = 화면 모드
settings-tab-reading = 읽기
settings-tab-composing = 작성
settings-tab-notifications = 알림
settings-tab-privacy = 개인정보 보호 및 보안
settings-tab-assistants = 어시스턴트 MCP
settings-tab-shortcuts = 단축키
settings-tab-about = 정보
settings-tab-diagnostics = 진단
settings-sections-a11y = 설정 섹션

settings-cancel = 취소

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = 제목 없음
settings-address-name-placeholder = 홍길동
settings-always-bcc-placeholder = archive@example.com
settings-alias-name-placeholder = 이름
settings-search = 설정 검색
settings-shortcuts-search = 단축키 검색

# Settings search results.
settings-search-empty = 일치하는 설정 없음

# Settings › Diagnostics

settings-diagnostics-detail = Nimbra의 작동 상태에 대한 보고서로, 계정 불러오기가 끝나지 않는 등의 문제 해결에 도움이 됩니다. 이 컴퓨터에서 만들어지며, 직접 보내거나 복사하기 전에는 어디에도 전송되지 않습니다. 주소, 암호 및 로그인 정보는 가려지며 메일 내용은 포함되지 않습니다.
settings-diagnostics-making = 보고서를 만드는 중…
settings-diagnostics-email = 지원팀에 이메일 보내기
# { $address } is support's email address.
settings-diagnostics-emailed = 보고서가 첨부된 { $address } 수신 메시지가 기본 윈도우에 열려 있습니다. 어떤 일이 있었는지 적은 다음 보내십시오.
settings-diagnostics-copy = 복사
settings-diagnostics-copied = 복사했습니다. { $address }에 보내는 메시지나 GitHub 보고서에 붙여넣으십시오.
settings-diagnostics-log = 로그 파일 보기
settings-diagnostics-refresh = 새로 고침
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Nimbra의 작동 상태에 대한 보고서로, 계정 불러오기가 끝나지 않는 등의 문제 해결에 도움이 됩니다. 이 컴퓨터에서 만들어지며, 직접 보내거나 복사하기 전에는 어디에도 전송되지 않습니다.
settings-diagnostics-private = 주소, 암호 및 로그인 정보는 가려지며 메일 내용은 포함되지 않습니다.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = 보고서 작성
settings-diagnostics-mailbox = 표시 중인 메일함
settings-diagnostics-state-sample = 샘플 메일
settings-diagnostics-state-signed-out = 로그아웃됨
settings-diagnostics-state-signing-in = 로그인 중
settings-diagnostics-state-loading = 불러오는 중
settings-diagnostics-state-loaded = 불러옴
settings-diagnostics-state-failed = 실패
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
       *[other] 서버 기다리는 중, { $count }번 시도
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = 아직 계정이 없습니다
settings-diagnostics-shown = 표시 중
settings-diagnostics-all-kept = 모두 보관됨
settings-diagnostics-downloading = 다운로드 중
settings-diagnostics-paused = 일시 정지됨
settings-diagnostics-stopped = 중지됨
settings-diagnostics-not-started = 시작 안 됨
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
       *[other] 대화 { $count }개
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = { $month }까지
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = 마지막 오류: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = 보내기 대기 중
settings-diagnostics-changes =
    { $n ->
       *[other] 변경 { $count }개
    }
settings-diagnostics-stuck =
    { $n ->
       *[other] 연속 { $count }번 중지됨
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = 마지막 시도: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = 로그
settings-diagnostics-lines =
    { $n ->
       *[other] { $count }줄
    }
settings-diagnostics-no-log = 이 시스템에는 로그가 없습니다.
settings-diagnostics-log-empty = 로그가 비어 있습니다.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = 줄 바꿈
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = 로그 지우기
settings-diagnostics-clear-title = 로그를 지우시겠습니까?
settings-diagnostics-clear-detail = 이 컴퓨터에 있는 Nimbra 로그가 비워지고, 새 줄은 지금부터 기록됩니다. 이 작업은 되돌릴 수 없습니다.
settings-diagnostics-clear-confirm = 지우기
settings-diagnostics-clear-failed = 로그를 지울 수 없습니다.

# Settings › Privacy & Security › Blocked senders

settings-blocked = 차단된 발신자
settings-blocked-what = 이들의 메일은 읽음으로 표시되어 바로 차단됨 라벨로 이동하며, 알림이 표시되지 않습니다.
settings-blocked-how = 차단하려면 해당 사람의 메시지를 열고 그 메시지의 ⋯ 메뉴에서 차단을 선택하십시오.
settings-blocked-none = 차단된 사람 없음
settings-blocked-unblock = 차단 해제
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = 없음

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS에서 Nimbra를 기본 메일 앱으로 설정하지 않았습니다. 잠시 후 다시 시도하십시오.
        [windows] Windows에서 Nimbra를 기본 메일 앱으로 설정하지 않았습니다. 잠시 후 다시 시도하십시오.
       *[linux] 시스템에서 Nimbra를 기본 메일 앱으로 설정하지 않았습니다. 잠시 후 다시 시도하십시오.
    }

# The dialog before removing an account.
settings-sign-out = 로그아웃
# { $email } is the account's address.
settings-sign-out-title = { $email }에서 로그아웃하겠습니까?
settings-sign-out-detail = Nimbra가 이 계정에서 로그아웃하고 이 { -device }에서 해당 메일을 삭제합니다. 서버에 있는 메일과 다른 계정은 그대로 유지됩니다.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = 계정 끄기
settings-account-turn-on = 계정 켜기
# The switch's tip when the account is the only one on.
settings-account-last-on = 하나 이상의 계정은 켜진 상태로 유지됩니다

# Settings › General

settings-login = 로그인 시 Nimbra 열기
settings-check-every = 새로운 메일 확인
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n }초
settings-minutes = { $n }분
settings-save-to = 첨부 파일 저장 위치
settings-save-downloads = 다운로드
# The choice that picks a folder (before one is picked).
settings-save-other = 기타…
settings-save-ask = 매번 묻기
# The button of the system's folder picker.
settings-save-choose = 선택
# { $folder } is the folder's name.
settings-save-ask-detail = 파일마다 묻고, { $folder }에서 시작합니다.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] 메뉴 막대에 Nimbra 표시
       *[other] 알림 영역에 Nimbra 유지
    }
settings-tray-detail =
    { $os ->
        [macos] 메뉴 막대의 아이콘에서 Nimbra를 열거나, 새로운 메일을 확인하거나, 종료할 수 있습니다.
       *[other] 윈도우를 닫아도 Nimbra는 알림 영역에서 계속 실행되며 새로운 메일을 확인하고 알려 줍니다. 종료하려면 아이콘의 메뉴를 사용하십시오.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = 데스크톱에 Nimbra를 둘 알림 영역이 없으므로 윈도우를 닫으면 Nimbra가 종료됩니다.
settings-auto-update = 자동으로 업데이트
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] 몇 시간마다 nimbra.me에서 새 버전을 확인하고, 백그라운드에서 다운로드한 다음 재시작을 요청합니다. 확인할 때는 요청 외에 아무것도 보내지 않습니다.
        [windows] 몇 시간마다 GitHub의 Nimbra 릴리스에서 새 버전을 확인하고, 백그라운드에서 다운로드한 다음 재시작을 요청합니다. 확인할 때는 요청 외에 아무것도 보내지 않습니다.
       *[linux] 몇 시간마다 nimbra.me에서 새 버전을 확인하고 알려 드립니다. 시스템이 Nimbra 패키지 소스에서 설치하면 재시작하십시오. 확인할 때는 요청 외에 아무것도 보내지 않습니다.
    }
settings-mail-app = 기본 메일 앱
settings-mail-app-make-default = 기본으로 설정
settings-mail-app-windows = Windows 설정이 열립니다. 여기에서 이메일 앱으로 Nimbra를 선택하십시오.

# Settings › Accounts

settings-account-add = 계정 추가
settings-no-account = 아직 계정 없음
settings-drag-to-reorder = 드래그하여 순서 변경
# Tooltips of an account's photo.
settings-account-choose-picture = 사진 선택
settings-account-remove-picture = 사진 제거
settings-account-sign-in-again = 다시 로그인
settings-account-sign-in-again-tip = 새 암호 또는 API 키로 로그인
# A Fastmail account's button, for a new API token.
settings-account-new-token = 새 토큰
settings-account-new-token-tip = 새 API 토큰으로 로그인
settings-account-photo-sign-in-tip = Microsoft 사진을 표시하려면
settings-account-photo-microsoft = Microsoft 사진 표시
settings-account-photo-microsoft-detail = Microsoft에서 사진을 공유하도록 위의 다시 로그인을 클릭하십시오. 그전까지는 직접 사진을 선택할 수 있습니다.
settings-account-photo-google = Google 사진 표시
settings-account-photo-google-detail = 브라우저에서 이 계정으로 기본 프로필 접근을 한 번 허용하십시오.
settings-account-photo-allow = 허용
settings-account-photo-letter = 사진 대신 글자가 표시됩니까?
settings-account-photo-letter-detail = Google은 모든 앱에 이 사진을 제공합니다. 직접 설정한 사진을 표시하려면 Nimbra의 Google Cloud 프로젝트에서 People API가 켜져 있어야 합니다.
settings-account-photo-check-again = 다시 확인
settings-account-photo-none = Google에 이 계정의 사진이 없습니다
settings-account-photo-none-detail = 사진을 설정했다면 Workspace 관리자가 앱에 제공하지 않도록 막았을 수 있습니다.

# Settings › Appearance

settings-theme = 테마
settings-theme-system = 시스템
settings-theme-light = 라이트
settings-theme-dark = 다크
settings-colors = 색상
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = 사용자 지정
settings-custom-start = 시작 기준
settings-custom-start-detail = 세트의 라이트 및 다크 색상을 복사해 거기서부터 바꿉니다
settings-custom-start-pick = 선택…
settings-custom-editing = 편집 중
settings-custom-editing-detail = 라이트 테마와 다크 테마는 각각 고유한 색상을 가집니다
settings-custom-background = 배경
settings-custom-text = 텍스트
settings-custom-sidebar = 사이드바
settings-custom-sidebar-text = 사이드바 텍스트
settings-custom-icons = 사이드바 아이콘
settings-custom-icons-detail = 폴더와 라벨을 각자의 색상으로, 또는 모두 사이드바 텍스트 색상으로
settings-custom-icons-color = 멀티컬러
settings-custom-icons-plain = 단색
settings-custom-accent = 강조
settings-custom-gradient-end = 그라데이션 끝
settings-custom-alert = 삭제 및 알림
settings-custom-star = 별표 및 리마인더
settings-custom-done = 완료
settings-custom-hex-detail = 16진수 색상 또는 다음 중 하나
settings-custom-low-contrast = 일부 텍스트가 배경 위에서 읽기 어려울 수 있습니다
settings-custom-send = 보내기
settings-interface-size = 인터페이스 크기
settings-interface-size-detail = Nimbra 윈도우의 모든 요소({ -alt }{ -mod }+ 및 { -alt }{ -mod }−)
settings-follow-text-size = 시스템 텍스트 크기 따르기
settings-follow-text-size-detail = 시스템 손쉬운 사용 설정의 텍스트 크기에 맞춰 인터페이스 크기가 커집니다
settings-text-size = 메일 텍스트 크기
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = 이메일의 텍스트: { $size }({ -mod }+ 및 { -mod }−)
settings-contrast = 대비
settings-contrast-detail = 높게는 텍스트와 테두리를 더 진하게 그립니다. 시스템은 시스템의 손쉬운 사용 설정을 따릅니다.
settings-contrast-system = 시스템
settings-contrast-increased = 높게
settings-scrollbars = 스크롤 막대 표시
settings-scrollbars-detail = 스크롤되는 모든 목록과 이메일 옆에 막대가 표시되어 위치를 보고 드래그해 이동할 수 있습니다.
settings-app-icon = 앱 아이콘
settings-inbox-type = 받은 편지함 유형
settings-inbox-default = 기본
settings-inbox-starred-first = 별표 표시 우선
settings-reading-pane = 읽기 패널
settings-pane-right = 목록 오른쪽
settings-pane-no-split = 분할 안 함
settings-density = 밀도
settings-density-default = 기본
settings-density-comfortable = 여유 있게
settings-density-compact = 조밀하게
settings-separation = 메시지 구분
settings-separation-none = 없음
settings-separation-lines = 선
settings-separation-stripes = 줄무늬
settings-subject-own-line = 제목을 별도의 줄에 표시
settings-subject-own-line-detail = 메시지 목록에서 이메일의 앞부분이 제목 아래에 표시됩니다.
settings-two-line-preview = 미리보기를 두 줄로 표시
settings-two-line-preview-detail = 제목 아래에 이메일의 앞부분을 한 줄 높이에 두 줄로 표시합니다.
settings-unread-stand-out = 읽지 않은 메일 강조
settings-unread-stand-out-detail = 읽지 않은 메일은 굵게, 읽은 메일은 차분하게 표시합니다.
settings-account-colors = 계정 색상
settings-account-colors-detail = 모든 받은 편지함처럼 여러 계정의 목록에서 각 이메일 왼쪽에 가는 막대로 계정 색상을 표시합니다.
settings-inbox-zero = 받은 편지함 비움
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = 해와 달
settings-inbox-zero-classic = 클래식
settings-row-buttons = 대화의 버튼, 최대 4개
settings-row-button-done = 완료로 표시
settings-row-button-snooze = 다시 알림
settings-row-button-remind = 답장이 없으면 알림
settings-row-button-read = 읽음 또는 읽지 않음으로 표시
settings-row-button-star = 별표
settings-row-button-trash = 휴지통으로 이동
settings-row-button-spam = 스팸 신고
settings-newest-first = 최신 메시지 먼저
settings-newest-first-detail = 대화를 열면 최신 메시지가 맨 위에 표시됩니다.
settings-conversations = 메시지를 대화로 묶기
settings-conversations-detail = 답장이 한 줄에 함께 표시됩니다. 끄면 목록에 이메일이 하나씩 따로 표시됩니다.
settings-pictures = 프로필 사진

# The mail text size's names, in Settings and over each message.
settings-text-size-small = 작게
settings-text-size-default = 기본
settings-text-size-medium = 중간
settings-text-size-large = 크게
settings-text-size-extra-large = 아주 크게
settings-text-size-huge = 매우 크게
settings-text-size-largest = 가장 크게
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = 텍스트 크기: { $size }
settings-text-size-back-to-default = 기본으로 되돌리기

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = 자동
settings-app-icon-nimbra-light = Nimbra 라이트
settings-app-icon-nimbra-dark = Nimbra 다크
settings-app-icon-daybreak = 새벽
settings-app-icon-borealis = 오로라
settings-app-icon-ember = 잉걸불
settings-app-icon-tide = 물결
settings-app-icon-graphite = 그래파이트
settings-app-icon-paper = 종이
settings-app-icon-full-moon = 보름달
settings-app-icon-synthwave = 신스웨이브
settings-app-icon-sakura = 벚꽃
settings-app-icon-spectrum = 스펙트럼
settings-app-icon-luxe = 럭스
settings-app-icon-blue-moon = 블루문
settings-app-icon-lunar-tide = 달의 물결
settings-app-icon-starlight = 별빛
settings-app-icon-detail = Nimbra가 닫혀 있을 때도 { -dock }에 표시됩니다.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = 연락처
settings-apple-contacts = Apple 연락처
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = 다시 시도
settings-contacts-allow = 접근 허용
settings-contacts-open-settings = 시스템 설정 열기
settings-encrypted-dns = 암호화된 DNS
settings-encrypted-dns-detail = 사진 조회는 HTTPS를 통해 1.1.1.1로 전송됩니다.

# Settings › Reading

settings-mark-read = 읽음으로 표시
settings-mark-read-opened = 열었을 때
settings-mark-read-after =
    { $n ->
       *[other] { $n }초 후
    }
settings-mark-read-manually = 수동으로
settings-space-next-unread = 스페이스바로 다음 읽지 않은 항목 열기
settings-space-next-unread-detail = 메시지 끝에서 스페이스바를 누르면 다음 읽지 않은 대화로 이동합니다.
settings-original = 원본 서식 보기
settings-original-detail = 메시지 하나만 전환하려면 ⇧V를 누르십시오.
settings-images = 원격 이미지 불러오기
settings-images-detail = 이미지를 통해 발신자가 메일을 열었는지 알 수 있습니다.
settings-images-from = 이미지를 항상 불러올 발신자
settings-images-from-what = 이미지가 꺼져 있어도 메일이 본인에게서 온 것으로 확인되면 원격 이미지를 불러옵니다.
settings-images-from-how = 발신자나 도메인을 추가하려면 해당 메일의 '이미지 불러오기' 아래에서 '항상 허용'을 선택하세요.
settings-images-from-none = 아직 없음
settings-images-from-remove = 삭제
settings-reader-images = 읽기 도우미에서 이미지 보기
settings-reader-images-detail = 끄면 글에 집중해서 읽을 수 있습니다. 이미지는 메일별로 계속 표시할 수 있습니다.
settings-dark-emails = 다크 테마에서 이메일 어둡게 표시
settings-dark-emails-detail = 사진은 원래 색상을 유지합니다.

# Settings › Composing

settings-undo-send = 보내기 취소
settings-undo-send-off = 끔
settings-quote = 답장에 원본 포함
settings-done-after-answer = 답장 또는 전달 후 완료로 표시
settings-done-after-answer-detail = 메시지가 전송되면 완료와 마찬가지로 대화가 받은 편지함에서 사라집니다.
settings-send-from = 새로운 메시지 보내는 주소
settings-send-from-detail = 모든 받은 편지함과 다른 앱의 링크에서 사용됩니다. 단일 계정에서는 해당 계정의 주소가 사용됩니다.

# Settings › Composing › Addresses

settings-addresses = 주소
settings-addresses-no-account = 다른 주소로 보내려면 계정을 추가하십시오.
settings-addresses-account = 계정
settings-addresses-account-gmail = Gmail에 표시된, 이 계정에서 보낼 수 있는 주소입니다.
settings-addresses-account-jmap = 서버에 표시된, 이 계정에서 보낼 수 있는 주소와 직접 추가한 주소입니다.
settings-addresses-account-other = 이 계정에서 사용하는 다른 발신 주소입니다. 답장은 원래 메시지를 받은 주소에서 보내집니다.
settings-addresses-name = 이름
settings-addresses-name-detail = 이 주소에서 보내는 메일에 “홍길동 <gildong@example.com>”처럼 함께 표시됩니다. 주소만 보내려면 비워 두십시오.
settings-always-bcc = 항상 숨은 참조
settings-always-bcc-detail = 이 계정에서 보내는 모든 메시지(답장과 전달 포함)가 이 주소로 숨은 참조로 전송됩니다. 쉼표로 구분하세요. 메시지마다 숨은 참조에서 뺄 수 있습니다.
# { $address } is where replies go.
settings-addresses-reply-to = 답장 받을 주소: { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Gmail에서 가져옴
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = { $server } 경유
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = { $server }에서 가져옴
settings-addresses-gmail-default = Gmail과 마찬가지로 새로운 메시지는 이 주소에서 시작합니다.
settings-addresses-remove = 주소 제거
settings-addresses-unaligned = Gmail이 자체 서버에서 이 주소로 보내므로 일부 수신자가 스팸으로 처리할 수 있습니다. Gmail에서 해당 주소의 SMTP 서버를 통해 보내도록 설정하거나, 해당 도메인의 SPF 및 DKIM에 Gmail을 추가하십시오.
settings-addresses-add-gmail = 주소 추가
settings-addresses-add-gmail-detail = Gmail이 먼저 본인 주소인지 확인합니다. 준비되면 Nimbra가 가져옵니다.
settings-addresses-open-gmail = Gmail 설정 열기
settings-addresses-add = 추가
# Under the card of addresses.
settings-addresses-caption-gmail = Gmail의 ‘다른 주소에서 메일 보내기’에서 가져오며 항상 동기화됩니다. Gmail은 확인이 완료된 주소에서만 메일을 보냅니다.
settings-addresses-caption-jmap = 먼저 제공업체 설정에서 주소를 ID로 추가하십시오. 준비되면 Nimbra가 가져오며, 직접 입력한 주소는 해당하는 ID가 있을 때만 보낼 수 있습니다.
settings-addresses-caption-other = 먼저 메일 제공업체에서 주소를 설정하십시오. Nimbra는 이 계정의 서버를 통해 보내며, 서버가 이 주소를 모르면 메시지를 거부하거나 계정 주소로 보낼 수 있습니다.
# Why an address typed in could not be added.
settings-addresses-not-an-address = 이메일 주소가 아닙니다.
settings-addresses-own-address = 이 계정의 주소입니다.
settings-addresses-already-there = 이미 추가된 주소입니다.

# Settings › Composing › Signatures

settings-signatures = 서명
settings-signatures-by-address = 주소별 서명
settings-signature-gmail-own = Gmail에 이 주소의 서명이 있습니다. 계정의 기본 서명으로 사용하십시오.
settings-signature-use-gmail = Gmail 서명 사용
settings-signature-use-gmail-tip = Gmail에 있는 이 주소의 서명을 추가합니다
settings-signature-account-default = 계정 기본값
settings-signature-none = 서명 없음
settings-signatures-no-account = 서명을 추가하려면 계정을 추가하십시오.
settings-signatures-account = 계정마다 고유한 서명이 있으며, 모든 계정에서 공유하는 서명도 사용할 수 있습니다.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = 계정당 서명은 { $n }개까지 만들 수 있습니다.
settings-signature-new = 새로운 서명
settings-signature-sent-with = Nimbra에서 보냄
# Beside the default signature, and its badge.
settings-signature-default = 기본
settings-signature-make-default = 기본으로 설정
settings-signature-none-detail-empty = 이 계정의 메시지에는 서명이 없습니다. 새로운 서명으로 만드십시오.
settings-signature-none-detail = 이 계정의 메시지는 서명 없이 시작됩니다. 필요할 때 작성기에서 선택하십시오.
settings-signature-shared = 모든 계정에서 사용
settings-signature-shared-detail = 모든 계정에서 같은 서명을 사용합니다. 여기에서 변경하면 모든 계정에 반영됩니다.
# Over the signature's name field (shown in capitals).
settings-signature-name = 이름
settings-signature-delete = 서명 삭제
# The editor's three forms.
settings-signature-text = 텍스트
settings-signature-html = HTML
settings-signature-preview = 미리보기
settings-signature-mode-a11y = 서명 형식
settings-signature-text-hint = 메시지처럼 서식 지정: { -mod }B, { -mod }I, { -mod }U, 링크는 { -mod }K.
settings-signature-html-hint = 저장할 때 스크립트, 양식 및 안전하지 않은 링크는 제거됩니다.
settings-signature-preview-hint = 이미지는 이 { -device }에 보관됩니다.
settings-signature-refresh-images = 이미지 새로 고침
settings-signature-ai-tip = 글쓰기 도우미로 만들기
settings-signature-ai-placeholder = 서명을 설명하세요: 이름, 직함, 전화번호, 링크…
settings-signature-ai-change = 변경을 요청하세요: 더 작게, 링크 추가, 두 열로…
settings-signature-ai-hint = 들어갈 내용을 알려 주세요: 이름, 직함, 회사, 전화번호, 웹사이트, 색상. 로고는 https:// 주소를 알려 주세요. 답변마다 서명이 바뀌고, 실행 취소로 이전 서명을 되돌릴 수 있습니다.
settings-signature-ai-go = 만들기
settings-signature-ai-stop = 중지
settings-signature-ai-writing = 서명 작성 중…
settings-signature-ai-notice = 요청한 내용과 현재 서명이 { $provider }에 전송되며 해당 약관이 적용됩니다. 한 번만 묻습니다.
settings-signature-ai-undo = 실행 취소
settings-signature-ai-undo-tip = 글쓰기 도우미가 바꾸기 전의 서명으로 돌아가기
settings-signature-html-only = 이 서명에는 텍스트 편집기에서 유지할 수 없는 HTML이 있습니다. HTML에서 편집하십시오.
settings-signature-edit-html = HTML에서 편집
settings-signature-empty = 이 서명은 비어 있습니다.
settings-signature-placeholder = 서명 작성…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = 이미지
settings-signature-picture-detail = 로고나 사진: PNG, JPEG, GIF 또는 WebP. 첨부 파일이 아니라 각 메시지 안에 들어갑니다. 커서 위치에 들어갑니다. 끌어서 옮기고, 클릭해서 크기를 바꿀 수 있습니다.
settings-signature-picture-add = 이미지 추가…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = 추가 중…
# The Open dialog's button.
settings-signature-picture-prompt = 선택
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = 파일을 읽을 수 없습니다.
settings-signature-picture-too-large = 이 파일은 10MB를 넘습니다. 더 작은 파일을 선택하세요.
settings-signature-picture-not-picture = Nimbra에서 이 파일을 사용할 수 없습니다. PNG, JPEG, GIF 또는 WebP 이미지를 선택하세요.
settings-signature-picture-too-detailed = 이 이미지는 서명에 쓰기에 너무 세밀합니다. 더 단순한 로고가 가장 좋습니다.
settings-signature-picture-not-saved = 이미지를 이 { -device }에 저장할 수 없습니다.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = “{ $name }”을(를) 삭제하겠습니까?
settings-signature-delete-shared = 공유된 서명이므로 모든 계정에서 삭제됩니다. 이미 보낸 메시지와 임시 저장 메일에는 그대로 남습니다.
settings-signature-delete-detail = 새로운 메시지에서 더 이상 사용할 수 없습니다. 이미 보낸 메시지와 임시 저장 메일에는 그대로 남습니다.
settings-signature-delete-confirm = 삭제

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = 키 구성
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
       *[other] { $preset } 기준에서 { $n }개 변경됨
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = 모든 단축키를 재설정하겠습니까?
settings-shortcuts-reset-confirm = 재설정
settings-shortcuts-reset-own =
    { $n ->
       *[other] 변경한 단축키 { $n }개가 원래 키로 돌아갑니다.
    }
settings-shortcuts-reset-to =
    { $n ->
       *[other] 변경한 단축키 { $n }개가 { $preset } 키로 돌아갑니다.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = { $preset } 단축키를 사용하겠습니까?
settings-shortcuts-preset-confirm = { $preset } 키 사용
settings-shortcuts-preset-detail =
    { $n ->
       *[other] 변경한 단축키 { $n }개도 { $preset } 키로 바뀝니다.
    }

# Settings › Notifications

settings-notify = 새로운 메일 알림
settings-mute-new-mail = 새 메일 알림 끄기
settings-mute-spaces = 스페이스 알림 끄기
# Under a switch the system's settings keep from working.
settings-notifications-blocked = { -notification-settings }에서 Nimbra에 대해 꺼져 있습니다.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = 테스트 보내기
settings-notification-testing = 시스템을 기다리는 중…
settings-notification-failed = 알림을 보낼 수 없습니다. 시스템 설정을 확인하세요.
settings-guide-ask = 새로운 메일 알림 허용
settings-guide-ask-detail = { -device }에서 Nimbra가 알림을 보내도 되는지 묻습니다.
settings-guide-allow = 권한 요청
settings-guide-prompt = 권한을 기다리는 중
settings-guide-prompt-detail = { -os } 알림 요청에서 ‘허용’을 선택하세요.
settings-guide-checking = 알림 설정을 확인하는 중…
settings-guide-bundle = 알림을 설정하려면 Nimbra.app을 여세요.
settings-guide-unavailable = 알림 설정에 접근할 수 없습니다
settings-guide-manual = 시스템 설정 › 알림 › Nimbra를 연 다음 여기로 돌아오세요.
settings-guide-blocked = 이 { -device }에서 Nimbra 알림이 꺼져 있습니다
settings-guide-still-blocked = 시스템 설정에서 알림이 아직 꺼져 있습니다
settings-guide-still-quiet = 시스템 설정에서 배너가 아직 꺼져 있습니다
settings-guide-allow-detail = 시스템 설정 › 알림 › Nimbra에서 ‘알림 허용’을 켜세요. 테스트하려면 여기로 돌아오세요.
settings-guide-quiet = 배너가 꺼져 있습니다
settings-guide-banner-detail = 시스템 설정 › 알림 › Nimbra에서 ‘배너’ 또는 ‘알림’을 선택하세요. 테스트하려면 여기로 돌아오세요.
settings-guide-open = 시스템 설정 열기
settings-guide-check = 다시 확인
settings-guide-ready = 알림이 허용되었습니다
settings-guide-sample = Nimbra의 테스트 알림입니다.
settings-guide-test-detail = 메일을 사용하지 않고 테스트 배너를 보냅니다.
settings-guide-confirm = 테스트 배너가 보였나요?
settings-guide-seen = 네, 봤습니다
settings-guide-not-seen = 아니요
settings-guide-done = 알림이 작동합니다
settings-guide-missing = 집중 모드와 배너 설정 확인
settings-guide-focus = 제어 센터에서 집중 모드가 Nimbra를 무음으로 만들고 있는지 확인하세요. 시스템 설정 › 알림 › Nimbra에서 ‘배너’ 또는 ‘알림’을 선택한 다음 다시 시도하세요.
settings-notify-about = 알림 대상
settings-notify-inbox = 받은 편지함
settings-notify-all-folders = 모든 폴더
settings-notify-all-folders-detail = 직접 만든 폴더와 라벨도 포함합니다. 스팸, 휴지통, 보낸 편지함은 제외됩니다.
settings-sound = 사운드 재생
settings-sound-hear = 들어 보기
settings-notification-pictures = 발신자 사진 보기
settings-notification-buttons = 알림 버튼
settings-badge = 앱 아이콘에 배지 표시
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = 메뉴 막대에 읽지 않은 메일 수 표시
settings-menu-bar-count-off = 사용하려면 일반에서 메뉴 막대에 Nimbra 표시를 켜세요.
settings-badge-counts = 배지 개수
settings-badge-spaces = 배지에 포함할 스페이스

# Settings › Privacy & Security

settings-mail-here = 이 { -device }의 메일
settings-keep-mail = 이 { -device }에 메일 보관 기간
settings-keep-mail-every = 모든 계정에 적용됩니다. 계정마다 계정 탭의 해당 페이지에서 따로 정할 수 있습니다.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
       *[other] { $n }주
    }
settings-keep-months =
    { $n ->
       *[other] { $n }개월
    }
settings-keep-years =
    { $n ->
       *[other] { $n }년
    }
settings-keep-everything = 전체
settings-clear = 이 { -device }에 보관된 메일 지우기
settings-clear-detail = 메일은 서버에 남아 있으며 필요할 때 다시 다운로드됩니다.
settings-clear-detail-contacts = 메일은 서버에 남아 있으며 필요할 때 다시 다운로드됩니다. Nimbra가 Apple 연락처에서 보관한 정보도 삭제되며, Apple 연락처 사용이 꺼집니다.
settings-clear-button = 지우기
# Privacy's Clear: every account's mail.
settings-clear-all-button = 모두 지우기
# The Clear button once clicked, asking for a second click.
settings-clear-armed = 지우려면 다시 클릭
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = 이 { -device }에서 사용 중
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
       *[other] 계정 { $accounts }개에 { $messages }
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
       *[other] 메시지 { $count }개
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = 이 계정 · { $size }
settings-storage-other-accounts = 다른 계정 · { $size }
settings-storage-other-apps = 다른 앱 · { $size }
settings-storage-free = 여유 공간 · { $total } 중 { $free }
settings-usage-counts = 익명 사용 횟수
settings-usage-counts-detail = 실행할 때마다 앱 및 { -os } 버전과 함께 횟수 하나만 보냅니다. ID, 주소, 메일에 관한 정보는 보내지 않습니다. Nimbra 사용자 수를 파악하는 데 사용됩니다.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = 디스크에 암호화되어 저장
settings-fact-encrypted-detail =
    { $os ->
        [macos] 이 { -device }의 메일은 키체인에만 보관되는 키로 잠겨 있습니다.
        [windows] 이 { -device }의 메일은 Windows 자격 증명 관리자에만 보관되는 키로 잠겨 있습니다.
       *[linux] 이 { -device }의 메일은 로그인 키링에만 보관되는 키로 잠겨 있습니다.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] 로그인 정보는 키체인에
        [windows] 로그인 정보는 자격 증명 관리자에
       *[linux] 로그인 정보는 키링에
    }
settings-fact-sign-ins-detail = 암호와 로그인 정보는 파일에 기록되지 않습니다.
settings-fact-scopes = 필요한 권한만
settings-fact-scopes-detail = Nimbra는 읽기, 정리, 보내기 권한만 요청합니다. 영구 삭제 권한은 한 번 따로 요청합니다.
settings-fact-safe = 메일을 안전하게 표시
settings-fact-safe-detail = 스크립트는 실행되지 않으며 링크는 브라우저에서 열립니다. 발신자에게 메일 열람 여부를 알릴 수 있는 원격 이미지는 설정 › 읽기에서 선택할 수 있습니다.
settings-shortcuts-how = 변경하려면 단축키를 클릭하십시오. Esc를 누르면 취소됩니다.
settings-shortcuts-search-clear = 지우기
settings-shortcuts-no-match = 일치하는 단축키 없음
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = “{ $query }”(이)라는 항목이 없습니다. 다른 단어로 시도하십시오.
settings-shortcuts-reset-all = 모든 단축키 재설정
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = 단축키 입력
settings-shortcuts-no-key = 키 없음
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = 재설정
settings-shortcuts-replace = 대치
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } 및 { $two }
settings-shortcuts-more = { $one }, { $two } 외 { $n }개
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = 이 키({ $key })는 현재 { $names }에 사용되고 있습니다. 다시 가져오겠습니까?
settings-shortcuts-replace-question = { $key } 키는 { $names }에 사용되고 있습니다. 대치하겠습니까?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] 메시지에 입력되지 않도록 ⌘ 또는 ⌃와 함께 누르는 키를 사용하십시오.
       *[other] 메시지에 입력되지 않도록 Ctrl과 함께 누르는 키를 사용하십시오.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } 키는 ‘{ $name }’ 동작에 고정되어 있어 변경할 수 없습니다.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = 버전 { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = 버전 { $version } · { $status }
settings-about-restart = 업데이트하려면 재시작
settings-about-update-now = 지금 업데이트
settings-about-updating = 업데이트 중…
settings-about-check = 업데이트 확인
settings-about-checking = 확인 중…
settings-about-website = 웹 사이트 방문
# Opens the newsletter question again.
settings-about-news = Nimbra 소식 받기
settings-about-privacy = 개인정보 처리방침
settings-about-terms = 이용 약관

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = 연락처에 있는 사람 카드의 사진입니다. 이 { -device }에서 읽으며 어디에도 보내지 않습니다.
settings-source-business = 기업 로고
settings-source-business-detail = 해당 기업에서 보낸 것으로 확인된 메일에만 표시되는 기업 고유 로고입니다.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = 사람들이 Gravatar에 설정한 사진입니다. Gravatar는 주소로 대조할 수 있는 해시와 사용자의 IP 주소를 받습니다.
settings-source-website = 웹 사이트 아이콘
settings-source-website-detail = 발신자 회사 웹 사이트의 아이콘입니다. 해당 웹 사이트에 사용자의 IP 주소가 노출됩니다.
settings-source-google = Google 아이콘
settings-source-google-detail = 앱의 접근을 막는 웹 사이트를 위해 Google이 보관한 같은 아이콘을 사용합니다. Google에 발신자의 도메인과 사용자의 IP 주소가 노출됩니다.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = 이미지
settings-signature-image-alt = 이미지: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = 계정 편집
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = 이름
settings-account-nickname-detail = 사이드바에 주소 대신 표시됩니다. 보내지지 않습니다.
settings-account-color = 색상
settings-account-color-detail = 이 계정을 보는 동안 사이드바의 선택 항목을 이 색으로 표시합니다.
settings-account-avatar-color = 아바타 색상
settings-account-avatar-color-detail = 사진이 없는 곳에서 이니셜 뒤에 표시됩니다. 내 메일에도 적용됩니다.
settings-mailbox-behaviors = 메일함 동작
settings-mailbox-behavior = 메일함 동작
settings-mailbox-archive = 보관함
settings-mailbox-trash = 휴지통
settings-mailbox-spam = 스팸
settings-mailbox-sent = 보낸 편지함
settings-mailbox-drafts = 임시 보관함
settings-mailbox-server = 서버 기본값
settings-mailbox-default = { $name } (기본값)
settings-mailbox-all-mail = 전체 메일
settings-mailbox-gmail-detail = 보관할 때 라벨도 추가할 수 있습니다. 휴지통, 스팸, 보낸편지함, 임시보관함은 Gmail의 것을 사용합니다.
settings-mailbox-missing = 선택한 폴더가 서버에 없어 기본값을 사용합니다.
settings-mailbox-emptied = 비우면 이 폴더의 모든 메일이 영구 삭제됩니다.
settings-mailbox-trash-title = “{ $folder }”을(를) 휴지통으로 사용하겠습니까?
settings-mailbox-spam-title = “{ $folder }”을(를) 스팸으로 사용하겠습니까?
settings-mailbox-use-trash = 휴지통으로 사용
settings-mailbox-use-spam = 스팸으로 사용
# The group title above signing in again.
settings-account-sign-in = 로그인
settings-account-change-servers = 서버 변경
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = 수신 { $incoming }, 발신 { $outgoing }. 서버나 암호를 바꾸면 Nimbra가 확인한 뒤 저장합니다.
settings-account-token-detail = Fastmail API 토큰으로 로그인합니다. 기존 토큰이 작동하지 않으면 새로 만드세요.
settings-account-password-detail = 암호 또는 API 키로 로그인합니다.
settings-account-sign-in-microsoft = 브라우저에서 Microsoft로 로그인합니다.
settings-account-sign-in-google = 브라우저에서 Google로 로그인합니다.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = 공유 메일함
settings-account-shared-detail = Microsoft 365에서 모든 권한이 있는 메일함입니다(예: support@). 사이드바의 공유 아래에 표시됩니다.
settings-account-shared-add = 추가
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = 확인 중…
settings-account-shared-remove = 공유 메일함 제거
# The group title above the account's mail on this device.
settings-account-storage = 저장 공간
settings-account-storage-here = 이 { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, { $date }부터 보관
settings-account-storage-nothing = 아직 보관된 메일 없음
settings-account-clear = 이 계정의 메일 지우기
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = 약 { $size }의 공간이 확보됩니다. 메일은 서버에 남아 있으며 필요할 때 다시 다운로드됩니다. 계정은 로그인된 상태로 유지됩니다.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = 불러오는 중…
settings-assistants-on = 어시스턴트가 Nimbra를 사용하도록 허용
settings-assistants-on-detail = Claude, Cursor 등 MCP를 지원하는 앱은 아래에서 허용한 계정에 접근할 수 있습니다. 계정의 수준을 선택하기 전에는 아무것도 공유되지 않습니다.
settings-assistants-accounts = 계정
settings-assistants-live = 지금 Nimbra 사용 중
settings-assistants-off = 끔
settings-assistants-read = 읽기
settings-assistants-triage = 정리
settings-assistants-drafts = 임시 저장
settings-assistants-send = 보내기
settings-assistants-off-detail = 어시스턴트가 이 계정을 볼 수 없습니다.
settings-assistants-read-detail = 어시스턴트가 이 계정의 메일과 첨부 파일을 검색하고 읽을 수 있습니다.
settings-assistants-triage-detail = 메일을 보관하고, 휴지통으로 옮기고, 별표나 라벨을 붙이고, 읽음 또는 읽지 않음으로 표시할 수도 있습니다.
settings-assistants-drafts-detail = 임시 저장 메일도 작성할 수 있습니다. 임시 보관함에만 저장됩니다.
settings-assistants-send-detail = 임시 저장 메일을 보내도록 요청할 수도 있습니다. Nimbra가 각 메시지를 보여 주며, 사용자가 승인해야만 보내집니다.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = 이 { -device }의 파일
settings-assistants-files-label = 임시 저장 메일에 첨부
settings-assistants-files-none = 없음
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = 폴더 선택…
settings-assistants-files-any = 모든 파일
settings-assistants-files-none-detail = 어시스턴트는 메일에 있는 파일과 직접 작성한 텍스트 파일만 첨부할 수 있습니다.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = { $folder } 및 그 안의 폴더에 있는 파일.
settings-assistants-files-any-detail = 열 수 있는 모든 파일. 단, 숨김 파일과 시스템 및 앱이 자체적으로 보관하는 항목은 제외됩니다.
settings-assistants-files-any-warning = 어시스턴트는 이메일이 지시하는 경우에도 사용자의 어떤 파일이든 임시 저장 메일에 첨부할 수 있습니다. 보내기 전에 모든 파일을 확인하십시오.
# The button of the system's folder picker.
settings-assistants-files-choose = 허용
settings-assistants-connect-title = 어시스턴트 연결
settings-assistants-claude-code = 터미널에서 이 명령을 한 번 실행하면 Claude Code에 Nimbra가 추가됩니다.
settings-assistants-copy = 복사
settings-assistants-copied = 복사했습니다. 어시스턴트가 요청하는 곳에 붙여 넣으십시오.
settings-assistants-connect = 연결
settings-assistants-disconnect = 연결 해제
settings-assistants-connected = { $name }에 Nimbra가 연결되어 있습니다.
settings-assistants-not-connected = { $name } 설정에 Nimbra를 추가합니다.
settings-assistants-not-installed = 이 컴퓨터에는 아직 { $name } 설정이 없습니다.
settings-assistants-restart-app = 연결했습니다. 앱을 재시작하면 Nimbra가 표시됩니다.
settings-assistants-removed = 연결을 해제했습니다.
settings-assistants-status-connected = 연결됨
settings-assistants-status-ready = 연결 안 됨
settings-assistants-status-missing = 설치 안 됨
settings-assistants-other = 다른 앱
settings-assistants-other-detail = 로컬 MCP 서버를 실행하는 앱이라면 이 명령을 입력하십시오.
settings-assistants-clients = 응답한 어시스턴트
settings-assistants-allowed = 허용됨
settings-assistants-refused = 허용 안 함
settings-assistants-forget = 삭제
settings-assistants-activity = 최근 활동
settings-assistants-activity-all = 모든 활동
settings-assistants-clear = 활동 지우기
settings-assistants-clear-detail = 어시스턴트가 한 작업의 기록을 삭제합니다. 어시스턴트가 한 작업은 실행 취소되지 않습니다.
settings-assistants-clear-button = 지우기
settings-assistants-clear-armed = 지우려면 다시 클릭
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name }에서 계정을 확인했습니다
settings-assistants-did-mailboxes = { $name }에서 편지함 목록을 확인했습니다
settings-assistants-did-list = { $name }에서 대화 목록을 확인했습니다
settings-assistants-did-search = { $name }에서 메일을 검색했습니다
settings-assistants-did-read = { $name }에서 대화를 읽었습니다
settings-assistants-did-open = { $name }에서 열려 있는 메일을 확인했습니다
settings-assistants-did-attachments = { $name }에서 첨부 파일을 확인했습니다
settings-assistants-did-change = { $name }에서 대화를 정리했습니다
settings-assistants-did-draft = { $name }에서 임시 저장 메일을 작성했습니다
settings-assistants-did-edit-draft = { $name }에서 임시 저장 메일을 편집했습니다
settings-assistants-did-delete-draft = { $name }에서 임시 저장 메일을 삭제했습니다
settings-assistants-did-send = { $name }에서 임시 저장 메일 보내기를 요청했습니다
settings-assistants-no-activity = 아직 없습니다.
settings-assistants-was-refused = 거부됨
settings-assistants-failed = 실패
settings-assistants-facts = 개인정보 보호 및 안전
settings-assistants-fact-provider-title = 메일이 어시스턴트 제공업체로 전송됩니다
settings-assistants-fact-provider = 어시스턴트가 읽은 메일은 해당 제공업체의 약관에 따라 처리됩니다. Nimbra는 사용자의 메일로 학습하지 않습니다.
settings-assistants-fact-send-title = 모든 메시지를 직접 승인합니다
settings-assistants-fact-send = Nimbra에서 승인하지 않으면 아무것도 보내지지 않으며, 보낸 후에도 몇 초 동안은 실행 취소할 수 있습니다.
settings-assistants-fact-never-title = 일부 작업은 허용되지 않습니다
settings-assistants-fact-never = 어시스턴트는 메일을 영구적으로 삭제하거나, 필터나 설정을 변경하거나, 로그인 정보를 볼 수 없습니다.
settings-assistants-fact-injection-title = 메일에 지시가 담겨 있을 수 있습니다
settings-assistants-fact-injection = 이메일이 어시스턴트에게 지시를 내리려 할 수 있습니다. 각 계정에는 필요한 수준만 부여하십시오.
settings-sidebar = 사이드바
settings-sidebar-inbox-stays = 계정이 하나일 때는 받은 편지함으로 가는 길이라 그대로 남아 있습니다.
settings-sidebar-hidden-row = 숨긴 메일함 행 표시
settings-sidebar-hidden-row-detail = 섹션 끝에 “4개 숨겨짐”을 표시해 잠시 볼 수 있습니다. 끄면 여기에서 다시 켜세요.
settings-smime = S/MIME
settings-smime-certificate = 인증서
settings-smime-certificate-detail = 메일에 서명하고 사용자용으로 암호화된 메일을 읽습니다. 인증서를 .p12 또는 .pfx 파일로 가져오십시오.
settings-smime-import = 가져오기…
settings-smime-import-prompt = 가져오기
settings-smime-import-button = 가져오기
settings-smime-cancel = 취소
settings-smime-password = { $file }의 암호
settings-smime-password-detail = 파일을 내보낼 때 사용한 암호입니다. Nimbra는 인증서를 { -secrets }에 보관하며, 파일이나 그 암호는 보관하지 않습니다.
settings-smime-password-placeholder = 암호
settings-smime-issued = 발급자: { $issuer }, 유효 기간: { $date }까지
settings-smime-remove = 삭제
settings-smime-remove-ask = { $address }의 인증서를 삭제하시겠습니까?
settings-smime-remove-detail = 다시 가져올 때까지 이 인증서용으로 암호화된 메일은 이 { -device }에서 열리지 않습니다.
settings-smime-sign = 새 메시지 서명
settings-smime-sign-detail = 수신자가 메시지를 보낸 사람이 사용자이며 메시지가 변경되지 않았음을 확인할 수 있습니다.
settings-smime-encrypt = 새 메시지 암호화
settings-smime-encrypt-detail = 인증서가 있는 수신자만 읽을 수 있습니다. 수신자가 서명된 메일을 보내면 Nimbra가 그 수신자의 인증서를 갖게 됩니다.
settings-smime-unreadable = 파일을 읽을 수 없습니다.
settings-smime-wrong-password = 이 암호로는 파일을 열 수 없습니다.
settings-smime-no-key = 파일에 인증서는 있지만 개인 키가 없습니다. 키와 함께 다시 내보내십시오.
settings-smime-not-for-mail = 이 인증서는 메일 서명이나 암호화용이 아닙니다.
settings-smime-not-for-address = 이 인증서는 이 계정과 다른 주소용입니다.
settings-smime-expired = 이 인증서는 만료되었습니다.
settings-smime-keychain = 인증서를 { -secrets }에 저장할 수 없습니다.
settings-openpgp = OpenPGP
settings-openpgp-key = 키
settings-openpgp-key-detail = 메일에 서명하고 사용자용으로 암호화된 메일을 읽습니다. 키를 만들거나 기존 키를 .asc, .gpg 또는 .key 파일로 가져오십시오.
settings-openpgp-create = 키 만들기
settings-openpgp-creating = 만드는 중…
settings-openpgp-import = 가져오기…
settings-openpgp-import-prompt = 가져오기
settings-openpgp-import-button = 가져오기
settings-openpgp-cancel = 취소
settings-openpgp-passphrase = { $file }의 암호 문구
settings-openpgp-passphrase-detail = 이 키는 암호 문구로 보호되어 있습니다. Nimbra는 암호 문구를 한 번만 묻고 키를 { -secrets }에 보관하며, 파일이나 그 암호 문구는 보관하지 않습니다.
settings-openpgp-passphrase-placeholder = 암호 문구
settings-openpgp-fingerprint = 지문 { $fingerprint }
settings-openpgp-details = { $algorithm }, 생성일: { $created }
settings-openpgp-details-expires = { $algorithm }, 생성일: { $created }, 만료일: { $expires }
settings-openpgp-public = 공개 키
settings-openpgp-public-detail = 공유하면 다른 사람이 사용자에게 보내는 메일을 암호화하고 사용자의 서명을 확인할 수 있습니다.
settings-openpgp-export = 내보내기…
settings-openpgp-backup = 비밀 키 백업
settings-openpgp-backup-detail = 이 파일이 있으면 누구나 사용자용으로 암호화된 메일을 읽고 사용자로서 서명할 수 있습니다. 안전한 곳에 보관하십시오.
settings-openpgp-backup-button = 백업…
settings-openpgp-backup-passphrase = 백업용 암호 문구
settings-openpgp-backup-passphrase-detail = 파일을 보호합니다. 키를 다시 가져올 때 필요합니다. 비워 두면 암호 문구 없이 키를 저장합니다.
settings-openpgp-backup-file = secret
settings-openpgp-save = 저장…
settings-openpgp-saved = “{ $name }”을(를) 저장했습니다.
settings-openpgp-not-saved = 파일을 저장할 수 없습니다: { $error }
settings-openpgp-remove = 삭제
settings-openpgp-remove-ask = { $address }의 OpenPGP 키를 삭제하시겠습니까?
settings-openpgp-remove-detail = 다시 가져올 때까지 이 키용으로 암호화된 메일은 이 { -device }에서 열리지 않습니다. 이것이 유일한 사본이라면 먼저 백업하십시오.
settings-openpgp-scheme = 새 메일에 사용
settings-openpgp-scheme-detail = 이 계정에는 S/MIME 인증서와 OpenPGP 키가 있습니다. 새 메시지의 서명과 암호화에 사용할 것을 선택하십시오.
settings-openpgp-sign = OpenPGP로 새 메시지 서명
settings-openpgp-sign-detail = 수신자가 메시지를 보낸 사람이 사용자이며 메시지가 변경되지 않았음을 확인할 수 있습니다.
settings-openpgp-encrypt = OpenPGP로 새 메시지 암호화
settings-openpgp-encrypt-detail = Nimbra에 OpenPGP 키가 있는 수신자만 읽을 수 있습니다.
settings-openpgp-unreadable = 그 파일은 OpenPGP 키가 아닙니다.
settings-openpgp-wrong-passphrase = 그 암호 문구로는 키의 잠금을 해제할 수 없습니다.
settings-openpgp-no-secret = 공개 키입니다. 서명하고 암호화된 메일을 읽으려면 비밀 키를 가져오십시오.
settings-openpgp-not-for-address = 이 키는 이 계정과 다른 주소용입니다.
settings-openpgp-unusable = 이 키는 만료되었거나 폐기되었거나 사용할 수 없습니다.
settings-openpgp-keychain = 키를 { -secrets }에 저장할 수 없습니다.
settings-openpgp-not-created = 키를 만들 수 없습니다: { $error }
settings-openpgp-people = 다른 사람의 OpenPGP 키
settings-openpgp-people-detail = Nimbra가 다른 사람에게 보내는 메일을 암호화하고 그 사람의 서명을 확인하는 데 사용하는 키입니다.
settings-openpgp-people-import-title = 공개 키 가져오기
settings-openpgp-people-empty = 아직 키가 없음
settings-openpgp-people-empty-detail = 키를 가져오거나, 메일을 쓰는 중에 찾거나, 메시지에서 추가하면 Nimbra가 키를 추가합니다.
settings-openpgp-people-added =
    { $count ->
       *[other] 키 { $count }개를 추가했습니다.
    }
settings-openpgp-origin-imported = 가져옴
settings-openpgp-origin-autocrypt = 상대방의 메일에서
settings-openpgp-origin-wkd = 상대방의 도메인에서
settings-openpgp-origin-keyserver = keys.openpgp.org에서
settings-openpgp-origin-attached = 메시지에 첨부됨
settings-openpgp-origin-manual = 직접 추가함
settings-openpgp-trust-unverified = 확인 안 됨
settings-openpgp-trust-verified = 확인됨
settings-openpgp-trust-changed = 변경됨
settings-openpgp-verify = 확인…
settings-openpgp-verify-ask = 이 지문을 { $address }와(과) 비교
settings-openpgp-verify-detail = 직접 만나거나 통화하면서 상대방에게 자신의 지문을 읽어 달라고 하십시오. 모든 그룹이 일치할 때만 확인됨으로 표시하십시오.
settings-openpgp-mark-verified = 확인됨으로 표시
settings-openpgp-remove-key-ask = { $address }의 키를 삭제하시겠습니까?
settings-openpgp-remove-key-detail = Nimbra에 그 사람의 키가 다시 생길 때까지 { $address }에 보내는 메일을 암호화할 수 없습니다.
settings-attachment-reminder = 첨부 파일 알림
settings-attachment-reminder-detail = 보내기 전에 메시지에서 첨부를 언급했는데 첨부 파일이 없으면 확인합니다.
settings-compose-in-window = 새 메시지와 답장을 새 창에서 열기
