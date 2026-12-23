# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Mudar para JMAP
accounts-convert-wait = Termine primeiro os rascunhos e as alterações pendentes.
accounts-convert-later = Remova primeiro os envios programados e os adiados.
accounts-convert-failed = Não foi possível mudar. O IMAP continua igual.
accounts-convert-busy = A mudança anterior ainda está terminando. Tente de novo em instantes.
accounts-convert-restart = Reinicie o Nimbra para concluir a mudança anterior e tente de novo.
accounts-convert-save = Mudança interrompida. Os dados do IMAP foram mantidos.
accounts-check-jmap = Procurar JMAP
accounts-checking-jmap = Procurando JMAP…
accounts-jmap-missing = Este servidor não oferece JMAP.
accounts-jmap-unreachable = Não foi possível contatar o servidor para procurar JMAP.
accounts-jmap-found = Este servidor também oferece JMAP.
accounts-protocol = Protocolo

accounts-no-microsoft = Esta conta entra com a Microsoft, que não está configurada neste { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Para adicionar uma conta do Gmail, é preciso configurar antes o login do Google.
accounts-sign-in-other = Entre na outra conta no seu navegador.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nenhuma conta foi adicionada: { $error }
accounts-already-there = Essa conta já está no Nimbra.
accounts-picture-not-yet = O Nimbra ainda não consegue guardar uma foto para esta conta. Tente de novo daqui a pouco.
# The button of the file picker for an account’s picture.
accounts-choose = Escolher
accounts-continues-in-browser = O Nimbra continua na janela principal e no seu navegador.
accounts-allow-profile = Permita o acesso ao seu perfil no navegador e depois volte.
accounts-photo-not-added = A foto não foi adicionada: { $error }
accounts-allow-deletion = Permita a exclusão permanente no navegador e depois volte.
accounts-nothing-deleted = Nada foi excluído: { $error }
accounts-cleared = Os e-mails guardados neste { -device } foram apagados. Eles são baixados de novo quando necessário.
accounts-still-sending = Uma mensagem desta conta ainda está sendo enviada. Tente sair de novo daqui a pouco.
# { $email } is the account’s address.
accounts-removed = { $email } foi removida. Os e-mails dela foram removidos deste { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } foi desativada. Ative de novo em Ajustes › Contas.
accounts-still-sending-off = Uma mensagem desta conta ainda está sendo enviada. Tente desativar de novo daqui a pouco.
accounts-signed-out-other = Você saiu dessa conta. Os e-mails dela foram removidos deste { -device }.
accounts-signed-out = Você saiu. Os e-mails guardados neste { -device } foram removidos.
accounts-picture-not-opened = O Nimbra não conseguiu abrir esse arquivo. Escolha outra imagem.
accounts-picture-not-read = O Nimbra não conseguiu ler esse arquivo. Escolha outra imagem.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privado por padrão.
accounts-add-inbox = Adicionar uma caixa de entrada
accounts-add-another-inbox = Adicionar outra caixa de entrada
accounts-another-address = Outro endereço
accounts-close = Fechar
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Contas
accounts-add-account = Adicionar conta
accounts-card-google = Gmail e Google Workspace. Entre na página do Google.
accounts-card-google-app-password = Gmail, com uma senha de app da sua Conta do Google.
accounts-card-microsoft = Outlook.com, Hotmail e Microsoft 365. Entre na página da Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho ou seu próprio domínio. O Nimbra encontra os servidores.
accounts-fastmail-title = O Fastmail entra com um token de API
accounts-fastmail-body = Crie um nos ajustes do Fastmail com acesso a Mail e a Email submission, para que o Nimbra possa enviar. Sua senha fica com o Fastmail.
accounts-jmap-title = Este servidor tem JMAP
accounts-jmap-body = Entre com sua senha. Se o seu provedor oferece senhas de app ou chaves de API, uma delas também funciona.
accounts-jmap-foreign = O servidor JMAP indicado para { $asked } é { $name }, que pertence a outra organização. Alguém pode estar se passando pelo seu provedor para obter sua senha. Continue com esse servidor só se o seu provedor o tiver informado.
accounts-make-api-token = Criar um token de API
accounts-google-review-title = O Google ainda está analisando o Nimbra
accounts-google-review-body = Até lá, adicione o Gmail com uma senha de app. Leva um minuto e exige a verificação em duas etapas ativada.
accounts-make-app-password = Criar uma senha de app
accounts-make-app-specific-password = Criar uma senha específica de app
accounts-step-by-step = Passo a passo
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Prefere usar IMAP?
accounts-use-password-instead = Usar uma senha
accounts-use-imap-instead = Usar IMAP
accounts-takes-tokens = Este servidor também aceita tokens de API.
accounts-use-token-instead = Usar um token de API
accounts-has-jmap = Este servidor também tem JMAP.
accounts-use-jmap-instead = Usar JMAP
accounts-manual-prompt = Sabe as configurações do servidor?
accounts-manual-setup = Configurar manualmente

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Senha
accounts-app-password = Senha de app
accounts-api-token = Token de API
accounts-user-name = Nome de usuário
accounts-jmap-server = Servidor JMAP
accounts-incoming = Entrada (IMAP)
accounts-outgoing = Saída (SMTP)
accounts-port = Porta
accounts-security = Segurança
accounts-smtp-own-login = Usar outro login para o servidor de saída (SMTP)
accounts-password-hint = Senha ou senha de app
accounts-username-hint = Geralmente seu endereço
# The Gmail form’s app password field.
accounts-app-password-hint = 16 letras do Google
accounts-token-hint = Cole o token aqui
accounts-secret-hint = Senha, senha de app ou chave de API
accounts-back = Voltar
accounts-help = Ajuda
accounts-checking = Verificando…
accounts-add = Adicionar

## What the form says under its fields.

accounts-finish-microsoft = Termine de entrar com a Microsoft no seu navegador…
accounts-checking-token = Procurando o servidor e verificando o token…
accounts-checking-jmap-password = Procurando o servidor e verificando a senha…
accounts-checking-password = Procurando os servidores e verificando a senha…
accounts-kept-token = Guardado { $os ->
        [macos] nas Chaves do seu Mac
        [windows] no Gerenciador de Credenciais do Windows
       *[linux] no seu chaveiro de login
    }. Revogue-o no Fastmail quando quiser.
accounts-kept-jmap = Guardada { $os ->
        [macos] nas suas Chaves
        [windows] no Gerenciador de Credenciais do Windows
       *[linux] no seu chaveiro de login
    }. O login em duas etapas exige uma senha de app ou chave de API.
accounts-kept-password = Guardada { $os ->
        [macos] nas Chaves do seu Mac
        [windows] no Gerenciador de Credenciais do Windows
       *[linux] no seu chaveiro de login
    }. O login em duas etapas exige uma senha de app.

## What went wrong while adding an account.

accounts-servers-not-found = O Nimbra não encontrou os servidores desta conta. Verifique-os acima.
accounts-whole-address = Digite seu endereço de e-mail completo.
accounts-paste-token = Cole o token de API.
accounts-type-password = Digite a senha da conta.
accounts-smtp-login-missing = Digite o nome de usuário e a senha do servidor de saída.
accounts-smtp-login-refused = O servidor de saída (SMTP) não aceitou seu nome de usuário e sua senha.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Contas do { $provider } precisam do login próprio do { $provider }, que o Nimbra ainda não tem.
accounts-microsoft-off = O login com a Microsoft está desativado nesta cópia de prévia.
accounts-microsoft-unreachable = Não foi possível acessar o servidor de e-mail da Microsoft. Verifique a conexão e tente de novo.
accounts-no-jmap = O Nimbra não encontrou um servidor JMAP para este endereço. Verifique o endereço ou adicione-o em Outro endereço, com uma senha.
accounts-jmap-not-found = O Nimbra não encontrou um servidor JMAP para este endereço. Digite o endereço dele acima ou mude para IMAP.
accounts-jmap-server-missing = Digite o endereço do servidor JMAP.
accounts-jmap-server-https = O servidor JMAP precisa usar HTTPS.
accounts-jmap-server-invalid = Esse não é um endereço de servidor JMAP válido.
accounts-google-app-password-only = Digite uma senha de app da sua Conta do Google. O Nimbra ainda não pode usar o login do Google para contas novas.
accounts-server-unreachable = Não foi possível acessar o servidor. Verifique a conexão e tente de novo.
accounts-icloud-custom-domain = O iCloud entra com um endereço do seu próprio domínio usando seu endereço do iCloud, não este. Digite-o em Nome de usuário abaixo (termina em @icloud.com, @me.com ou @mac.com) e use uma senha específica de app de account.apple.com.
accounts-use-app-password-google = Use uma senha de app da sua Conta do Google, não sua senha do Google.
accounts-use-app-password-yahoo = Aqui o Yahoo aceita só uma senha de app, não sua senha do Yahoo. Crie uma nos ajustes de Segurança da conta do Yahoo e cole aqui.
accounts-use-app-password-aol = Aqui a AOL aceita só uma senha de app, não sua senha da AOL. Crie uma nos ajustes de Segurança da conta da AOL e cole aqui.
accounts-use-app-password-apple = Aqui o iCloud aceita só uma senha específica de app, não a senha da sua Conta Apple. Crie uma em account.apple.com, em Início de Sessão e Segurança, e cole aqui.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Ele disse: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] O servidor de entrada (IMAP) não aceitou essa senha.{ $reason } Verifique se o IMAP está ativado na conta e, com login em duas etapas, use uma senha de app.
       *[outgoing] O servidor de saída (SMTP) não aceitou essa senha.{ $reason } Verifique se o IMAP está ativado na conta e, com login em duas etapas, use uma senha de app.
    }
accounts-server-not-reached = { $which ->
        [incoming] Não foi possível acessar o servidor de entrada (IMAP). Verifique o nome e a porta.
       *[outgoing] Não foi possível acessar o servidor de saída (SMTP). Verifique o nome e a porta.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Servidor de entrada (IMAP): { $error }
       *[outgoing] Servidor de saída (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] A porta de entrada é um número, como 993 ou 465.
       *[outgoing] A porta de saída é um número, como 993 ou 465.
    }
accounts-already-with-google = Esse endereço já está no Nimbra, com o Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] O certificado do servidor de entrada (IMAP) é para outro nome: { $name }. O Nimbra pode usar esse nome e verifica o certificado como sempre.
       *[outgoing] O certificado do servidor de saída (SMTP) é para outro nome: { $name }. O Nimbra pode usar esse nome e verifica o certificado como sempre.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] O servidor de entrada (IMAP) de { $asked } mostrou um certificado para { $name }, que pertence a outra organização. Alguém pode estar se passando pelo seu provedor para obter sua senha. Continue com esse nome só se o seu provedor o tiver informado.
       *[outgoing] O servidor de saída (SMTP) de { $asked } mostrou um certificado para { $name }, que pertence a outra organização. Alguém pode estar se passando pelo seu provedor para obter sua senha. Continue com esse nome só se o seu provedor o tiver informado.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] O servidor de entrada (IMAP) neste computador ({ $host }) tem um certificado próprio, como o Proton Mail Bridge. Confie nele só se você configurou um programa assim. SHA-256: { $fingerprint }
       *[outgoing] O servidor de saída (SMTP) neste computador ({ $host }) tem um certificado próprio, como o Proton Mail Bridge. Confie nele só se você configurou um programa assim. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Usar { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Confiar neste certificado
accounts-incoming-port-a11y = Porta, Entrada (IMAP)
accounts-outgoing-port-a11y = Porta, Saída (SMTP)
accounts-incoming-security-a11y = Segurança, Entrada (IMAP)
accounts-outgoing-security-a11y = Segurança, Saída (SMTP)
accounts-outgoing-user-name-a11y = Nome de usuário, Saída (SMTP)
accounts-outgoing-password-a11y = Senha, Saída (SMTP)
