# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = JMAP’e geç
accounts-convert-wait = Önce taslakları ve bekleyen değişiklikleri tamamlayın.
accounts-convert-later = Önce planlanan ve ertelenen iletileri kaldırın.
accounts-convert-failed = Geçiş yapılamadı. IMAP değişmedi.
accounts-convert-busy = Önceki geçiş hâlâ tamamlanıyor. Biraz sonra yeniden deneyin.
accounts-convert-restart = Önceki geçişi tamamlamak için Nimbra’yı yeniden başlatın, ardından yeniden deneyin.
accounts-convert-save = Geçiş yarıda kaldı. IMAP verileri korundu.
accounts-check-jmap = JMAP’i denetle
accounts-checking-jmap = JMAP denetleniyor…
accounts-jmap-missing = Bu sunucu JMAP sunmuyor.
accounts-jmap-unreachable = JMAP’i denetlemek için sunucuya ulaşılamadı.
accounts-jmap-found = Bu sunucu JMAP de sunuyor.
accounts-protocol = Protokol

accounts-no-microsoft = Bu hesap Microsoft ile oturum açıyor, ancak bu { -device } üzerinde Microsoft ayarlı değil (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Gmail hesabı eklemek için önce Google ile oturum açmanın ayarlanması gerekiyor.
accounts-sign-in-other = Tarayıcınızda diğer hesapta oturum açın.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Hesap eklenmedi: { $error }
accounts-already-there = Bu hesap zaten Nimbra’da.
accounts-picture-not-yet = Nimbra bu hesap için henüz resim saklayamıyor. Birazdan yeniden deneyin.
# The button of the file picker for an account’s picture.
accounts-choose = Seç
accounts-continues-in-browser = Nimbra ana penceresinde ve tarayıcınızda devam ediyor.
accounts-allow-profile = Tarayıcınızda profilinize izin verin, sonra geri dönün.
accounts-photo-not-added = Fotoğraf eklenmedi: { $error }
accounts-allow-deletion = Tarayıcınızda kalıcı silmeye izin verin, sonra geri dönün.
accounts-nothing-deleted = Hiçbir şey silinmedi: { $error }
accounts-cleared = Bu { -device } üzerinde tutulan e-postalar temizlendi. Gerektikçe yeniden indirilir.
accounts-still-sending = Bu hesaptan bir ileti hâlâ gönderiliyor. Birazdan yeniden oturumu kapatın.
# { $email } is the account’s address.
accounts-removed = Kaldırıldı: { $email }. E-postaları bu { -device } üzerinden silindi.
# { $email } is the account’s address.
accounts-turned-off = Devre dışı bırakıldı: { $email }. Ayarlar › Hesaplar bölümünden yeniden etkinleştirin.
accounts-still-sending-off = Bu hesaptan bir ileti hâlâ gönderiliyor. Birazdan yeniden devre dışı bırakın.
accounts-signed-out-other = O hesabın oturumu kapatıldı. E-postaları bu { -device } üzerinden silindi.
accounts-signed-out = Oturum kapatıldı. Bu { -device } üzerinde tutulan e-postalar silindi.
accounts-picture-not-opened = Nimbra bu dosyayı açamadı. Başka bir resim seçin.
accounts-picture-not-read = Nimbra bu dosyayı okuyamadı. Başka bir resim seçin.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Varsayılan olarak gizli.
accounts-add-inbox = Gelen kutusu ekle
accounts-add-another-inbox = Başka bir gelen kutusu ekle
accounts-another-address = Başka bir adres
accounts-close = Kapat
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Hesaplar
accounts-add-account = Hesap ekle
accounts-card-google = Gmail ve Google Workspace. Google’ın sayfasında oturum açın.
accounts-card-google-app-password = Gmail, Google Hesabınızdan alınan bir uygulama parolasıyla.
accounts-card-microsoft = Outlook.com, Hotmail ve Microsoft 365. Microsoft’un sayfasında oturum açın.
accounts-card-other = Fastmail, iCloud, Zoho veya kendi alan adınız. Nimbra sunucuları bulur.
accounts-fastmail-title = Fastmail, API belirteciyle oturum açar
accounts-fastmail-body = Fastmail ayarlarında, Posta erişimi ve Nimbra’nın gönderebilmesi için E-posta gönderimi erişimi olan bir belirteç oluşturun. Parolanız Fastmail’de kalır.
accounts-jmap-title = Bu sunucuda JMAP var
accounts-jmap-body = Parolanızla oturum açın. Sağlayıcınız uygulama parolası veya API anahtarı sunuyorsa bunlar da olur.
accounts-jmap-foreign = { $asked } için belirtilen JMAP sunucusu, başka bir kuruluşa ait olan { $name }. Birisi parolanızı almak için sağlayıcınız gibi davranıyor olabilir. Bu sunucuyla yalnızca sağlayıcınız size verdiyse devam edin.
accounts-make-api-token = API belirteci oluştur
accounts-google-review-title = Google, Nimbra’yı hâlâ inceliyor
accounts-google-review-body = O zamana kadar Gmail’i bir uygulama parolasıyla ekleyin. Bir dakika sürer ve 2 Adımlı Doğrulama’nın açık olması gerekir.
accounts-make-app-password = Uygulama parolası oluştur
accounts-make-app-specific-password = Uygulamaya özel parola oluştur
accounts-step-by-step = Adım adım
# Under the form: another way to sign in to the same address.
accounts-rather-imap = IMAP mı tercih edersiniz?
accounts-use-password-instead = Bunun yerine parola kullan
accounts-use-imap-instead = Bunun yerine IMAP kullan
accounts-takes-tokens = Bu sunucu API belirteçlerini de kabul ediyor.
accounts-use-token-instead = Bunun yerine API belirteci kullan
accounts-has-jmap = Bu sunucuda JMAP de var.
accounts-use-jmap-instead = Bunun yerine JMAP kullan
accounts-manual-prompt = Sunucu ayarlarını biliyor musunuz?
accounts-manual-setup = Elle ayarla

## The form’s fields and buttons.

accounts-email = E-posta
accounts-password = Parola
accounts-app-password = Uygulama parolası
accounts-api-token = API belirteci
accounts-user-name = Kullanıcı adı
accounts-jmap-server = JMAP sunucusu
accounts-incoming = Gelen (IMAP)
accounts-outgoing = Giden (SMTP)
accounts-port = Bağlantı noktası
accounts-security = Güvenlik
accounts-smtp-own-login = Giden sunucu (SMTP) için farklı bir oturum açma bilgisi kullan
accounts-password-hint = Parola veya uygulama parolası
accounts-username-hint = Genellikle adresiniz
# The Gmail form’s app password field.
accounts-app-password-hint = Google’dan 16 harf
accounts-token-hint = Belirteci buraya yapıştırın
accounts-secret-hint = Parola, uygulama parolası veya API anahtarı
accounts-back = Geri
accounts-help = Yardım
accounts-checking = Kontrol ediliyor…
accounts-add = Ekle

## What the form says under its fields.

accounts-finish-microsoft = Microsoft ile oturum açmayı tarayıcınızda tamamlayın…
accounts-checking-token = Sunucu bulunuyor ve belirteç kontrol ediliyor…
accounts-checking-jmap-password = Sunucu bulunuyor ve parola kontrol ediliyor…
accounts-checking-password = Sunucular bulunuyor ve parola kontrol ediliyor…
accounts-kept-token = { $os ->
        [macos] Mac’inizin anahtar zincirinde
        [windows] Windows Kimlik Bilgileri Yöneticisi’nde
       *[linux] Oturum açma anahtarlığınızda
    } tutulur. Fastmail’de istediğiniz zaman iptal edebilirsiniz.
accounts-kept-jmap = { $os ->
        [macos] Anahtar zincirinizde
        [windows] Windows Kimlik Bilgileri Yöneticisi’nde
       *[linux] Oturum açma anahtarlığınızda
    } tutulur. İki adımlı oturum açma için uygulama parolası veya API anahtarı gerekir.
accounts-kept-password = { $os ->
        [macos] Mac’inizin anahtar zincirinde
        [windows] Windows Kimlik Bilgileri Yöneticisi’nde
       *[linux] Oturum açma anahtarlığınızda
    } tutulur. İki adımlı oturum açma için uygulama parolası gerekir.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra bu hesabın sunucularını bulamadı. Yukarıdan kontrol edin.
accounts-whole-address = E-posta adresinizin tamamını yazın.
accounts-paste-token = API belirtecini yapıştırın.
accounts-type-password = Hesabın parolasını yazın.
accounts-smtp-login-missing = Giden sunucunun kullanıcı adını ve parolasını yazın.
accounts-smtp-login-refused = Giden (SMTP) sunucusu kendi kullanıcı adını ve parolasını kabul etmedi.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = { $provider } hesapları sağlayıcının kendi oturum açma yöntemini gerektirir ve Nimbra’da bu henüz yok.
accounts-microsoft-off = Bu önizleme kopyasında Microsoft ile oturum açma kapalı.
accounts-microsoft-unreachable = Microsoft’un posta sunucusuna ulaşılamadı. Bağlantıyı kontrol edip yeniden deneyin.
accounts-no-jmap = Nimbra bu adres için bir JMAP sunucusu bulamadı. Adresi kontrol edin veya Başka bir adres altında parolayla ekleyin.
accounts-jmap-not-found = Nimbra bu adres için bir JMAP sunucusu bulamadı. Sunucunun adresini yukarıya girin veya IMAP'a geçin.
accounts-jmap-server-missing = JMAP sunucusunun adresini yazın.
accounts-jmap-server-https = JMAP sunucusu HTTPS kullanmalıdır.
accounts-jmap-server-invalid = Bu geçerli bir JMAP sunucusu adresi değil.
accounts-google-app-password-only = Google Hesabınızdan bir uygulama parolası yazın. Nimbra yeni hesaplar için henüz Google ile oturum açmayı kullanamıyor.
accounts-server-unreachable = Sunucuya ulaşılamadı. Bağlantıyı kontrol edip yeniden deneyin.
accounts-icloud-custom-domain = iCloud, kendi alan adınızdaki bir adres için bu adresle değil, iCloud adresinizle oturum açar. Onu aşağıya Kullanıcı adı olarak yazın (@icloud.com, @me.com veya @mac.com ile biter) ve account.apple.com’dan alınan uygulamaya özel bir parola kullanın.
accounts-use-app-password-google = Google parolanızı değil, Google Hesabınızdan bir uygulama parolası kullanın.
accounts-use-app-password-yahoo = Yahoo burada Yahoo parolanızı değil, yalnızca bir uygulama parolasını kabul ediyor. Yahoo’nun Hesap güvenliği ayarlarında bir tane oluşturup buraya yapıştırın.
accounts-use-app-password-aol = AOL burada AOL parolanızı değil, yalnızca bir uygulama parolasını kabul ediyor. AOL’un Hesap güvenliği ayarlarında bir tane oluşturup buraya yapıştırın.
accounts-use-app-password-apple = iCloud burada Apple Hesabı parolanızı değil, yalnızca uygulamaya özel bir parolayı kabul ediyor. account.apple.com adresinde, Giriş ve Güvenlik altında bir tane oluşturup buraya yapıştırın.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Sunucunun yanıtı: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Gelen (IMAP) sunucusu bu parolayı kabul etmedi.{ $reason } Hesapta IMAP’in açık olduğunu kontrol edin; iki adımlı oturum açma varsa bir uygulama parolası kullanın.
       *[outgoing] Giden (SMTP) sunucusu bu parolayı kabul etmedi.{ $reason } Hesapta IMAP’in açık olduğunu kontrol edin; iki adımlı oturum açma varsa bir uygulama parolası kullanın.
    }
accounts-server-not-reached = { $which ->
        [incoming] Gelen (IMAP) sunucusuna ulaşılamadı. Adını ve bağlantı noktasını kontrol edin.
       *[outgoing] Giden (SMTP) sunucusuna ulaşılamadı. Adını ve bağlantı noktasını kontrol edin.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Gelen (IMAP) sunucusu: { $error }
       *[outgoing] Giden (SMTP) sunucusu: { $error }
    }
accounts-port-number = { $which ->
        [incoming] Gelen bağlantı noktası 993 veya 465 gibi bir sayıdır.
       *[outgoing] Giden bağlantı noktası 993 veya 465 gibi bir sayıdır.
    }
accounts-already-with-google = Bu adres zaten Nimbra’da, Google ile.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Gelen (IMAP) sunucusunun sertifikası başka bir ad için: { $name }. Nimbra bu adı kullanabilir ve sertifikayı her zamanki gibi denetler.
       *[outgoing] Giden (SMTP) sunucusunun sertifikası başka bir ad için: { $name }. Nimbra bu adı kullanabilir ve sertifikayı her zamanki gibi denetler.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] { $asked } için gelen (IMAP) sunucusu, başka bir kuruluşa ait olan { $name } için bir sertifika gösterdi. Birisi parolanızı almak için sağlayıcınız gibi davranıyor olabilir. Bu adla yalnızca sağlayıcınız size verdiyse devam edin.
       *[outgoing] { $asked } için giden (SMTP) sunucusu, başka bir kuruluşa ait olan { $name } için bir sertifika gösterdi. Birisi parolanızı almak için sağlayıcınız gibi davranıyor olabilir. Bu adla yalnızca sağlayıcınız size verdiyse devam edin.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Bu bilgisayardaki gelen (IMAP) sunucusunun ({ $host }) kendi sertifikası var, Proton Mail Bridge’de olduğu gibi. Yalnızca böyle bir program kurduysanız ona güvenin. SHA-256: { $fingerprint }
       *[outgoing] Bu bilgisayardaki giden (SMTP) sunucusunun ({ $host }) kendi sertifikası var, Proton Mail Bridge’de olduğu gibi. Yalnızca böyle bir program kurduysanız ona güvenin. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = { $name } adını kullan
# The button under accounts-certificate-local.
accounts-certificate-trust = Bu sertifikaya güven
accounts-incoming-port-a11y = Bağlantı noktası, Gelen (IMAP)
accounts-outgoing-port-a11y = Bağlantı noktası, Giden (SMTP)
accounts-incoming-security-a11y = Güvenlik, Gelen (IMAP)
accounts-outgoing-security-a11y = Güvenlik, Giden (SMTP)
accounts-outgoing-user-name-a11y = Kullanıcı adı, Giden (SMTP)
accounts-outgoing-password-a11y = Parola, Giden (SMTP)
