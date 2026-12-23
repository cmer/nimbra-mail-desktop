# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = JMAP으로 전환
accounts-convert-wait = 먼저 임시 보관 메일과 대기 중인 변경 사항을 마무리하세요.
accounts-convert-later = 먼저 예약된 메일과 다시 알림을 해제하세요.
accounts-convert-failed = 전환하지 못했습니다. IMAP은 그대로입니다.
accounts-convert-busy = 이전 전환이 아직 마무리되는 중입니다. 잠시 후 다시 시도하세요.
accounts-convert-restart = Nimbra를 재시작해 이전 전환을 마친 다음 다시 시도하세요.
accounts-convert-save = 전환이 중단되었습니다. IMAP 데이터는 유지됩니다.
accounts-check-jmap = JMAP 확인
accounts-checking-jmap = JMAP 확인 중…
accounts-jmap-missing = 이 서버는 JMAP을 제공하지 않습니다.
accounts-jmap-unreachable = JMAP을 확인하기 위해 서버에 연결할 수 없었습니다.
accounts-jmap-found = 이 서버는 JMAP도 제공합니다.
accounts-protocol = 프로토콜

accounts-no-microsoft = 이 계정은 Microsoft로 로그인하지만, 이 { -device }에는 Microsoft 로그인이 설정되어 있지 않습니다(NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Gmail 계정을 추가하려면 먼저 Google 로그인을 설정해야 합니다.
accounts-sign-in-other = 브라우저에서 다른 계정에 로그인하십시오.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = 계정을 추가하지 못했습니다: { $error }
accounts-already-there = 이미 Nimbra에 있는 계정입니다.
accounts-picture-not-yet = 아직 이 계정의 사진을 저장할 수 없습니다. 잠시 후 다시 시도하십시오.
# The button of the file picker for an account’s picture.
accounts-choose = 선택
accounts-continues-in-browser = Nimbra 기본 윈도우와 브라우저에서 계속 진행됩니다.
accounts-allow-profile = 브라우저에서 프로필 접근을 허용한 다음 돌아오십시오.
accounts-photo-not-added = 사진을 추가하지 못했습니다: { $error }
accounts-allow-deletion = 브라우저에서 영구 삭제를 허용한 다음 돌아오십시오.
accounts-nothing-deleted = 아무것도 삭제되지 않았습니다: { $error }
accounts-cleared = 이 { -device }에 보관된 메일을 지웠습니다. 필요할 때 다시 다운로드됩니다.
accounts-still-sending = 이 계정의 메시지를 아직 보내는 중입니다. 잠시 후 다시 로그아웃하십시오.
# { $email } is the account’s address.
accounts-removed = { $email } 계정을 제거했습니다. 해당 메일도 이 { -device }에서 제거되었습니다.
# { $email } is the account’s address.
accounts-turned-off = { $email } 계정을 껐습니다. 설정 › 계정에서 다시 켤 수 있습니다.
accounts-still-sending-off = 이 계정의 메시지를 아직 보내는 중입니다. 잠시 후 다시 끄십시오.
accounts-signed-out-other = 해당 계정에서 로그아웃했습니다. 해당 메일도 이 { -device }에서 제거되었습니다.
accounts-signed-out = 로그아웃했습니다. 이 { -device }에 보관된 메일이 제거되었습니다.
accounts-picture-not-opened = 파일을 열 수 없습니다. 다른 사진을 선택하십시오.
accounts-picture-not-read = 파일을 읽을 수 없습니다. 다른 사진을 선택하십시오.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = 기본적으로 비공개입니다.
accounts-add-inbox = 받은 편지함 추가
accounts-add-another-inbox = 다른 받은 편지함 추가
accounts-another-address = 다른 주소
accounts-close = 닫기
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = 계정
accounts-add-account = 계정 추가
accounts-card-google = Gmail 및 Google Workspace. Google 페이지에서 로그인합니다.
accounts-card-google-app-password = Gmail, Google 계정의 앱 암호 사용.
accounts-card-microsoft = Outlook.com, Hotmail 및 Microsoft 365. Microsoft 페이지에서 로그인합니다.
accounts-card-other = Fastmail, iCloud, Zoho 또는 자체 도메인. Nimbra가 서버를 찾습니다.
accounts-fastmail-title = Fastmail은 API 토큰으로 로그인합니다
accounts-fastmail-body = Fastmail 설정에서 메일 접근 권한과, Nimbra가 보낼 수 있도록 이메일 제출 권한이 있는 토큰을 만드십시오. 암호는 Fastmail에만 남습니다.
accounts-jmap-title = 이 서버는 JMAP을 지원합니다
accounts-jmap-body = 암호로 로그인하십시오. 제공업체에서 앱 암호나 API 키를 만들 수 있다면 그것도 사용할 수 있습니다.
accounts-jmap-foreign = { $asked }의 JMAP 서버로 안내된 { $name }은(는) 다른 조직의 서버입니다. 누군가 비밀번호를 얻으려고 제공업체를 사칭하고 있을 수 있습니다. 제공업체가 알려 준 서버일 때만 그 서버로 계속하세요.
accounts-make-api-token = API 토큰 만들기
accounts-google-review-title = Google에서 아직 Nimbra를 검토 중입니다
accounts-google-review-body = 그동안에는 앱 암호로 Gmail을 추가하십시오. 1분 정도 걸리며 2단계 인증이 켜져 있어야 합니다.
accounts-make-app-password = 앱 암호 만들기
accounts-make-app-specific-password = 앱 전용 암호 만들기
accounts-step-by-step = 단계별 안내
# Under the form: another way to sign in to the same address.
accounts-rather-imap = IMAP을 사용하시겠습니까?
accounts-use-password-instead = 대신 암호 사용
accounts-use-imap-instead = 대신 IMAP 사용
accounts-takes-tokens = 이 서버는 API 토큰도 지원합니다.
accounts-use-token-instead = 대신 API 토큰 사용
accounts-has-jmap = 이 서버는 JMAP도 지원합니다.
accounts-use-jmap-instead = 대신 JMAP 사용
accounts-manual-prompt = 서버 설정을 알고 계십니까?
accounts-manual-setup = 수동으로 설정

## The form’s fields and buttons.

accounts-email = 이메일
accounts-password = 암호
accounts-app-password = 앱 암호
accounts-api-token = API 토큰
accounts-user-name = 사용자 이름
accounts-jmap-server = JMAP 서버
accounts-incoming = 수신(IMAP)
accounts-outgoing = 발신(SMTP)
accounts-port = 포트
accounts-security = 보안
accounts-smtp-own-login = 발신 서버(SMTP)에 다른 로그인 정보 사용
accounts-password-hint = 암호 또는 앱 암호
accounts-username-hint = 보통 이메일 주소
# The Gmail form’s app password field.
accounts-app-password-hint = Google에서 받은 16자
accounts-token-hint = 여기에 토큰 붙여넣기
accounts-secret-hint = 암호, 앱 암호 또는 API 키
accounts-back = 뒤로
accounts-help = 도움말
accounts-checking = 확인 중…
accounts-add = 추가

## What the form says under its fields.

accounts-finish-microsoft = 브라우저에서 Microsoft 로그인을 완료하십시오…
accounts-checking-token = 서버를 찾고 토큰을 확인하는 중…
accounts-checking-jmap-password = 서버를 찾고 암호를 확인하는 중…
accounts-checking-password = 서버를 찾고 암호를 확인하는 중…
accounts-kept-token = { $os ->
        [macos] Mac의 키체인
        [windows] Windows 자격 증명 관리자
       *[linux] 로그인 키링
    }에 보관됩니다. 언제든지 Fastmail에서 취소할 수 있습니다.
accounts-kept-jmap = { $os ->
        [macos] 키체인
        [windows] Windows 자격 증명 관리자
       *[linux] 로그인 키링
    }에 보관됩니다. 2단계 로그인을 사용하는 경우 앱 암호나 API 키가 필요합니다.
accounts-kept-password = { $os ->
        [macos] Mac의 키체인
        [windows] Windows 자격 증명 관리자
       *[linux] 로그인 키링
    }에 보관됩니다. 2단계 로그인을 사용하는 경우 앱 암호가 필요합니다.

## What went wrong while adding an account.

accounts-servers-not-found = 이 계정의 서버를 찾을 수 없습니다. 위의 서버 정보를 확인하십시오.
accounts-whole-address = 이메일 주소 전체를 입력하십시오.
accounts-paste-token = API 토큰을 붙여넣으십시오.
accounts-type-password = 계정 암호를 입력하십시오.
accounts-smtp-login-missing = 발신 서버의 사용자 이름과 암호를 입력하십시오.
accounts-smtp-login-refused = 발신(SMTP) 서버가 해당 사용자 이름과 암호를 받아들이지 않았습니다.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider } 계정에는 { $provider } 자체 로그인이 필요하지만, Nimbra는 아직 지원하지 않습니다.
accounts-microsoft-off = 이 미리보기 버전에서는 Microsoft 로그인이 꺼져 있습니다.
accounts-microsoft-unreachable = Microsoft 메일 서버에 연결할 수 없습니다. 연결 상태를 확인하고 다시 시도하십시오.
accounts-no-jmap = 이 주소의 JMAP 서버를 찾을 수 없습니다. 주소를 확인하거나, 다른 주소에서 암호로 추가하십시오.
accounts-jmap-not-found = 이 주소의 JMAP 서버를 찾을 수 없습니다. 위에 서버 주소를 입력하거나 IMAP으로 전환하십시오.
accounts-jmap-server-missing = JMAP 서버 주소를 입력하십시오.
accounts-jmap-server-https = JMAP 서버는 HTTPS를 사용해야 합니다.
accounts-jmap-server-invalid = 올바른 JMAP 서버 주소가 아닙니다.
accounts-google-app-password-only = Google 계정의 앱 암호를 입력하십시오. Nimbra는 아직 새 계정에 Google 로그인을 사용할 수 없습니다.
accounts-server-unreachable = 서버에 연결할 수 없습니다. 연결 상태를 확인하고 다시 시도하십시오.
accounts-icloud-custom-domain = iCloud에서는 자체 도메인 주소로 로그인할 때 이 주소가 아니라 iCloud 주소를 사용합니다. 아래 사용자 이름에 iCloud 주소(@icloud.com, @me.com 또는 @mac.com으로 끝남)를 입력하고, account.apple.com에서 만든 앱 전용 암호를 사용하십시오.
accounts-use-app-password-google = Google 암호가 아니라 Google 계정의 앱 암호를 사용하십시오.
accounts-use-app-password-yahoo = Yahoo에서는 여기에 Yahoo 암호가 아니라 앱 암호만 사용할 수 있습니다. Yahoo의 계정 보안 설정에서 앱 암호를 만들어 붙여넣으십시오.
accounts-use-app-password-aol = AOL에서는 여기에 AOL 암호가 아니라 앱 암호만 사용할 수 있습니다. AOL의 계정 보안 설정에서 앱 암호를 만들어 붙여넣으십시오.
accounts-use-app-password-apple = iCloud에서는 여기에 Apple 계정 암호가 아니라 앱 전용 암호만 사용할 수 있습니다. account.apple.com의 로그인 및 보안에서 앱 전용 암호를 만들어 붙여넣으십시오.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}서버 응답: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] 수신(IMAP) 서버가 해당 암호를 받아들이지 않았습니다.{ $reason } 계정에서 IMAP이 켜져 있는지 확인하고, 2단계 로그인을 사용하는 경우 앱 암호를 사용하십시오.
       *[outgoing] 발신(SMTP) 서버가 해당 암호를 받아들이지 않았습니다.{ $reason } 계정에서 IMAP이 켜져 있는지 확인하고, 2단계 로그인을 사용하는 경우 앱 암호를 사용하십시오.
    }
accounts-server-not-reached = { $which ->
        [incoming] 수신(IMAP) 서버에 연결할 수 없습니다. 서버 이름과 포트를 확인하십시오.
       *[outgoing] 발신(SMTP) 서버에 연결할 수 없습니다. 서버 이름과 포트를 확인하십시오.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] 수신(IMAP) 서버: { $error }
       *[outgoing] 발신(SMTP) 서버: { $error }
    }
accounts-port-number = { $which ->
        [incoming] 수신 포트는 993 또는 465와 같은 숫자입니다.
       *[outgoing] 발신 포트는 993 또는 465와 같은 숫자입니다.
    }
accounts-already-with-google = 이 주소는 이미 Google 계정으로 Nimbra에 있습니다.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] 수신(IMAP) 서버의 인증서는 다른 이름 { $name }용입니다. Nimbra는 그 이름을 사용하고 인증서를 평소처럼 확인합니다.
       *[outgoing] 발신(SMTP) 서버의 인증서는 다른 이름 { $name }용입니다. Nimbra는 그 이름을 사용하고 인증서를 평소처럼 확인합니다.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] { $asked }의 수신(IMAP) 서버가 다른 조직의 이름인 { $name }의 인증서를 보여 주었습니다. 누군가 비밀번호를 얻으려고 제공업체를 사칭하고 있을 수 있습니다. 제공업체가 알려 준 이름일 때만 그 이름으로 계속하세요.
       *[outgoing] { $asked }의 발신(SMTP) 서버가 다른 조직의 이름인 { $name }의 인증서를 보여 주었습니다. 누군가 비밀번호를 얻으려고 제공업체를 사칭하고 있을 수 있습니다. 제공업체가 알려 준 이름일 때만 그 이름으로 계속하세요.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] 이 컴퓨터의 수신(IMAP) 서버({ $host })는 Proton Mail Bridge처럼 자체 인증서를 사용합니다. 그런 프로그램을 설정한 경우에만 신뢰하십시오. SHA-256: { $fingerprint }
       *[outgoing] 이 컴퓨터의 발신(SMTP) 서버({ $host })는 Proton Mail Bridge처럼 자체 인증서를 사용합니다. 그런 프로그램을 설정한 경우에만 신뢰하십시오. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = { $name } 사용
# The button under accounts-certificate-local.
accounts-certificate-trust = 이 인증서 신뢰
accounts-incoming-port-a11y = 포트, 수신(IMAP)
accounts-outgoing-port-a11y = 포트, 발신(SMTP)
accounts-incoming-security-a11y = 보안, 수신(IMAP)
accounts-outgoing-security-a11y = 보안, 발신(SMTP)
accounts-outgoing-user-name-a11y = 사용자 이름, 발신(SMTP)
accounts-outgoing-password-a11y = 암호, 발신(SMTP)
