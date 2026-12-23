# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Mudar para JMAP
accounts-convert-wait = Termine primeiro os rascunhos e as alterações pendentes.
accounts-convert-later = Remova primeiro os envios agendados e os adiados.
accounts-convert-failed = Não foi possível mudar. O IMAP mantém-se igual.
accounts-convert-busy = A mudança anterior ainda está a terminar. Tente novamente daqui a pouco.
accounts-convert-restart = Reinicie o Nimbra para concluir a mudança anterior e tente novamente.
accounts-convert-save = Mudança interrompida. Os dados do IMAP foram mantidos.
accounts-check-jmap = Procurar JMAP
accounts-checking-jmap = A procurar JMAP…
accounts-jmap-missing = Este servidor não oferece JMAP.
accounts-jmap-unreachable = Não foi possível contactar o servidor para procurar JMAP.
accounts-jmap-found = Este servidor também oferece JMAP.
accounts-protocol = Protocolo

accounts-no-microsoft = Esta conta inicia sessão com a Microsoft, que não está configurada neste { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Para adicionar uma conta Gmail, é preciso configurar primeiro o início de sessão Google.
accounts-sign-in-other = Inicie sessão na outra conta no navegador.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nenhuma conta foi adicionada: { $error }
accounts-already-there = Essa conta já está no Nimbra.
accounts-picture-not-yet = O Nimbra ainda não consegue guardar uma imagem para esta conta. Tente novamente daqui a pouco.
# The button of the file picker for an account’s picture.
accounts-choose = Escolher
accounts-continues-in-browser = O Nimbra continua na janela principal e no navegador.
accounts-allow-profile = Autorize o acesso ao perfil no navegador e depois volte.
accounts-photo-not-added = A fotografia não foi adicionada: { $error }
accounts-allow-deletion = Autorize a eliminação definitiva no navegador e depois volte.
accounts-nothing-deleted = Nada foi eliminado: { $error }
accounts-cleared = O correio guardado neste { -device } foi limpo. Volta a ser descarregado quando for preciso.
accounts-still-sending = Ainda está a ser enviada uma mensagem desta conta. Termine sessão novamente daqui a pouco.
# { $email } is the account’s address.
accounts-removed = { $email } removida. O correio da conta foi removido deste { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } foi desativada. Volte a ativá-la em Definições › Contas.
accounts-still-sending-off = Ainda está a ser enviada uma mensagem desta conta. Desative-a novamente daqui a pouco.
accounts-signed-out-other = Sessão terminada nessa conta. O correio dela foi removido deste { -device }.
accounts-signed-out = Sessão terminada. O correio guardado neste { -device } foi removido.
accounts-picture-not-opened = O Nimbra não conseguiu abrir esse ficheiro. Escolha outra imagem.
accounts-picture-not-read = O Nimbra não conseguiu ler esse ficheiro. Escolha outra imagem.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privado por predefinição.
accounts-add-inbox = Adicionar uma caixa de entrada
accounts-add-another-inbox = Adicionar outra caixa de entrada
accounts-another-address = Outro endereço
accounts-close = Fechar
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Contas
accounts-add-account = Adicionar conta
accounts-card-google = Gmail e Google Workspace. Inicie sessão na página da Google.
accounts-card-google-app-password = Gmail, com uma palavra-passe de app da Conta Google.
accounts-card-microsoft = Outlook.com, Hotmail e Microsoft 365. Inicie sessão na página da Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho ou um domínio próprio. O Nimbra encontra os servidores.
accounts-fastmail-title = O Fastmail inicia sessão com um token de API
accounts-fastmail-body = Crie um nas definições do Fastmail com acesso a Mail e a Email submission, para o Nimbra poder enviar. A palavra-passe fica no Fastmail.
accounts-jmap-title = Este servidor tem JMAP
accounts-jmap-body = Inicie sessão com a palavra-passe. Se o fornecedor criar palavras-passe de app ou chaves de API, também funcionam.
accounts-jmap-foreign = O servidor JMAP indicado para { $asked } é { $name }, que pertence a outra organização. Alguém pode estar a fazer-se passar pelo seu fornecedor para obter a sua palavra-passe. Continue com esse servidor apenas se o seu fornecedor lho tiver indicado.
accounts-make-api-token = Criar um token de API
accounts-google-review-title = A Google ainda está a rever o Nimbra
accounts-google-review-body = Até lá, adicione o Gmail com uma palavra-passe de app. Demora um minuto e requer a verificação em dois passos ativada.
accounts-make-app-password = Criar uma palavra-passe de app
accounts-make-app-specific-password = Criar uma palavra-passe específica da app
accounts-step-by-step = Passo a passo
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Prefere usar IMAP?
accounts-use-password-instead = Usar antes uma palavra-passe
accounts-use-imap-instead = Usar antes IMAP
accounts-takes-tokens = Este servidor também aceita tokens de API.
accounts-use-token-instead = Usar antes um token de API
accounts-has-jmap = Este servidor também tem JMAP.
accounts-use-jmap-instead = Usar antes JMAP
accounts-manual-prompt = Sabe as definições do servidor?
accounts-manual-setup = Configurar manualmente

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Palavra-passe
accounts-app-password = Palavra-passe de app
accounts-api-token = Token de API
accounts-user-name = Nome de utilizador
accounts-jmap-server = Servidor JMAP
accounts-incoming = Entrada (IMAP)
accounts-outgoing = Saída (SMTP)
accounts-port = Porta
accounts-security = Segurança
accounts-smtp-own-login = Usar outra autenticação para o servidor de saída (SMTP)
accounts-password-hint = Palavra-passe ou palavra-passe de app
accounts-username-hint = Normalmente, o endereço
# The Gmail form’s app password field.
accounts-app-password-hint = 16 letras da Google
accounts-token-hint = Cole o token aqui
accounts-secret-hint = Palavra-passe, de app ou chave de API
accounts-back = Voltar
accounts-help = Ajuda
accounts-checking = A verificar…
accounts-add = Adicionar

## What the form says under its fields.

accounts-finish-microsoft = Termine o início de sessão com a Microsoft no navegador…
accounts-checking-token = A procurar o servidor e a verificar o token…
accounts-checking-jmap-password = A procurar o servidor e a verificar a palavra-passe…
accounts-checking-password = A procurar os servidores e a verificar a palavra-passe…
accounts-kept-token = Guardado { $os ->
        [macos] no Porta-chaves do Mac
        [windows] no Gestor de Credenciais do Windows
       *[linux] no porta-chaves de sessão
    }. Pode revogá-lo no Fastmail a qualquer momento.
accounts-kept-jmap = Guardada { $os ->
        [macos] no Porta-chaves
        [windows] no Gestor de Credenciais do Windows
       *[linux] no porta-chaves de sessão
    }. A verificação em dois passos requer uma palavra-passe de app ou chave de API.
accounts-kept-password = Guardada { $os ->
        [macos] no Porta-chaves do Mac
        [windows] no Gestor de Credenciais do Windows
       *[linux] no porta-chaves de sessão
    }. A verificação em dois passos requer uma palavra-passe de app.

## What went wrong while adding an account.

accounts-servers-not-found = O Nimbra não encontrou os servidores desta conta. Verifique-os acima.
accounts-whole-address = Escreva o endereço de e-mail completo.
accounts-paste-token = Cole o token de API.
accounts-type-password = Escreva a palavra-passe da conta.
accounts-smtp-login-missing = Escreva o nome de utilizador e a palavra-passe do servidor de saída.
accounts-smtp-login-refused = O servidor de saída (SMTP) não aceitou o seu nome de utilizador e a sua palavra-passe.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = As contas { $provider } precisam do início de sessão próprio de { $provider }, que o Nimbra ainda não tem.
accounts-microsoft-off = O início de sessão com a Microsoft está desativado nesta versão de pré-visualização.
accounts-microsoft-unreachable = Não foi possível contactar o servidor de correio da Microsoft. Verifique a ligação e tente novamente.
accounts-no-jmap = O Nimbra não encontrou um servidor JMAP para este endereço. Verifique o endereço ou adicione-o em Outro endereço com uma palavra-passe.
accounts-jmap-not-found = O Nimbra não encontrou um servidor JMAP para este endereço. Introduza o endereço dele acima ou mude para IMAP.
accounts-jmap-server-missing = Escreva o endereço do servidor JMAP.
accounts-jmap-server-https = O servidor JMAP tem de usar HTTPS.
accounts-jmap-server-invalid = Esse não é um endereço de servidor JMAP válido.
accounts-google-app-password-only = Escreva uma palavra-passe de app da Conta Google. O Nimbra ainda não pode usar o início de sessão Google em contas novas.
accounts-server-unreachable = Não foi possível contactar o servidor. Verifique a ligação e tente novamente.
accounts-icloud-custom-domain = O iCloud inicia sessão num endereço de domínio próprio com o endereço iCloud, não com este. Escreva-o como Nome de utilizador abaixo (termina em @icloud.com, @me.com ou @mac.com) e use uma palavra-passe específica da app de account.apple.com.
accounts-use-app-password-google = Use uma palavra-passe de app da Conta Google, não a palavra-passe Google.
accounts-use-app-password-yahoo = Aqui, o Yahoo só aceita uma palavra-passe de app, não a palavra-passe Yahoo. Crie uma nas definições de segurança da conta Yahoo e cole-a aqui.
accounts-use-app-password-aol = Aqui, a AOL só aceita uma palavra-passe de app, não a palavra-passe AOL. Crie uma nas definições de segurança da conta AOL e cole-a aqui.
accounts-use-app-password-apple = Aqui, o iCloud só aceita uma palavra-passe específica da app, não a palavra-passe da Conta Apple. Crie uma em account.apple.com, em Início de sessão e segurança, e cole-a aqui.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Respondeu: “{ $said }”.
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] O servidor de entrada (IMAP) não aceitou essa palavra-passe.{ $reason } Verifique se o IMAP está ativado na conta e, com verificação em dois passos, use uma palavra-passe de app.
       *[outgoing] O servidor de saída (SMTP) não aceitou essa palavra-passe.{ $reason } Verifique se o IMAP está ativado na conta e, com verificação em dois passos, use uma palavra-passe de app.
    }
accounts-server-not-reached = { $which ->
        [incoming] Não foi possível contactar o servidor de entrada (IMAP). Verifique o nome e a porta.
       *[outgoing] Não foi possível contactar o servidor de saída (SMTP). Verifique o nome e a porta.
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
accounts-already-with-google = Esse endereço já está no Nimbra, com a Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] O certificado do servidor de entrada (IMAP) é para outro nome: { $name }. O Nimbra pode usar esse nome e verifica o certificado como habitualmente.
       *[outgoing] O certificado do servidor de saída (SMTP) é para outro nome: { $name }. O Nimbra pode usar esse nome e verifica o certificado como habitualmente.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] O servidor de entrada (IMAP) de { $asked } apresentou um certificado para { $name }, que pertence a outra organização. Alguém pode estar a fazer-se passar pelo seu fornecedor para obter a sua palavra-passe. Continue com esse nome apenas se o seu fornecedor lho tiver indicado.
       *[outgoing] O servidor de saída (SMTP) de { $asked } apresentou um certificado para { $name }, que pertence a outra organização. Alguém pode estar a fazer-se passar pelo seu fornecedor para obter a sua palavra-passe. Continue com esse nome apenas se o seu fornecedor lho tiver indicado.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] O servidor de entrada (IMAP) neste computador ({ $host }) tem um certificado próprio, como o Proton Mail Bridge. Confie nele só se configurou um programa assim. SHA-256: { $fingerprint }
       *[outgoing] O servidor de saída (SMTP) neste computador ({ $host }) tem um certificado próprio, como o Proton Mail Bridge. Confie nele só se configurou um programa assim. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Usar { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Confiar neste certificado
accounts-incoming-port-a11y = Porta, Entrada (IMAP)
accounts-outgoing-port-a11y = Porta, Saída (SMTP)
accounts-incoming-security-a11y = Segurança, Entrada (IMAP)
accounts-outgoing-security-a11y = Segurança, Saída (SMTP)
accounts-outgoing-user-name-a11y = Nome de utilizador, Saída (SMTP)
accounts-outgoing-password-a11y = Palavra-passe, Saída (SMTP)
