# Settings › General

settings-language = Idioma
settings-language-detail = Menus, ajustes e avisos. Sistema usa o idioma definido no seu { -device }.
settings-language-system = Sistema

# The sections, in the sidebar and as each page's title.
settings-tab-general = Geral
settings-tab-accounts = Contas
settings-tab-appearance = Aparência
settings-tab-reading = Leitura
settings-tab-composing = Escrita
settings-tab-notifications = Notificações
settings-tab-privacy = Privacidade e Segurança
settings-tab-assistants = Assistentes MCP
settings-tab-shortcuts = Atalhos
settings-tab-about = Sobre
settings-tab-diagnostics = Diagnóstico
settings-sections-a11y = Seções dos Ajustes

settings-cancel = Cancelar

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Sem título
settings-address-name-placeholder = João Silva
settings-always-bcc-placeholder = arquivo@example.com
settings-alias-name-placeholder = Nome
settings-search = Buscar ajustes
settings-shortcuts-search = Buscar atalhos

# Settings search results.
settings-search-empty = Nenhum ajuste encontrado

# Settings › Diagnostics

settings-diagnostics-detail = Um relatório de como o Nimbra está funcionando, para ajudar com um problema como uma conta que não termina de carregar. Ele é feito neste computador e não vai a lugar nenhum até você enviá-lo ou copiá-lo. Endereços, senhas e logins ficam ocultos, e nenhum dos seus e-mails está nele.
settings-diagnostics-making = Gerando o relatório…
settings-diagnostics-email = Enviar ao suporte
# { $address } is support's email address.
settings-diagnostics-emailed = Uma mensagem para { $address } está aberta na janela principal, com o relatório anexado. Conte o que aconteceu e envie.
settings-diagnostics-copy = Copiar
settings-diagnostics-copied = Copiado. Cole em uma mensagem para { $address } ou em um relato no GitHub.
settings-diagnostics-log = Mostrar arquivo de log
settings-diagnostics-refresh = Atualizar
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Um relatório de como o Nimbra está funcionando, para ajudar com um problema como uma conta que não termina de carregar. Ele é feito neste computador e não vai a lugar nenhum até você enviá-lo ou copiá-lo.
settings-diagnostics-private = Endereços, senhas e logins ficam ocultos, e nenhum dos seus e-mails está nele.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Relatório feito
settings-diagnostics-mailbox = Caixa exibida
settings-diagnostics-state-sample = E-mails de exemplo
settings-diagnostics-state-signed-out = Desconectado
settings-diagnostics-state-signing-in = Entrando
settings-diagnostics-state-loading = Carregando
settings-diagnostics-state-loaded = Carregada
settings-diagnostics-state-failed = Falhou
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Aguardando o servidor, 1 tentativa
       *[other] Aguardando o servidor, { $count } tentativas
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Nenhuma conta ainda
settings-diagnostics-shown = Exibida
settings-diagnostics-all-kept = Tudo guardado
settings-diagnostics-downloading = Baixando
settings-diagnostics-paused = Pausado
settings-diagnostics-stopped = Parado
settings-diagnostics-not-started = Não iniciado
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } conversa
       *[other] { $count } conversas
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = até { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Último erro: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Aguardando envio
settings-diagnostics-changes =
    { $n ->
        [one] { $count } alteração
       *[other] { $count } alterações
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Parou uma vez
       *[other] Parou { $count } vezes seguidas
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Última tentativa: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Log
settings-diagnostics-lines =
    { $n ->
        [one] { $count } linha
       *[other] { $count } linhas
    }
settings-diagnostics-no-log = Não há log neste sistema.
settings-diagnostics-log-empty = O log está vazio.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Quebrar linhas
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Limpar log
settings-diagnostics-clear-title = Limpar o log?
settings-diagnostics-clear-detail = O log do Nimbra neste computador é esvaziado, e as novas linhas começam a partir de agora. Isso não pode ser desfeito.
settings-diagnostics-clear-confirm = Limpar
settings-diagnostics-clear-failed = Não foi possível limpar o log.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Remetentes bloqueados
settings-blocked-what = Os e-mails deles vão direto para o marcador Bloqueados, marcados como lidos, e nunca notificam.
settings-blocked-how = Para bloquear alguém, abra a mensagem da pessoa e escolha Bloquear no menu ⋯ dessa mensagem.
settings-blocked-none = Ninguém está bloqueado
settings-blocked-unblock = Desbloquear
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Nenhum

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] O macOS não definiu o Nimbra como app de e-mail padrão. Tente de novo daqui a pouco.
        [windows] O Windows não definiu o Nimbra como app de e-mail padrão. Tente de novo daqui a pouco.
       *[linux] Seu sistema não definiu o Nimbra como app de e-mail padrão. Tente de novo daqui a pouco.
    }

# The dialog before removing an account.
settings-sign-out = Sair
# { $email } is the account's address.
settings-sign-out-title = Sair de { $email }?
settings-sign-out-detail = O Nimbra sai da conta e exclui os e-mails dela deste { -device }. Os e-mails no servidor e suas outras contas continuam como estão.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Desativar conta
settings-account-turn-on = Ativar conta
# The switch's tip when the account is the only one on.
settings-account-last-on = Pelo menos uma conta continua ativada

# Settings › General

settings-login = Abrir o Nimbra ao iniciar sessão
settings-check-every = Verificar novos e-mails
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Salvar anexos em
settings-save-downloads = Downloads
# The choice that picks a folder (before one is picked).
settings-save-other = Outra…
settings-save-ask = Perguntar sempre
# The button of the system's folder picker.
settings-save-choose = Escolher
# { $folder } is the folder's name.
settings-save-ask-detail = Pergunta a cada arquivo, começando em { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Mostrar o Nimbra na barra de menus
       *[other] Manter o Nimbra na área de notificação
    }
settings-tray-detail =
    { $os ->
        [macos] Abra o Nimbra, verifique os e-mails ou encerre pelo ícone na barra de menus.
       *[other] Ao fechar a janela, o Nimbra continua rodando na área de notificação, verificando e-mails e avisando você. Encerre pelo menu do ícone.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Seu ambiente de trabalho não tem área de notificação para manter o Nimbra, então fechar a janela encerra o Nimbra.
settings-auto-update = Atualizar automaticamente
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Verifica no nimbra.me se há uma nova versão a cada poucas horas, baixa em segundo plano e pede para você reiniciar. A verificação não envia nada além da solicitação.
        [windows] Verifica nas versões do Nimbra no GitHub se há uma nova versão a cada poucas horas, baixa em segundo plano e pede para você reiniciar. A verificação não envia nada além da solicitação.
       *[linux] Verifica no nimbra.me se há uma nova versão a cada poucas horas e a oferece. Seu sistema a instala pela fonte de pacotes do Nimbra, depois você reinicia. A verificação não envia nada além da solicitação.
    }
settings-mail-app = App de e-mail padrão
settings-mail-app-make-default = Tornar padrão
settings-mail-app-windows = Abre as Configurações do Windows, onde você escolhe o Nimbra para e-mail.

# Settings › Accounts

settings-account-add = Adicionar conta
settings-no-account = Nenhuma conta ainda
settings-drag-to-reorder = Arraste para reordenar
# Tooltips of an account's photo.
settings-account-choose-picture = Escolher uma imagem
settings-account-remove-picture = Remover imagem
settings-account-sign-in-again = Entrar de novo
settings-account-sign-in-again-tip = Entrar com uma nova senha ou chave de API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Novo token
settings-account-new-token-tip = Entrar com um novo token de API
settings-account-photo-sign-in-tip = Para mostrar sua foto da Microsoft
settings-account-photo-microsoft = Mostrar sua foto da Microsoft
settings-account-photo-microsoft-detail = Clique em Entrar de novo acima para que a Microsoft a compartilhe. Até lá, você pode escolher uma imagem sua.
settings-account-photo-google = Mostrar sua foto do Google
settings-account-photo-google-detail = Permita seu perfil básico uma vez no navegador, com esta mesma conta.
settings-account-photo-allow = Permitir
settings-account-photo-letter = Uma letra em vez da sua foto?
settings-account-photo-letter-detail = O Google dá esta imagem a todos os apps. A sua precisa da People API ativada no projeto do Google Cloud do Nimbra.
settings-account-photo-check-again = Verificar de novo
settings-account-photo-none = O Google não tem foto para esta conta
settings-account-photo-none-detail = Se você definiu uma, o administrador do seu Workspace pode estar bloqueando-a para apps.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = Sistema
settings-theme-light = Claro
settings-theme-dark = Escuro
settings-colors = Cores
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Personalizado
settings-custom-start = Começar de
settings-custom-start-detail = Copia as cores claras e escuras de um conjunto para alterar a partir daí
settings-custom-start-pick = Escolher…
settings-custom-editing = Editando
settings-custom-editing-detail = Os temas claro e escuro têm cada um suas próprias cores
settings-custom-background = Fundo
settings-custom-text = Texto
settings-custom-sidebar = Barra lateral
settings-custom-sidebar-text = Texto da barra lateral
settings-custom-icons = Ícones da barra lateral
settings-custom-icons-detail = Pastas e marcadores cada um na sua cor, ou todos na cor do texto da barra lateral
settings-custom-icons-color = Multicolorido
settings-custom-icons-plain = Uma cor
settings-custom-accent = Destaque
settings-custom-gradient-end = Fim do degradê
settings-custom-alert = Excluir e alertas
settings-custom-star = Estrelas e lembretes
settings-custom-done = Concluído
settings-custom-hex-detail = Uma cor hex, ou uma destas
settings-custom-low-contrast = Algum texto pode ficar difícil de ler sobre o fundo
settings-custom-send = Enviar
settings-interface-size = Tamanho da interface
settings-interface-size-detail = Tudo nas janelas do Nimbra ({ -alt }{ -mod }+ e { -alt }{ -mod }−)
settings-follow-text-size = Seguir o tamanho do texto do sistema
settings-follow-text-size-detail = O tamanho da interface cresce com o tamanho do texto escolhido nos ajustes de acessibilidade do sistema
settings-text-size = Tamanho do texto dos e-mails
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = O texto dos seus e-mails: { $size } ({ -mod }+ e { -mod }−)
settings-contrast = Contraste
settings-contrast-detail = Aumentado desenha texto e bordas com mais força. Sistema segue os ajustes de acessibilidade do sistema.
settings-contrast-system = Sistema
settings-contrast-increased = Aumentado
settings-scrollbars = Mostrar barras de rolagem
settings-scrollbars-detail = Uma barra ao lado de cada lista e e-mail que rola, para ver onde você está e arrastar.
settings-app-icon = Ícone do app
settings-inbox-type = Tipo de Caixa de Entrada
settings-inbox-default = Padrão
settings-inbox-starred-first = Com estrela primeiro
settings-reading-pane = Painel de leitura
settings-pane-right = À direita da lista
settings-pane-no-split = Sem divisão
settings-density = Densidade
settings-density-default = Padrão
settings-density-comfortable = Confortável
settings-density-compact = Compacta
settings-separation = Entre as mensagens
settings-separation-none = Nada
settings-separation-lines = Linhas
settings-separation-stripes = Listras
settings-subject-own-line = Assunto em linha própria
settings-subject-own-line-detail = Na lista de mensagens, o início do e-mail fica abaixo do assunto.
settings-two-line-preview = Prévia em duas linhas
settings-two-line-preview-detail = Abaixo do assunto, o início do e-mail ocupa duas linhas, na altura de uma.
settings-unread-stand-out = Destacar e-mails não lidos
settings-unread-stand-out-detail = E-mails não lidos em negrito, lidos mais discretos.
settings-account-colors = Cores das contas
settings-account-colors-detail = Em uma lista de várias contas, como Todas as caixas, uma barra fina à esquerda de cada e-mail mostra a cor da sua conta.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol e lua
settings-inbox-zero-classic = Clássico
settings-row-buttons = Botões em uma conversa, até quatro
settings-row-button-done = Marcar como concluído
settings-row-button-snooze = Adiar
settings-row-button-remind = Lembrar se não houver resposta
settings-row-button-read = Marcar como lido ou não lido
settings-row-button-star = Estrela
settings-row-button-trash = Mover para a lixeira
settings-row-button-spam = Denunciar spam
settings-newest-first = Mensagem mais recente primeiro
settings-newest-first-detail = As conversas abrem com a mensagem mais recente no topo.
settings-conversations = Agrupar mensagens em conversas
settings-conversations-detail = As respostas ficam juntas em uma linha. Desativado, a lista mostra cada e-mail separadamente.
settings-pictures = Fotos de perfil

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Pequeno
settings-text-size-default = Padrão
settings-text-size-medium = Médio
settings-text-size-large = Grande
settings-text-size-extra-large = Extragrande
settings-text-size-huge = Enorme
settings-text-size-largest = Máximo
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tamanho de texto: { $size }
settings-text-size-back-to-default = Voltar ao padrão

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automático
settings-app-icon-nimbra-light = Nimbra claro
settings-app-icon-nimbra-dark = Nimbra escuro
settings-app-icon-daybreak = Alvorada
settings-app-icon-borealis = Boreal
settings-app-icon-ember = Brasa
settings-app-icon-tide = Maré
settings-app-icon-graphite = Grafite
settings-app-icon-paper = Papel
settings-app-icon-full-moon = Lua cheia
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Espectro
settings-app-icon-luxe = Luxo
settings-app-icon-blue-moon = Lua azul
settings-app-icon-lunar-tide = Maré lunar
settings-app-icon-starlight = Luz das estrelas
settings-app-icon-detail = Aparece { $os ->
        [macos] no { -dock }
        [windows] na { -dock }
       *[linux] no { -dock }
    }, mesmo com o Nimbra fechado.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Contatos
settings-apple-contacts = Contatos da Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Tentar de novo
settings-contacts-allow = Permitir acesso
settings-contacts-open-settings = Abrir Ajustes do Sistema
settings-encrypted-dns = DNS criptografado
settings-encrypted-dns-detail = As buscas de imagens vão para 1.1.1.1 via HTTPS.

# Settings › Reading

settings-mark-read = Marcar como lida
settings-mark-read-opened = Ao abrir
settings-mark-read-after =
    { $n ->
        [one] Após { $n } segundo
       *[other] Após { $n } segundos
    }
settings-mark-read-manually = Manualmente
settings-space-next-unread = Espaço abre a próxima não lida
settings-space-next-unread-detail = No fim de uma mensagem, a barra de espaço passa para a próxima conversa não lida.
settings-original = Mostrar formatação original
settings-original-detail = Pressione ⇧V para alternar em uma mensagem.
settings-images = Carregar imagens remotas
settings-images-detail = Imagens podem avisar aos remetentes que você abriu o e-mail deles.
settings-images-from = Sempre carregar imagens de
settings-images-from-what = As imagens remotas deles carregam mesmo com as imagens desativadas, quando o e-mail prova que veio deles.
settings-images-from-how = Para adicionar um remetente ou um domínio, escolha “Sempre de” abaixo de “Carregar imagens” em um dos e-mails deles.
settings-images-from-none = Ninguém ainda
settings-images-from-remove = Remover
settings-reader-images = Mostrar imagens no modo leitura
settings-reader-images-detail = Desative para uma leitura mais limpa. Você ainda pode mostrar as imagens de um e-mail.
settings-dark-emails = Escurecer e-mails no tema escuro
settings-dark-emails-detail = As imagens mantêm suas cores.

# Settings › Composing

settings-undo-send = Desfazer envio
settings-undo-send-off = Desativado
settings-quote = Incluir o original nas respostas
settings-done-after-answer = Concluir ao responder ou encaminhar
settings-done-after-answer-detail = Depois do envio, a conversa sai da Caixa de Entrada, como com Concluir.
settings-send-from = Enviar novas mensagens de
settings-send-from-detail = Usado em Todas as caixas e em links de outros apps. Em uma única conta, é usado o endereço dela.

# Settings › Composing › Addresses

settings-addresses = Endereços
settings-addresses-no-account = Adicione uma conta para enviar dos outros endereços dela.
settings-addresses-account = Conta
settings-addresses-account-gmail = Os endereços dos quais esta conta pode enviar, como o Gmail os lista.
settings-addresses-account-jmap = Os endereços dos quais esta conta pode enviar, como o servidor os lista, e os que você adicionar.
settings-addresses-account-other = Outros endereços dos quais esta conta envia. Uma resposta sai do endereço para o qual a mensagem foi enviada.
settings-addresses-name = Seu nome
settings-addresses-name-detail = Os e-mails deste endereço saem com ele, como em “João Silva <joao@silva.com>”. Deixe em branco para enviar só o endereço.
settings-always-bcc = Sempre Cco
settings-always-bcc-detail = Toda mensagem que esta conta envia, inclusive respostas e encaminhamentos, vai para estes endereços como Cco. Separe-os com vírgulas. Tire um de uma mensagem no campo Cco.
# { $address } is where replies go.
settings-addresses-reply-to = Respostas vão para { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Do Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = De { $server }
settings-addresses-gmail-default = As novas mensagens começam com ele, como no Gmail.
settings-addresses-remove = Remover endereço
settings-addresses-unaligned = O Gmail envia por servidores próprios, então alguns destinatários podem tratar como spam. No Gmail, envie pelo servidor SMTP do próprio endereço, ou adicione o Gmail ao SPF e DKIM do domínio.
settings-addresses-add-gmail = Adicionar um endereço
settings-addresses-add-gmail-detail = O Gmail verifica antes se ele é seu. O Nimbra o detecta quando estiver pronto.
settings-addresses-open-gmail = Abrir ajustes do Gmail
settings-addresses-add = Adicionar
# Under the card of addresses.
settings-addresses-caption-gmail = Estes vêm de Enviar e-mail como, no Gmail, e ficam sincronizados com ele. O Gmail só envia de um endereço depois que ele é confirmado lá.
settings-addresses-caption-jmap = Primeiro, adicione o endereço como identidade nos ajustes do seu provedor. O Nimbra o detecta quando estiver pronto, e só envia de um endereço digitado quando uma identidade o cobre.
settings-addresses-caption-other = Primeiro, configure o endereço no seu provedor de e-mail. O Nimbra envia por ele pelo servidor desta conta, e um servidor que não o conheça pode recusar a mensagem ou enviá-la do seu próprio endereço.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Isso não é um endereço de e-mail.
settings-addresses-own-address = Esse é o próprio endereço da conta.
settings-addresses-already-there = Esse endereço já está na lista.

# Settings › Composing › Signatures

settings-signatures = Assinaturas
settings-signatures-by-address = Assinaturas por endereço
settings-signature-gmail-own = O Gmail tem uma assinatura para este endereço. Use-a como padrão da conta.
settings-signature-use-gmail = Usar a do Gmail
settings-signature-use-gmail-tip = Adiciona a assinatura que o Gmail tem para este endereço
settings-signature-account-default = Padrão da conta
settings-signature-none = Sem assinatura
settings-signatures-no-account = Adicione uma conta para criar assinaturas.
settings-signatures-account = Cada conta tem suas assinaturas, além das compartilhadas com todas.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Uma conta pode ter { $n } assinaturas.
settings-signature-new = Nova assinatura
settings-signature-sent-with = Enviado com o Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Padrão
settings-signature-make-default = Tornar padrão
settings-signature-none-detail-empty = As mensagens desta conta não têm assinatura. Crie uma com Nova assinatura.
settings-signature-none-detail = As mensagens desta conta começam sem assinatura. Escolha uma na janela de escrita quando quiser.
settings-signature-shared = Usar em todas as contas
settings-signature-shared-detail = A mesma assinatura em todas as suas contas. Uma alteração aqui aparece em todas.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nome
settings-signature-delete = Excluir assinatura
# The editor's three forms.
settings-signature-text = Texto
settings-signature-html = HTML
settings-signature-preview = Prévia
settings-signature-mode-a11y = Formato da assinatura
settings-signature-text-hint = Formatada como uma mensagem: { -mod }B, { -mod }I, { -mod }U e { -mod }K para links.
settings-signature-html-hint = Scripts, formulários e links inseguros são removidos ao salvar.
settings-signature-preview-hint = As imagens ficam guardadas neste { -device }.
settings-signature-refresh-images = Atualizar imagens
settings-signature-ai-tip = Criar com a ajuda na escrita
settings-signature-ai-placeholder = Descreva sua assinatura: nome, cargo, telefone, links…
settings-signature-ai-change = Peça uma mudança: menor, um link, duas colunas…
settings-signature-ai-hint = Diga o que ela deve ter: seu nome, cargo, empresa, telefone, site e cores. Para um logotipo, informe o endereço https:// dele. Cada resposta substitui a assinatura, e Desfazer traz de volta a anterior.
settings-signature-ai-go = Criar
settings-signature-ai-stop = Parar
settings-signature-ai-writing = Escrevendo sua assinatura…
settings-signature-ai-notice = Isso envia o que você pede, e a assinatura que você tem, para { $provider }, sob os termos dele. Você só será perguntado uma vez.
settings-signature-ai-undo = Desfazer
settings-signature-ai-undo-tip = Voltar à assinatura de antes da ajuda na escrita mudá-la
settings-signature-html-only = Esta assinatura tem HTML que o editor de texto não consegue manter. Edite em HTML.
settings-signature-edit-html = Editar em HTML
settings-signature-empty = Esta assinatura está vazia.
settings-signature-placeholder = Escreva sua assinatura…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Imagem
settings-signature-picture-detail = Um logo ou uma foto: PNG, JPEG, GIF ou WebP. Ela vai dentro de cada mensagem, não como anexo. Ela entra onde está o cursor: arraste para mover e clique para mudar o tamanho.
settings-signature-picture-add = Adicionar imagem…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Adicionando…
# The Open dialog's button.
settings-signature-picture-prompt = Escolher
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Não foi possível ler o arquivo.
settings-signature-picture-too-large = Esse arquivo tem mais de 10 MB. Escolha um menor.
settings-signature-picture-not-picture = O Nimbra não pode usar esse arquivo. Escolha uma imagem PNG, JPEG, GIF ou WebP.
settings-signature-picture-too-detailed = Essa imagem é detalhada demais para uma assinatura. Um logo mais simples funciona melhor.
settings-signature-picture-not-saved = Não foi possível salvar a imagem neste { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Excluir “{ $name }”?
settings-signature-delete-shared = Ela é compartilhada, então todas as contas a perdem. Mensagens já enviadas e rascunhos a mantêm como está.
settings-signature-delete-detail = Novas mensagens não poderão mais usá-la. Mensagens já enviadas e rascunhos a mantêm como está.
settings-signature-delete-confirm = Excluir

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Teclas como
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] { $n } alterado em relação ao { $preset }
       *[other] { $n } alterados em relação ao { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Redefinir todos os atalhos?
settings-shortcuts-reset-confirm = Redefinir
settings-shortcuts-reset-own =
    { $n ->
        [one] O atalho que você alterou volta às teclas originais.
       *[other] Os { $n } atalhos que você alterou voltam às teclas originais.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] O atalho que você alterou volta às teclas do { $preset }.
       *[other] Os { $n } atalhos que você alterou voltam às teclas do { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Usar os atalhos do { $preset }?
settings-shortcuts-preset-confirm = Usar os do { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] O atalho que você alterou também recebe as teclas do { $preset }.
       *[other] Os { $n } atalhos que você alterou também recebem as teclas do { $preset }.
    }

# Settings › Notifications

settings-notify = Notificar novos e-mails
settings-mute-new-mail = Silenciar notificações de novos e-mails
settings-mute-spaces = Silenciar espaços
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Desativadas para o Nimbra em { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Enviar teste
settings-notification-testing = Aguardando o sistema…
settings-notification-failed = Não foi possível enviar uma notificação. Verifique os ajustes do sistema.
settings-guide-ask = Permitir alertas de novos e-mails
settings-guide-ask-detail = Seu { -device } vai perguntar se o Nimbra pode enviar notificações.
settings-guide-allow = Pedir permissão
settings-guide-prompt = Aguardando a permissão
settings-guide-prompt-detail = Escolha “Permitir” na solicitação do { -os }.
settings-guide-checking = Verificando os ajustes de notificação…
settings-guide-bundle = Abra o Nimbra.app para configurar as notificações.
settings-guide-unavailable = Não foi possível acessar os ajustes de notificação
settings-guide-manual = Abra Ajustes do Sistema › Notificações › Nimbra e depois volte aqui.
settings-guide-blocked = As notificações do Nimbra estão desativadas neste { -device }
settings-guide-still-blocked = As notificações ainda estão desativadas em Ajustes do Sistema
settings-guide-still-quiet = As faixas ainda estão desativadas em Ajustes do Sistema
settings-guide-allow-detail = Em Ajustes do Sistema › Notificações › Nimbra, ative “Permitir Notificações”. Volte aqui para testar.
settings-guide-quiet = As faixas estão desativadas
settings-guide-banner-detail = Em Ajustes do Sistema › Notificações › Nimbra, escolha “Faixas” ou “Alertas”. Volte aqui para testar.
settings-guide-open = Abrir Ajustes do Sistema
settings-guide-check = Verificar de novo
settings-guide-ready = As notificações estão permitidas
settings-guide-sample = Esta é uma notificação de teste do Nimbra.
settings-guide-test-detail = Envie uma faixa de teste sem usar nenhum dos seus e-mails.
settings-guide-confirm = Você viu a faixa de teste?
settings-guide-seen = Sim, eu vi
settings-guide-not-seen = Não
settings-guide-done = As notificações estão funcionando
settings-guide-missing = Verifique o Foco e as faixas
settings-guide-focus = Na Central de Controle, verifique se um Foco está silenciando o Nimbra. Em Ajustes do Sistema › Notificações › Nimbra, escolha “Faixas” ou “Alertas”. Depois tente de novo.
settings-notify-about = Notificar sobre
settings-notify-inbox = Caixa de Entrada
settings-notify-all-folders = Todas as pastas
settings-notify-all-folders-detail = Também suas pastas e marcadores. Nunca Spam, Lixeira ou Enviados.
settings-sound = Tocar um som
settings-sound-hear = Ouvir
settings-notification-pictures = Mostrar fotos dos remetentes
settings-notification-buttons = Botões das notificações
settings-badge = Indicador no ícone do app
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Mostrar não lidas na barra de menus
settings-menu-bar-count-off = Ative Mostrar o Nimbra na barra de menus, em Geral, para usar.
settings-badge-counts = Contagem do indicador
settings-badge-spaces = Espaços no indicador

# Settings › Privacy & Security

settings-mail-here = E-mails neste { -device }
settings-keep-mail = Manter e-mails neste { -device } por
settings-keep-mail-every = Para todas as contas. Uma conta pode ter sua própria escolha na página dela, em Contas.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } semana
       *[other] { $n } semanas
    }
settings-keep-months =
    { $n ->
        [one] { $n } mês
       *[other] { $n } meses
    }
settings-keep-years =
    { $n ->
        [one] { $n } ano
       *[other] { $n } anos
    }
settings-keep-everything = Tudo
settings-clear = Limpar e-mails guardados neste { -device }
settings-clear-detail = Seus e-mails continuam no servidor e são baixados de novo quando necessário.
settings-clear-detail-contacts = Seus e-mails continuam no servidor e são baixados de novo quando necessário. O que o Nimbra guarda dos Contatos da Apple também é excluído, e os Contatos da Apple são desativados.
settings-clear-button = Limpar
# Privacy's Clear: every account's mail.
settings-clear-all-button = Limpar tudo
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Clique de novo para limpar
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Usado neste { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } em 1 conta
       *[other] { $messages } em { $accounts } contas
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } mensagem
       *[other] { $count } mensagens
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Esta conta · { $size }
settings-storage-other-accounts = Outras contas · { $size }
settings-storage-other-apps = Outros apps · { $size }
settings-storage-free = Livre · { $free } de { $total }
settings-usage-counts = Contagem de uso anônima
settings-usage-counts-detail = Cada abertura envia uma contagem com as versões do app e do { -os }: sem ID, sem endereço, nada sobre seus e-mails. Assim sabemos quantas pessoas usam o Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Criptografado no disco
settings-fact-encrypted-detail =
    { $os ->
        [macos] Os e-mails neste { -device } são protegidos com uma chave guardada só nas suas Chaves.
        [windows] Os e-mails neste { -device } são protegidos com uma chave guardada só no Gerenciador de Credenciais do Windows.
       *[linux] Os e-mails neste { -device } são protegidos com uma chave guardada só no seu chaveiro de login.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Logins nas Chaves
        [windows] Logins no Gerenciador de Credenciais
       *[linux] Logins no chaveiro
    }
settings-fact-sign-ins-detail = Senhas e logins nunca são gravados em um arquivo.
settings-fact-scopes = Só o necessário
settings-fact-scopes-detail = O Nimbra pede para ler, organizar e enviar. Excluir para sempre pede uma vez.
settings-fact-safe = E-mails exibidos com segurança
settings-fact-safe-detail = Scripts nunca rodam e links abrem no seu navegador. Imagens remotas, que podem avisar aos remetentes que você abriu o e-mail deles, ficam a seu critério em Ajustes › Leitura.
settings-shortcuts-how = Clique em um atalho para alterá-lo. Esc cancela.
settings-shortcuts-search-clear = Limpar
settings-shortcuts-no-match = Nenhum atalho encontrado
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nada se chama “{ $query }”. Tente outra palavra.
settings-shortcuts-reset-all = Redefinir todos os atalhos
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Digite um atalho
settings-shortcuts-no-key = Sem tecla
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Redefinir
settings-shortcuts-replace = Substituir
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } e { $two }
settings-shortcuts-more = { $one }, { $two } e mais { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = As teclas dele ({ $key }) agora são usadas por { $names }. Recuperá-las?
settings-shortcuts-replace-question = { $key } é usado por { $names }. Substituir?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Use uma tecla com ⌘ ou ⌃ aqui, para que ela nunca digite na sua mensagem.
       *[other] Use uma tecla com Ctrl aqui, para que ela nunca digite na sua mensagem.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } é { $name }, que não pode ser alterado.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versão { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versão { $version } · { $status }
settings-about-restart = Reiniciar para atualizar
settings-about-update-now = Atualizar agora
settings-about-updating = Atualizando…
settings-about-check = Verificar atualizações
settings-about-checking = Verificando…
settings-about-website = Visitar o site
# Opens the newsletter question again.
settings-about-news = Receber novidades do Nimbra
settings-about-privacy = Privacidade
settings-about-terms = Termos

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = A foto no cartão da pessoa nos seus contatos. Lida neste { -device } e nunca enviada a lugar nenhum.
settings-source-business = Logos de empresas
settings-source-business-detail = O logo da própria empresa, só em e-mails comprovadamente vindos dela.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = A imagem que as pessoas definem no Gravatar. O Gravatar recebe um hash do endereço delas, que pode ser associado a ele, e o seu endereço IP.
settings-source-website = Ícones de sites
settings-source-website-detail = O ícone do site da empresa do remetente. Esse site vê o seu endereço IP.
settings-source-google = Ícones do Google
settings-source-google-detail = O mesmo ícone, como o Google o guarda, para sites que bloqueiam apps. O Google vê o domínio do remetente e o seu endereço IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Imagem
settings-signature-image-alt = Imagem: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Editar conta
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nome
settings-account-nickname-detail = Mostrado na barra lateral no lugar do endereço. Nunca é enviado.
settings-account-color = Cor
settings-account-color-detail = Colore o que está selecionado na barra lateral enquanto esta conta aparece.
settings-account-avatar-color = Cor do avatar
settings-account-avatar-color-detail = Atrás das suas iniciais onde não houver foto, também nos seus e-mails.
settings-mailbox-behaviors = Comportamento das caixas
settings-mailbox-behavior = Comportamento da caixa
settings-mailbox-archive = Arquivo
settings-mailbox-trash = Lixeira
settings-mailbox-spam = Spam
settings-mailbox-sent = Enviados
settings-mailbox-drafts = Rascunhos
settings-mailbox-server = Padrão do servidor
settings-mailbox-default = { $name } (padrão)
settings-mailbox-all-mail = Todos os e-mails
settings-mailbox-gmail-detail = Arquivar também pode adicionar um marcador. O Gmail mantém sua própria Lixeira, Spam, Enviados e Rascunhos.
settings-mailbox-missing = A pasta escolhida não está mais no servidor, então o padrão é usado.
settings-mailbox-emptied = Esvaziar apaga para sempre tudo nesta pasta.
settings-mailbox-trash-title = Usar “{ $folder }” como Lixeira?
settings-mailbox-spam-title = Usar “{ $folder }” como Spam?
settings-mailbox-use-trash = Usar como Lixeira
settings-mailbox-use-spam = Usar como Spam
# The group title above signing in again.
settings-account-sign-in = Login
settings-account-change-servers = Alterar servidores
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Entrada { $incoming }, saída { $outgoing }. Altere-os ou a senha: o Nimbra os verifica antes de salvar.
settings-account-token-detail = Entra com um token de API do Fastmail. Crie um novo se o antigo parou de funcionar.
settings-account-password-detail = Entra com a senha ou uma chave de API.
settings-account-sign-in-microsoft = Entra com a Microsoft, no seu navegador.
settings-account-sign-in-google = Entra com o Google, no seu navegador.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Caixas de correio compartilhadas
settings-account-shared-detail = Caixas de correio às quais você tem Acesso Total no Microsoft 365, como support@. Elas aparecem em Compartilhadas na barra lateral.
settings-account-shared-add = Adicionar
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Verificando…
settings-account-shared-remove = Remover caixa de correio compartilhada
# The group title above the account's mail on this device.
settings-account-storage = Armazenamento
settings-account-storage-here = Neste { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, desde { $date }
settings-account-storage-nothing = Nada guardado ainda
settings-account-clear = Limpar os e-mails desta conta
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Libera cerca de { $size }. Os e-mails continuam no servidor e são baixados de novo quando necessário. A conta continua conectada.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Carregando…
settings-assistants-on = Deixar assistentes usarem o Nimbra
settings-assistants-on-detail = Claude, Cursor e outros apps compatíveis com MCP podem acessar as contas que você permitir abaixo. Nada é compartilhado até você escolher o nível de uma conta.
settings-assistants-accounts = Contas
settings-assistants-live = Usando o Nimbra agora
settings-assistants-off = Desativado
settings-assistants-read = Ler
settings-assistants-triage = Organizar
settings-assistants-drafts = Rascunhos
settings-assistants-send = Enviar
settings-assistants-off-detail = Assistentes não veem esta conta.
settings-assistants-read-detail = Assistentes podem buscar e ler os e-mails e anexos dela.
settings-assistants-triage-detail = Também arquivar, mover para a lixeira, marcar com estrela ou marcador e marcar e-mails como lidos ou não lidos.
settings-assistants-drafts-detail = Também escrever rascunhos. Eles só são salvos em Rascunhos.
settings-assistants-send-detail = Também pedir para enviar um rascunho. O Nimbra mostra cada mensagem a você, e só o seu sim a envia.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Arquivos neste { -device }
settings-assistants-files-label = Anexar a rascunhos
settings-assistants-files-none = Nada
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Escolher pasta…
settings-assistants-files-any = Qualquer arquivo
settings-assistants-files-none-detail = Assistentes só podem anexar arquivos dos seus e-mails e arquivos de texto que eles mesmos escrevem.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Arquivos em { $folder } e nas pastas dentro dela.
settings-assistants-files-any-detail = Qualquer arquivo que você consiga abrir, exceto arquivos ocultos e o que o sistema e os apps guardam para si.
settings-assistants-files-any-warning = Um assistente pode anexar qualquer arquivo seu a um rascunho, inclusive quando um e-mail pede isso a ele. Confira cada arquivo antes de enviar.
# The button of the system's folder picker.
settings-assistants-files-choose = Permitir
settings-assistants-connect-title = Conectar um assistente
settings-assistants-claude-code = Execute isto uma vez em um terminal para adicionar o Nimbra ao Claude Code.
settings-assistants-copy = Copiar
settings-assistants-copied = Copiado. Cole onde o assistente pedir.
settings-assistants-connect = Conectar
settings-assistants-disconnect = Desconectar
settings-assistants-connected = { $name } está conectado ao Nimbra.
settings-assistants-not-connected = Adiciona o Nimbra às configurações de { $name }.
settings-assistants-not-installed = { $name } ainda não está configurado neste computador.
settings-assistants-restart-app = Conectado. Reinicie o app para ver o Nimbra nele.
settings-assistants-removed = Desconectado.
settings-assistants-status-connected = Conectado
settings-assistants-status-ready = Não conectado
settings-assistants-status-missing = Não instalado
settings-assistants-other = Outro app
settings-assistants-other-detail = Para qualquer app que rode um servidor MCP local, informe este comando.
settings-assistants-clients = Assistentes que você respondeu
settings-assistants-allowed = Permitido
settings-assistants-refused = Não permitido
settings-assistants-forget = Esquecer
settings-assistants-activity = Atividade recente
settings-assistants-activity-all = Toda a atividade
settings-assistants-clear = Limpar atividade
settings-assistants-clear-detail = Remove o registro do que os assistentes fizeram. Não desfaz nada do que eles fizeram.
settings-assistants-clear-button = Limpar
settings-assistants-clear-armed = Clique de novo para limpar
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } consultou suas contas
settings-assistants-did-mailboxes = { $name } listou caixas de correio
settings-assistants-did-list = { $name } listou conversas
settings-assistants-did-search = { $name } pesquisou seus e-mails
settings-assistants-did-read = { $name } leu uma conversa
settings-assistants-did-open = { $name } viu o que você tem aberto
settings-assistants-did-attachments = { $name } consultou anexos
settings-assistants-did-change = { $name } organizou conversas
settings-assistants-did-draft = { $name } escreveu um rascunho
settings-assistants-did-edit-draft = { $name } editou um rascunho
settings-assistants-did-delete-draft = { $name } excluiu um rascunho
settings-assistants-did-send = { $name } pediu para enviar um rascunho
settings-assistants-no-activity = Nada ainda.
settings-assistants-was-refused = Recusado
settings-assistants-failed = Falhou
settings-assistants-facts = Privacidade e segurança
settings-assistants-fact-provider-title = Seus e-mails vão para o provedor do assistente
settings-assistants-fact-provider = Os e-mails que um assistente lê seguem os termos desse provedor. O Nimbra nunca treina com seus e-mails.
settings-assistants-fact-send-title = Você aprova cada mensagem
settings-assistants-fact-send = Nada é enviado sem o seu sim no Nimbra, e você ainda pode desfazer por alguns segundos depois.
settings-assistants-fact-never-title = Algumas coisas ficam fora de alcance
settings-assistants-fact-never = Assistentes nunca podem excluir e-mails para sempre, alterar filtros ou ajustes, nem ver seus logins.
settings-assistants-fact-injection-title = E-mails podem trazer instruções
settings-assistants-fact-injection = Um e-mail pode tentar dar instruções a um assistente. Dê a cada conta só o nível de que ela precisa.
settings-sidebar = Barra lateral
settings-sidebar-inbox-stays = Com uma conta só, este é o caminho para a sua Caixa de Entrada, então ela fica.
settings-sidebar-hidden-row = Mostrar uma linha para as caixas ocultas
settings-sidebar-hidden-row-detail = Termina uma seção com “4 ocultas”, para mostrá-las por um momento. Desativado, ative-as de novo aqui.
settings-smime = S/MIME
settings-smime-certificate = Certificado
settings-smime-certificate-detail = Assine seus e-mails e leia os e-mails criptografados para você. Importe seu certificado como arquivo .p12 ou .pfx.
settings-smime-import = Importar…
settings-smime-import-prompt = Importar
settings-smime-import-button = Importar
settings-smime-cancel = Cancelar
settings-smime-password = Senha de { $file }
settings-smime-password-detail = A senha com que o arquivo foi exportado. O Nimbra guarda o certificado no { -secrets }, nunca o arquivo nem a senha dele.
settings-smime-password-placeholder = Senha
settings-smime-issued = Emitido por { $issuer }, válido até { $date }
settings-smime-remove = Remover
settings-smime-remove-ask = Remover o certificado de { $address }?
settings-smime-remove-detail = Os e-mails criptografados para ele não vão abrir neste { -device } até você importá-lo de novo.
settings-smime-sign = Assinar novas mensagens
settings-smime-sign-detail = Os destinatários podem ver que a mensagem é sua e não foi alterada.
settings-smime-encrypt = Criptografar novas mensagens
settings-smime-encrypt-detail = Só destinatários com certificado podem lê-las. O Nimbra tem o certificado de um destinatário assim que ele envia a você um e-mail assinado.
settings-smime-unreadable = Não foi possível ler esse arquivo.
settings-smime-wrong-password = Essa senha não abre o arquivo.
settings-smime-no-key = O arquivo tem um certificado, mas não tem chave privada. Exporte-o de novo com a chave.
settings-smime-not-for-mail = Este certificado não serve para assinar nem criptografar e-mails.
settings-smime-not-for-address = Este certificado é de um endereço que não é o desta conta.
settings-smime-expired = Este certificado expirou.
settings-smime-keychain = Não foi possível salvar o certificado no { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Chave
settings-openpgp-key-detail = Assine seus e-mails e leia os e-mails criptografados para você. Crie uma chave ou importe a sua como arquivo .asc, .gpg ou .key.
settings-openpgp-create = Criar chave
settings-openpgp-creating = Criando…
settings-openpgp-import = Importar…
settings-openpgp-import-prompt = Importar
settings-openpgp-import-button = Importar
settings-openpgp-cancel = Cancelar
settings-openpgp-passphrase = Frase secreta de { $file }
settings-openpgp-passphrase-detail = Esta chave é protegida por uma frase secreta. O Nimbra pede a frase uma vez e guarda a chave no { -secrets }, nunca o arquivo nem a frase secreta dele.
settings-openpgp-passphrase-placeholder = Frase secreta
settings-openpgp-fingerprint = Impressão digital { $fingerprint }
settings-openpgp-details = { $algorithm }, criada em { $created }
settings-openpgp-details-expires = { $algorithm }, criada em { $created }, expira em { $expires }
settings-openpgp-public = Chave pública
settings-openpgp-public-detail = Compartilhe-a para que as pessoas possam enviar e-mails criptografados para você e verificar sua assinatura.
settings-openpgp-export = Exportar…
settings-openpgp-backup = Fazer backup da chave secreta
settings-openpgp-backup-detail = Quem tiver este arquivo pode ler os e-mails criptografados para você e assinar como você. Guarde-o em um lugar seguro.
settings-openpgp-backup-button = Fazer backup…
settings-openpgp-backup-passphrase = Frase secreta do backup
settings-openpgp-backup-passphrase-detail = Protege o arquivo. Você vai precisar dela para importar a chave de novo. Deixe em branco para salvar a chave sem frase secreta.
settings-openpgp-backup-file = secreta
settings-openpgp-save = Salvar…
settings-openpgp-saved = { $name } salvo.
settings-openpgp-not-saved = Não foi possível salvar o arquivo: { $error }
settings-openpgp-remove = Remover
settings-openpgp-remove-ask = Remover a chave OpenPGP de { $address }?
settings-openpgp-remove-detail = Os e-mails criptografados para ela não vão abrir neste { -device } até você importá-la de novo. Faça um backup antes se esta for a única cópia.
settings-openpgp-scheme = Novos e-mails usam
settings-openpgp-scheme-detail = Esta conta tem um certificado S/MIME e uma chave OpenPGP. Escolha com qual as novas mensagens são assinadas e criptografadas.
settings-openpgp-sign = Assinar novas mensagens com OpenPGP
settings-openpgp-sign-detail = Os destinatários podem ver que a mensagem é sua e não foi alterada.
settings-openpgp-encrypt = Criptografar novas mensagens com OpenPGP
settings-openpgp-encrypt-detail = Só podem lê-las os destinatários cuja chave OpenPGP o Nimbra tem.
settings-openpgp-unreadable = Esse arquivo não é uma chave OpenPGP.
settings-openpgp-wrong-passphrase = Essa frase secreta não desbloqueia a chave.
settings-openpgp-no-secret = Essa é uma chave pública. Importe a chave secreta para assinar e ler e-mails criptografados.
settings-openpgp-not-for-address = Esta chave é de um endereço que não é o desta conta.
settings-openpgp-unusable = Esta chave expirou, foi revogada ou não pode ser usada.
settings-openpgp-keychain = Não foi possível salvar a chave no { -secrets }.
settings-openpgp-not-created = Não foi possível criar a chave: { $error }
settings-openpgp-people = Chaves OpenPGP de outras pessoas
settings-openpgp-people-detail = As chaves com que o Nimbra criptografa e-mails para outras pessoas e verifica as assinaturas delas.
settings-openpgp-people-import-title = Importar uma chave pública
settings-openpgp-people-empty = Nenhuma chave ainda
settings-openpgp-people-empty-detail = O Nimbra adiciona uma quando você a importa, a encontra ao escrever ou a adiciona a partir de uma mensagem.
settings-openpgp-people-added =
    { $count ->
        [one] { $count } chave adicionada.
       *[other] { $count } chaves adicionadas.
    }
settings-openpgp-origin-imported = Importada
settings-openpgp-origin-autocrypt = Dos e-mails da pessoa
settings-openpgp-origin-wkd = Do domínio da pessoa
settings-openpgp-origin-keyserver = Do keys.openpgp.org
settings-openpgp-origin-attached = Anexada a uma mensagem
settings-openpgp-origin-manual = Adicionada por você
settings-openpgp-trust-unverified = Não verificada
settings-openpgp-trust-verified = Verificada
settings-openpgp-trust-changed = Alterada
settings-openpgp-verify = Verificar…
settings-openpgp-verify-ask = Compare esta impressão digital com { $address }
settings-openpgp-verify-detail = Peça que a pessoa leia a dela para você, pessoalmente ou em uma ligação. Marque como verificada só se todos os grupos forem iguais.
settings-openpgp-mark-verified = Marcar como verificada
settings-openpgp-remove-key-ask = Remover a chave de { $address }?
settings-openpgp-remove-key-detail = Os e-mails para { $address } não podem ser criptografados até o Nimbra ter de novo uma chave para esse endereço.
settings-attachment-reminder = Lembrete de anexo
settings-attachment-reminder-detail = Antes de enviar, pergunta quando a mensagem menciona um anexo mas não tem nenhum.
settings-compose-in-window = Abrir novas mensagens e respostas em uma nova janela
