# Settings › General

settings-language = Idioma
settings-language-detail = Menus, definições e avisos. Sistema usa o idioma definido no { -device }.
settings-language-system = Sistema

# The sections, in the sidebar and as each page's title.
settings-tab-general = Geral
settings-tab-accounts = Contas
settings-tab-appearance = Aspeto
settings-tab-reading = Leitura
settings-tab-composing = Escrita
settings-tab-notifications = Notificações
settings-tab-privacy = Privacidade e segurança
settings-tab-assistants = Assistentes MCP
settings-tab-shortcuts = Atalhos
settings-tab-about = Acerca
settings-tab-diagnostics = Diagnóstico
settings-sections-a11y = Secções das definições

settings-cancel = Cancelar

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Sem título
settings-address-name-placeholder = João Silva
settings-always-bcc-placeholder = arquivo@example.com
settings-alias-name-placeholder = Nome
settings-search = Pesquisar definições
settings-shortcuts-search = Pesquisar atalhos

# Settings search results.
settings-search-empty = Nenhuma definição corresponde

# Settings › Diagnostics

settings-diagnostics-detail = Um relatório sobre o estado do Nimbra, para ajudar com um problema como uma conta que não acaba de carregar. É criado neste computador e não sai daqui até ser enviado ou copiado. Endereços, palavras-passe e credenciais ficam ocultos, e não inclui nenhum e-mail.
settings-diagnostics-making = A criar o relatório…
settings-diagnostics-email = Enviar ao suporte
# { $address } is support's email address.
settings-diagnostics-emailed = Está aberta na janela principal uma mensagem para { $address }, com o relatório em anexo. Descreva o que aconteceu e envie-a.
settings-diagnostics-copy = Copiar
settings-diagnostics-copied = Copiado. Cole-o numa mensagem para { $address } ou num relatório no GitHub.
settings-diagnostics-log = Mostrar ficheiro de registo
settings-diagnostics-refresh = Atualizar
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Um relatório sobre o estado do Nimbra, para ajudar com um problema como uma conta que não acaba de carregar. É criado neste computador e não sai daqui até ser enviado ou copiado.
settings-diagnostics-private = Endereços, palavras-passe e credenciais ficam ocultos, e não inclui nenhum e-mail.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Relatório criado
settings-diagnostics-mailbox = Caixa apresentada
settings-diagnostics-state-sample = E-mails de exemplo
settings-diagnostics-state-signed-out = Sessão terminada
settings-diagnostics-state-signing-in = A iniciar sessão
settings-diagnostics-state-loading = A carregar
settings-diagnostics-state-loaded = Carregada
settings-diagnostics-state-failed = Falhou
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] À espera do servidor, 1 tentativa
       *[other] À espera do servidor, { $count } tentativas
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Ainda não há contas
settings-diagnostics-shown = Apresentada
settings-diagnostics-all-kept = Tudo guardado
settings-diagnostics-downloading = A transferir
settings-diagnostics-paused = Em pausa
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
settings-diagnostics-waiting = À espera de envio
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
settings-diagnostics-log-title = Registo
settings-diagnostics-lines =
    { $n ->
        [one] { $count } linha
       *[other] { $count } linhas
    }
settings-diagnostics-no-log = Não há registo neste sistema.
settings-diagnostics-log-empty = O registo está vazio.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Quebrar linhas
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Limpar registo
settings-diagnostics-clear-title = Limpar o registo?
settings-diagnostics-clear-detail = O registo do Nimbra neste computador é esvaziado e as novas linhas começam a partir de agora. Esta ação não pode ser anulada.
settings-diagnostics-clear-confirm = Limpar
settings-diagnostics-clear-failed = Não foi possível limpar o registo.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Remetentes bloqueados
settings-blocked-what = Os e-mails destes remetentes vão diretamente para a etiqueta Bloqueados, marcados como lidos, e nunca geram notificações.
settings-blocked-how = Para bloquear alguém, abra uma mensagem dessa pessoa e escolha Bloquear no menu ⋯ dessa mensagem.
settings-blocked-none = Ninguém está bloqueado
settings-blocked-unblock = Desbloquear
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Nenhum

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] O macOS não definiu o Nimbra como app de e-mail predefinida. Tente novamente daqui a pouco.
        [windows] O Windows não definiu o Nimbra como app de e-mail predefinida. Tente novamente daqui a pouco.
       *[linux] O sistema não definiu o Nimbra como app de e-mail predefinida. Tente novamente daqui a pouco.
    }

# The dialog before removing an account.
settings-sign-out = Terminar sessão
# { $email } is the account's address.
settings-sign-out-title = Terminar sessão em { $email }?
settings-sign-out-detail = O Nimbra termina a sessão e elimina o e-mail desta conta deste { -device }. O e-mail no servidor e as outras contas ficam como estão.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Desativar conta
settings-account-turn-on = Ativar conta
# The switch's tip when the account is the only one on.
settings-account-last-on = Pelo menos uma conta continua ativada

# Settings › General

settings-login = Abrir o Nimbra ao iniciar sessão
settings-check-every = Verificar novo e-mail
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Guardar anexos em
settings-save-downloads = Transferências
# The choice that picks a folder (before one is picked).
settings-save-other = Outra…
settings-save-ask = Perguntar sempre
# The button of the system's folder picker.
settings-save-choose = Escolher
# { $folder } is the folder's name.
settings-save-ask-detail = Pergunta para cada ficheiro, a começar em { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Mostrar o Nimbra na barra de menus
       *[other] Manter o Nimbra na área de notificação
    }
settings-tray-detail =
    { $os ->
        [macos] Abra o Nimbra, verifique o correio ou saia a partir do ícone na barra de menus.
       *[other] Ao fechar a janela, o Nimbra continua a funcionar na área de notificação, a verificar o correio e a avisá-lo. Saia a partir do menu do ícone.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = O seu ambiente de trabalho não tem área de notificação para manter o Nimbra, por isso fechar a janela fecha o Nimbra.
settings-auto-update = Atualizar automaticamente
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Procura uma nova versão em nimbra.me de poucas em poucas horas, descarrega-a em segundo plano e pede para reiniciar. A verificação não envia nada além do pedido.
        [windows] Procura uma nova versão nas versões do Nimbra no GitHub de poucas em poucas horas, descarrega-a em segundo plano e pede para reiniciar. A verificação não envia nada além do pedido.
       *[linux] Procura uma nova versão em nimbra.me de poucas em poucas horas e propõe-na. O sistema instala-a a partir da fonte de pacotes do Nimbra e depois basta reiniciar. A verificação não envia nada além do pedido.
    }
settings-mail-app = App de e-mail predefinida
settings-mail-app-make-default = Predefinir
settings-mail-app-windows = Abre as Definições do Windows, onde escolhe o Nimbra para e-mail.

# Settings › Accounts

settings-account-add = Adicionar conta
settings-no-account = Ainda não há contas
settings-drag-to-reorder = Arraste para reordenar
# Tooltips of an account's photo.
settings-account-choose-picture = Escolher uma imagem
settings-account-remove-picture = Remover imagem
settings-account-sign-in-again = Iniciar sessão novamente
settings-account-sign-in-again-tip = Iniciar sessão com uma nova palavra-passe ou chave de API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Novo token
settings-account-new-token-tip = Iniciar sessão com um novo token de API
settings-account-photo-sign-in-tip = Para mostrar a fotografia da Microsoft
settings-account-photo-microsoft = Mostrar a fotografia da Microsoft
settings-account-photo-microsoft-detail = Clique em Iniciar sessão novamente, acima, para que a Microsoft a partilhe. Até lá, pode escolher uma imagem própria.
settings-account-photo-google = Mostrar a fotografia da Google
settings-account-photo-google-detail = Autorize o perfil básico uma vez no navegador, com esta mesma conta.
settings-account-photo-allow = Autorizar
settings-account-photo-letter = Uma letra em vez da fotografia?
settings-account-photo-letter-detail = A Google dá esta imagem a todas as apps. A fotografia própria precisa da People API ativa no projeto Google Cloud do Nimbra.
settings-account-photo-check-again = Verificar novamente
settings-account-photo-none = A Google não tem fotografia para esta conta
settings-account-photo-none-detail = Se definiu uma, o administrador do Workspace pode estar a ocultá-la às apps.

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
settings-custom-start = Começar a partir de
settings-custom-start-detail = Copia as cores claras e escuras de um conjunto para as alterar a partir daí
settings-custom-start-pick = Escolher…
settings-custom-editing = A editar
settings-custom-editing-detail = Os temas claro e escuro têm cada um as suas cores
settings-custom-background = Fundo
settings-custom-text = Texto
settings-custom-sidebar = Barra lateral
settings-custom-sidebar-text = Texto da barra lateral
settings-custom-icons = Ícones da barra lateral
settings-custom-icons-detail = Pastas e etiquetas cada uma na sua cor, ou todas na cor do texto da barra lateral
settings-custom-icons-color = Multicolor
settings-custom-icons-plain = Uma cor
settings-custom-accent = Destaque
settings-custom-gradient-end = Fim do gradiente
settings-custom-alert = Eliminar e alertas
settings-custom-star = Estrelas e lembretes
settings-custom-done = Concluído
settings-custom-hex-detail = Uma cor hex, ou uma destas
settings-custom-low-contrast = Algum texto pode ser difícil de ler sobre o fundo
settings-custom-send = Enviar
settings-interface-size = Tamanho da interface
settings-interface-size-detail = Tudo nas janelas do Nimbra ({ -alt }{ -mod }+ e { -alt }{ -mod }−)
settings-follow-text-size = Seguir o tamanho do texto do sistema
settings-follow-text-size-detail = O tamanho da interface cresce com o tamanho do texto escolhido nas definições de acessibilidade do sistema
settings-text-size = Tamanho do texto do e-mail
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = O texto dos e-mails: { $size } ({ -mod }+ e { -mod }−)
settings-contrast = Contraste
settings-contrast-detail = Aumentado desenha o texto e os contornos com mais força. Sistema segue as definições de acessibilidade do sistema.
settings-contrast-system = Sistema
settings-contrast-increased = Aumentado
settings-scrollbars = Mostrar barras de deslocamento
settings-scrollbars-detail = Uma barra ao lado de cada lista e e-mail que se desloca, para ver onde está e arrastar.
settings-app-icon = Ícone da app
settings-inbox-type = Tipo de caixa de entrada
settings-inbox-default = Predefinido
settings-inbox-starred-first = Com estrela primeiro
settings-reading-pane = Painel de leitura
settings-pane-right = À direita da lista
settings-pane-no-split = Sem divisão
settings-density = Densidade
settings-density-default = Predefinida
settings-density-comfortable = Confortável
settings-density-compact = Compacta
settings-separation = Entre as mensagens
settings-separation-none = Nada
settings-separation-lines = Linhas
settings-separation-stripes = Riscas
settings-subject-own-line = Assunto numa linha própria
settings-subject-own-line-detail = Na lista de mensagens, o início do e-mail aparece por baixo do assunto.
settings-two-line-preview = Pré-visualização em duas linhas
settings-two-line-preview-detail = Por baixo do assunto, o início do e-mail ocupa duas linhas, na altura de uma.
settings-unread-stand-out = Destacar e-mails não lidos
settings-unread-stand-out-detail = E-mails não lidos a negrito, lidos mais discretos.
settings-account-colors = Cores das contas
settings-account-colors-detail = Numa lista de várias contas, como Todas as caixas de entrada, uma barra fina à esquerda de cada e-mail mostra a cor da sua conta.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol e lua
settings-inbox-zero-classic = Clássico
settings-row-buttons = Botões numa conversa, até quatro
settings-row-button-done = Marcar como concluído
settings-row-button-snooze = Adiar
settings-row-button-remind = Lembrar se não houver resposta
settings-row-button-read = Marcar como lido ou não lido
settings-row-button-star = Estrela
settings-row-button-trash = Mover para o lixo
settings-row-button-spam = Denunciar spam
settings-newest-first = Mensagem mais recente primeiro
settings-newest-first-detail = As conversas abrem com a mensagem mais recente no topo.
settings-conversations = Agrupar mensagens em conversas
settings-conversations-detail = As respostas ficam juntas numa linha. Desativado, a lista mostra cada e-mail em separado.
settings-pictures = Imagens de perfil

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Pequeno
settings-text-size-default = Predefinido
settings-text-size-medium = Médio
settings-text-size-large = Grande
settings-text-size-extra-large = Muito grande
settings-text-size-huge = Enorme
settings-text-size-largest = Máximo
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tamanho de texto: { $size }
settings-text-size-back-to-default = Repor predefinido

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automático
settings-app-icon-nimbra-light = Nimbra claro
settings-app-icon-nimbra-dark = Nimbra escuro
settings-app-icon-daybreak = Aurora
settings-app-icon-borealis = Boreal
settings-app-icon-ember = Brasa
settings-app-icon-tide = Maré
settings-app-icon-graphite = Grafite
settings-app-icon-paper = Papel
settings-app-icon-full-moon = Lua cheia
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Espetro
settings-app-icon-luxe = Luxo
settings-app-icon-blue-moon = Lua azul
settings-app-icon-lunar-tide = Maré lunar
settings-app-icon-starlight = Luz das estrelas
settings-app-icon-detail = Aparece { -dock }, mesmo com o Nimbra fechado.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Contactos
settings-apple-contacts = Contactos da Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Tentar novamente
settings-contacts-allow = Permitir acesso
settings-contacts-open-settings = Abrir Definições do Sistema
settings-encrypted-dns = DNS encriptado
settings-encrypted-dns-detail = As pesquisas de imagens vão para 1.1.1.1 através de HTTPS.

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
settings-original-detail = Prima ⇧V para alternar numa mensagem.
settings-images = Carregar imagens remotas
settings-images-detail = As imagens podem indicar aos remetentes que o e-mail foi aberto.
settings-images-from = Carregar sempre imagens de
settings-images-from-what = As imagens remotas destes remetentes carregam mesmo com as imagens desativadas, quando o e-mail prova que vem deles.
settings-images-from-how = Para adicionar um remetente ou um domínio, escolha «Sempre de» por baixo de «Carregar imagens» num dos e-mails deles.
settings-images-from-none = Ainda ninguém
settings-images-from-remove = Remover
settings-reader-images = Mostrar imagens na vista de leitura
settings-reader-images-detail = Desative para uma leitura mais limpa. Pode continuar a mostrar as imagens de um email.
settings-dark-emails = Escurecer e-mails no tema escuro
settings-dark-emails-detail = As imagens mantêm as cores.

# Settings › Composing

settings-undo-send = Anular envio
settings-undo-send-off = Desativado
settings-quote = Incluir o original nas respostas
settings-done-after-answer = Marcar como concluído após responder ou reencaminhar
settings-done-after-answer-detail = Depois de enviada, a conversa sai da caixa de entrada, como com Concluído.
settings-send-from = Enviar novas mensagens de
settings-send-from-detail = Usado em Todas as caixas de entrada e para ligações de outras apps. Numa só conta, usa-se o endereço dessa conta.

# Settings › Composing › Addresses

settings-addresses = Endereços
settings-addresses-no-account = Adicione uma conta para enviar a partir dos outros endereços dela.
settings-addresses-account = Conta
settings-addresses-account-gmail = Os endereços a partir dos quais esta conta pode enviar, tal como o Gmail os lista.
settings-addresses-account-jmap = Os endereços a partir dos quais esta conta pode enviar, tal como o servidor os lista, e os que adicionar.
settings-addresses-account-other = Outros endereços a partir dos quais esta conta envia. Uma resposta sai do endereço para o qual a mensagem foi enviada.
settings-addresses-name = O seu nome
settings-addresses-name-detail = O e-mail deste endereço sai com este nome, como em “João Silva <joao@silva.pt>”. Deixe em branco para enviar só o endereço.
settings-always-bcc = Bcc sempre
settings-always-bcc-detail = Cada mensagem que esta conta envia, incluindo respostas e reencaminhamentos, segue para estes endereços como Bcc. Separe-os com vírgulas. Retire um de uma mensagem no campo Bcc.
# { $address } is where replies go.
settings-addresses-reply-to = As respostas vão para { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = Do Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = De { $server }
settings-addresses-gmail-default = As novas mensagens começam com este endereço, como no Gmail.
settings-addresses-remove = Remover endereço
settings-addresses-unaligned = O Gmail envia-o a partir dos próprios servidores, por isso alguns destinatários podem tratá-lo como spam. No Gmail, envie-o através do servidor SMTP próprio ou adicione o Gmail ao SPF e DKIM do domínio.
settings-addresses-add-gmail = Adicionar um endereço
settings-addresses-add-gmail-detail = Primeiro, o Gmail confirma que o endereço lhe pertence. O Nimbra deteta-o quando estiver pronto.
settings-addresses-open-gmail = Abrir definições do Gmail
settings-addresses-add = Adicionar
# Under the card of addresses.
settings-addresses-caption-gmail = Estes endereços vêm de Enviar e-mail como, no Gmail, e mantêm-se sincronizados. O Gmail só envia a partir de um endereço depois de confirmado lá.
settings-addresses-caption-jmap = Primeiro, adicione o endereço como identidade nas definições do fornecedor. O Nimbra deteta-o quando estiver pronto e só envia a partir de um endereço escrito quando uma identidade o abrange.
settings-addresses-caption-other = Primeiro, configure o endereço no fornecedor de e-mail. O Nimbra envia a partir dele através do servidor desta conta, e um servidor que não o conheça pode recusar a mensagem ou enviá-la a partir do endereço da própria conta.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Isso não é um endereço de e-mail.
settings-addresses-own-address = Esse é o endereço da própria conta.
settings-addresses-already-there = Esse endereço já existe.

# Settings › Composing › Signatures

settings-signatures = Assinaturas
settings-signatures-by-address = Assinaturas por endereço
settings-signature-gmail-own = O Gmail tem uma assinatura para este endereço. Use-a como predefinida da conta.
settings-signature-use-gmail = Usar a do Gmail
settings-signature-use-gmail-tip = Adiciona a assinatura que o Gmail tem para este endereço
settings-signature-account-default = Predefinida da conta
settings-signature-none = Sem assinatura
settings-signatures-no-account = Adicione uma conta para lhe dar assinaturas.
settings-signatures-account = Cada conta tem as suas assinaturas, e as partilhadas com todas.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Uma conta pode ter { $n } assinaturas.
settings-signature-new = Nova assinatura
settings-signature-sent-with = Enviado com o Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Predefinida
settings-signature-make-default = Predefinir
settings-signature-none-detail-empty = As mensagens desta conta não têm assinatura. Crie uma com Nova assinatura.
settings-signature-none-detail = As mensagens desta conta começam sem assinatura. Escolha uma no editor sempre que quiser.
settings-signature-shared = Usar em todas as contas
settings-signature-shared-detail = A mesma assinatura em todas as contas. Uma alteração aqui aparece em todas.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nome
settings-signature-delete = Eliminar assinatura
# The editor's three forms.
settings-signature-text = Texto
settings-signature-html = HTML
settings-signature-preview = Pré-visualização
settings-signature-mode-a11y = Formato da assinatura
settings-signature-text-hint = Formatada como uma mensagem: { -mod }B, { -mod }I, { -mod }U e { -mod }K para ligações.
settings-signature-html-hint = Scripts, formulários e ligações inseguras são removidos ao guardar.
settings-signature-preview-hint = As imagens ficam guardadas neste { -device }.
settings-signature-refresh-images = Atualizar imagens
settings-signature-ai-tip = Criar com a ajuda na escrita
settings-signature-ai-placeholder = Descreva a sua assinatura: nome, cargo, telefone, ligações…
settings-signature-ai-change = Peça uma alteração: mais pequena, uma ligação, duas colunas…
settings-signature-ai-hint = Diga o que deve ter: o seu nome, cargo, empresa, telefone, site e cores. Para um logótipo, indique o endereço https:// dele. Cada resposta substitui a assinatura, e Desfazer repõe a anterior.
settings-signature-ai-go = Criar
settings-signature-ai-stop = Parar
settings-signature-ai-writing = A escrever a sua assinatura…
settings-signature-ai-notice = Isto envia o que pede, e a assinatura que tem, para { $provider }, segundo os termos dele. Só lhe será perguntado uma vez.
settings-signature-ai-undo = Desfazer
settings-signature-ai-undo-tip = Voltar à assinatura de antes de a ajuda na escrita a alterar
settings-signature-html-only = Esta assinatura tem HTML que o editor de texto não consegue manter. Edite-a em HTML.
settings-signature-edit-html = Editar em HTML
settings-signature-empty = Esta assinatura está vazia.
settings-signature-placeholder = Escreva a assinatura…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Imagem
settings-signature-picture-detail = Um logótipo ou uma fotografia: PNG, JPEG, GIF ou WebP. Vai dentro de cada mensagem, não como anexo. Entra onde está o cursor: arraste para mover e clique para mudar o tamanho.
settings-signature-picture-add = Adicionar imagem…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = A adicionar…
# The Open dialog's button.
settings-signature-picture-prompt = Escolher
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Não foi possível ler o ficheiro.
settings-signature-picture-too-large = Esse ficheiro tem mais de 10 MB. Escolha um mais pequeno.
settings-signature-picture-not-picture = O Nimbra não pode usar esse ficheiro. Escolha uma imagem PNG, JPEG, GIF ou WebP.
settings-signature-picture-too-detailed = Essa imagem é demasiado detalhada para uma assinatura. Um logótipo mais simples funciona melhor.
settings-signature-picture-not-saved = Não foi possível guardar a imagem neste { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Eliminar “{ $name }”?
settings-signature-delete-shared = É partilhada, por isso todas as contas a perdem. As mensagens já enviadas e os rascunhos mantêm-na como está.
settings-signature-delete-detail = As novas mensagens deixam de a poder usar. As mensagens já enviadas e os rascunhos mantêm-na como está.
settings-signature-delete-confirm = Eliminar

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Teclas como
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Um alterado face ao { $preset }
       *[other] { $n } alterados face ao { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Repor todos os atalhos?
settings-shortcuts-reset-confirm = Repor
settings-shortcuts-reset-own =
    { $n ->
        [one] O atalho alterado volta às teclas originais.
       *[other] Os { $n } atalhos alterados voltam às teclas originais.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] O atalho alterado volta às teclas do { $preset }.
       *[other] Os { $n } atalhos alterados voltam às teclas do { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Usar os atalhos do { $preset }?
settings-shortcuts-preset-confirm = Usar os do { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] O atalho alterado também passa a usar as teclas do { $preset }.
       *[other] Os { $n } atalhos alterados também passam a usar as teclas do { $preset }.
    }

# Settings › Notifications

settings-notify = Notificar novo e-mail
settings-mute-new-mail = Silenciar notificações de novas mensagens
settings-mute-spaces = Silenciar espaços
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Desativadas para o Nimbra em { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Enviar teste
settings-notification-testing = A aguardar o sistema…
settings-notification-failed = Não foi possível enviar uma notificação. Verifique as definições do sistema.
settings-guide-ask = Permitir alertas de novo e-mail
settings-guide-ask-detail = O seu { -device } vai perguntar se o Nimbra pode enviar notificações.
settings-guide-allow = Pedir autorização
settings-guide-prompt = A aguardar a autorização
settings-guide-prompt-detail = Escolha “Permitir” no pedido do { -os }.
settings-guide-checking = A verificar as definições de notificação…
settings-guide-bundle = Abra o Nimbra.app para configurar as notificações.
settings-guide-unavailable = Não foi possível aceder às definições de notificação
settings-guide-manual = Abra Definições do Sistema › Notificações › Nimbra e depois volte aqui.
settings-guide-blocked = As notificações do Nimbra estão desativadas neste { -device }
settings-guide-still-blocked = As notificações continuam desativadas nas Definições do Sistema
settings-guide-still-quiet = As faixas continuam desativadas nas Definições do Sistema
settings-guide-allow-detail = Em Definições do Sistema › Notificações › Nimbra, ative “Permitir notificações”. Volte aqui para testar.
settings-guide-quiet = As faixas estão desativadas
settings-guide-banner-detail = Em Definições do Sistema › Notificações › Nimbra, escolha “Faixas” ou “Alertas”. Volte aqui para testar.
settings-guide-open = Abrir Definições do Sistema
settings-guide-check = Verificar novamente
settings-guide-ready = As notificações estão permitidas
settings-guide-sample = Esta é uma notificação de teste do Nimbra.
settings-guide-test-detail = Envie uma faixa de teste sem usar nenhum dos seus e-mails.
settings-guide-confirm = Viu a faixa de teste?
settings-guide-seen = Sim, vi
settings-guide-not-seen = Não
settings-guide-done = As notificações estão a funcionar
settings-guide-missing = Verifique o Foco e as faixas
settings-guide-focus = Na Central de controlo, verifique se um Foco está a silenciar o Nimbra. Em Definições do Sistema › Notificações › Nimbra, escolha “Faixas” ou “Alertas”. Depois tente novamente.
settings-notify-about = Notificar sobre
settings-notify-inbox = Caixa de entrada
settings-notify-all-folders = Todas as pastas
settings-notify-all-folders-detail = Também as pastas e etiquetas próprias. Nunca Spam, Lixo ou Enviados.
settings-sound = Reproduzir um som
settings-sound-hear = Ouvir
settings-notification-pictures = Mostrar imagens dos remetentes
settings-notification-buttons = Botões das notificações
settings-badge = Indicador no ícone da app
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Mostrar não lidas na barra de menus
settings-menu-bar-count-off = Ative Mostrar o Nimbra na barra de menus, em Geral, para usar.
settings-badge-counts = Contagem do indicador
settings-badge-spaces = Espaços no indicador

# Settings › Privacy & Security

settings-mail-here = E-mail neste { -device }
settings-keep-mail = Manter e-mail neste { -device } durante
settings-keep-mail-every = Para todas as contas. Uma conta pode ter a sua própria escolha na respetiva página, em Contas.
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
settings-clear = Limpar o e-mail guardado neste { -device }
settings-clear-detail = O e-mail fica no servidor e volta a ser descarregado quando for preciso.
settings-clear-detail-contacts = O e-mail fica no servidor e volta a ser descarregado quando for preciso. O que o Nimbra guarda dos Contactos da Apple também é eliminado, e os Contactos da Apple são desativados.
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
settings-storage-other-apps = Outras apps · { $size }
settings-storage-free = Livre · { $free } de { $total }
settings-usage-counts = Contagens de utilização anónimas
settings-usage-counts-detail = Cada abertura envia uma contagem com as versões da app e do { -os }: sem ID, sem endereço, nada sobre o e-mail. Diz-nos quantas pessoas usam o Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Encriptado no disco
settings-fact-encrypted-detail =
    { $os ->
        [macos] O e-mail neste { -device } está protegido com uma chave guardada apenas no Porta-chaves.
        [windows] O e-mail neste { -device } está protegido com uma chave guardada apenas no Gestor de Credenciais do Windows.
       *[linux] O e-mail neste { -device } está protegido com uma chave guardada apenas no porta-chaves de sessão.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Credenciais no Porta-chaves
        [windows] Credenciais no Gestor de Credenciais
       *[linux] Credenciais no porta-chaves
    }
settings-fact-sign-ins-detail = As palavras-passe e credenciais nunca são escritas num ficheiro.
settings-fact-scopes = Só o necessário
settings-fact-scopes-detail = O Nimbra pede para ler, organizar e enviar. Eliminar permanentemente pede uma vez.
settings-fact-safe = E-mail mostrado em segurança
settings-fact-safe-detail = Os scripts nunca são executados e as ligações abrem no navegador. As imagens remotas, que podem indicar aos remetentes que o e-mail foi aberto, ficam ao seu critério em Definições › Leitura.
settings-shortcuts-how = Clique num atalho para o alterar. Esc cancela.
settings-shortcuts-search-clear = Limpar
settings-shortcuts-no-match = Nenhum atalho corresponde
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nada se chama “{ $query }”. Experimente outra palavra.
settings-shortcuts-reset-all = Repor todos os atalhos
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Prima um atalho
settings-shortcuts-no-key = Sem tecla
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Repor
settings-shortcuts-replace = Substituir
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } e { $two }
settings-shortcuts-more = { $one }, { $two } e mais { $n }
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = As teclas originais ({ $key }) são agora usadas por { $names }. Recuperá-las?
settings-shortcuts-replace-question = { $key } é usado por { $names }. Substituir?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Use aqui uma tecla com ⌘ ou ⌃, para nunca escrever na mensagem.
       *[other] Use aqui uma tecla com Ctrl, para nunca escrever na mensagem.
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
settings-about-updating = A atualizar…
settings-about-check = Procurar atualizações
settings-about-checking = A verificar…
settings-about-website = Visitar o site
# Opens the newsletter question again.
settings-about-news = Receber novidades do Nimbra
settings-about-privacy = Privacidade
settings-about-terms = Termos

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = A fotografia no cartão de uma pessoa nos contactos. Lida neste { -device } e nunca enviada para lado nenhum.
settings-source-business = Logótipos de empresas
settings-source-business-detail = O logótipo da própria empresa, só em e-mails comprovadamente enviados por ela.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = A imagem que as pessoas definem no Gravatar. O Gravatar recebe um hash do endereço delas, que pode ser associado ao endereço, e o seu endereço IP.
settings-source-website = Ícones de sites
settings-source-website-detail = O ícone do site da empresa do remetente. Esse site vê o seu endereço IP.
settings-source-google = Ícones da Google
settings-source-google-detail = O mesmo ícone, tal como a Google o guarda, para sites que recusam apps. A Google vê o domínio do remetente e o seu endereço IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Imagem
settings-signature-image-alt = Imagem: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Editar conta
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nome
settings-account-nickname-detail = Mostrado na barra lateral em vez do endereço. Nunca é enviado.
settings-account-color = Cor
settings-account-color-detail = Dá cor ao que está selecionado na barra lateral enquanto esta conta é mostrada.
settings-account-avatar-color = Cor do avatar
settings-account-avatar-color-detail = Atrás das suas iniciais onde não houver fotografia, também nos seus e-mails.
settings-mailbox-behaviors = Comportamento das caixas
settings-mailbox-behavior = Comportamento da caixa
settings-mailbox-archive = Arquivo
settings-mailbox-trash = Lixo
settings-mailbox-spam = Spam
settings-mailbox-sent = Enviados
settings-mailbox-drafts = Rascunhos
settings-mailbox-server = Predefinição do servidor
settings-mailbox-default = { $name } (predefinição)
settings-mailbox-all-mail = Todo o correio
settings-mailbox-gmail-detail = Arquivar também pode adicionar uma etiqueta. O Gmail mantém o seu próprio Lixo, Spam, Enviados e Rascunhos.
settings-mailbox-missing = A pasta escolhida já não está no servidor, por isso é usada a predefinição.
settings-mailbox-emptied = Esvaziar elimina para sempre tudo nesta pasta.
settings-mailbox-trash-title = Usar “{ $folder }” como Lixo?
settings-mailbox-spam-title = Usar “{ $folder }” como Spam?
settings-mailbox-use-trash = Usar como Lixo
settings-mailbox-use-spam = Usar como Spam
# The group title above signing in again.
settings-account-sign-in = Início de sessão
settings-account-change-servers = Alterar servidores
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Entrada { $incoming }, saída { $outgoing }. Altere-os ou a palavra-passe: o Nimbra verifica-os antes de os guardar.
settings-account-token-detail = Inicia sessão com um token de API do Fastmail. Crie um novo se o antigo deixou de funcionar.
settings-account-password-detail = Inicia sessão com a palavra-passe ou uma chave de API.
settings-account-sign-in-microsoft = Inicia sessão com a Microsoft, no seu navegador.
settings-account-sign-in-google = Inicia sessão com a Google, no seu navegador.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Caixas de correio partilhadas
settings-account-shared-detail = Caixas de correio às quais tem Acesso Total no Microsoft 365, como support@. Aparecem em Partilhadas na barra lateral.
settings-account-shared-add = Adicionar
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = A verificar…
settings-account-shared-remove = Remover caixa de correio partilhada
# The group title above the account's mail on this device.
settings-account-storage = Armazenamento
settings-account-storage-here = Neste { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, desde { $date }
settings-account-storage-nothing = Ainda nada guardado
settings-account-clear = Limpar o e-mail desta conta
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Liberta cerca de { $size }. O e-mail fica no servidor e volta a ser descarregado quando for preciso. A conta continua com a sessão iniciada.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = A carregar…
settings-assistants-on = Permitir que assistentes usem o Nimbra
settings-assistants-on-detail = O Claude, o Cursor e outras apps compatíveis com MCP podem aceder às contas que permitir abaixo. Nada é partilhado até escolher o nível de uma conta.
settings-assistants-accounts = Contas
settings-assistants-live = A usar o Nimbra agora
settings-assistants-off = Desativado
settings-assistants-read = Ler
settings-assistants-triage = Organizar
settings-assistants-drafts = Rascunhos
settings-assistants-send = Enviar
settings-assistants-off-detail = Os assistentes não veem esta conta.
settings-assistants-read-detail = Os assistentes podem pesquisar e ler o e-mail e os anexos desta conta.
settings-assistants-triage-detail = Também arquivar, mover para o lixo, marcar com estrela, etiquetar e marcar o e-mail como lido ou não lido.
settings-assistants-drafts-detail = Também escrever rascunhos. Só são guardados em Rascunhos.
settings-assistants-send-detail = Também pedir para enviar um rascunho. O Nimbra mostra-lhe cada mensagem, e só o seu sim a envia.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Ficheiros neste { -device }
settings-assistants-files-label = Anexar a rascunhos
settings-assistants-files-none = Nada
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Escolher pasta…
settings-assistants-files-any = Qualquer ficheiro
settings-assistants-files-none-detail = Os assistentes só podem anexar ficheiros do seu e-mail e ficheiros de texto que eles próprios escrevem.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Ficheiros em { $folder } e nas pastas dentro dela.
settings-assistants-files-any-detail = Qualquer ficheiro que consiga abrir, exceto ficheiros ocultos e o que o sistema e as apps guardam para si.
settings-assistants-files-any-warning = Um assistente pode anexar qualquer ficheiro seu a um rascunho, mesmo quando um e-mail lho pede. Verifique cada ficheiro antes de enviar.
# The button of the system's folder picker.
settings-assistants-files-choose = Permitir
settings-assistants-connect-title = Ligar um assistente
settings-assistants-claude-code = Execute isto uma vez num terminal para adicionar o Nimbra ao Claude Code.
settings-assistants-copy = Copiar
settings-assistants-copied = Copiado. Cole-o onde o assistente o pedir.
settings-assistants-connect = Ligar
settings-assistants-disconnect = Desligar
settings-assistants-connected = { $name } está ligado ao Nimbra.
settings-assistants-not-connected = Adiciona o Nimbra às definições de { $name }.
settings-assistants-not-installed = { $name } ainda não está configurado neste computador.
settings-assistants-restart-app = Ligado. Reinicie a app para ver o Nimbra nela.
settings-assistants-removed = Desligado.
settings-assistants-status-connected = Ligado
settings-assistants-status-ready = Não ligado
settings-assistants-status-missing = Não instalado
settings-assistants-other = Outra app
settings-assistants-other-detail = Para qualquer app que execute um servidor MCP local, indique este comando.
settings-assistants-clients = Assistentes a que respondeu
settings-assistants-allowed = Permitido
settings-assistants-refused = Não permitido
settings-assistants-forget = Esquecer
settings-assistants-activity = Atividade recente
settings-assistants-activity-all = Toda a atividade
settings-assistants-clear = Limpar atividade
settings-assistants-clear-detail = Remove o registo do que os assistentes fizeram. Não desfaz nada do que fizeram.
settings-assistants-clear-button = Limpar
settings-assistants-clear-armed = Clique de novo para limpar
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } consultou as suas contas
settings-assistants-did-mailboxes = { $name } listou caixas de correio
settings-assistants-did-list = { $name } listou conversas
settings-assistants-did-search = { $name } pesquisou o seu e-mail
settings-assistants-did-read = { $name } leu uma conversa
settings-assistants-did-open = { $name } viu o que tem aberto
settings-assistants-did-attachments = { $name } consultou anexos
settings-assistants-did-change = { $name } organizou conversas
settings-assistants-did-draft = { $name } escreveu um rascunho
settings-assistants-did-edit-draft = { $name } editou um rascunho
settings-assistants-did-delete-draft = { $name } eliminou um rascunho
settings-assistants-did-send = { $name } pediu para enviar um rascunho
settings-assistants-no-activity = Ainda nada.
settings-assistants-was-refused = Recusado
settings-assistants-failed = Falhou
settings-assistants-facts = Privacidade e segurança
settings-assistants-fact-provider-title = O seu e-mail vai para o fornecedor do assistente
settings-assistants-fact-provider = O e-mail que um assistente lê é tratado segundo os termos desse fornecedor. O Nimbra nunca treina modelos com o seu e-mail.
settings-assistants-fact-send-title = Aprova cada mensagem
settings-assistants-fact-send = Nada é enviado sem o seu sim no Nimbra, e ainda pode desfazer durante alguns segundos depois.
settings-assistants-fact-never-title = Algumas coisas ficam fora de alcance
settings-assistants-fact-never = Os assistentes nunca podem eliminar e-mail permanentemente, alterar filtros ou definições, nem ver os seus inícios de sessão.
settings-assistants-fact-injection-title = O e-mail pode trazer instruções
settings-assistants-fact-injection = Um e-mail pode tentar dar instruções a um assistente. Dê a cada conta apenas o nível de que precisa.
settings-sidebar = Barra lateral
settings-sidebar-inbox-stays = Com uma só conta, este é o caminho para a sua caixa de entrada, por isso fica.
settings-sidebar-hidden-row = Mostrar uma linha para as caixas ocultas
settings-sidebar-hidden-row-detail = Termina uma secção com “4 ocultas”, para as mostrar por momentos. Desativado, volte a ativá-las aqui.
settings-smime = S/MIME
settings-smime-certificate = Certificado
settings-smime-certificate-detail = Assine o seu e-mail e leia o e-mail encriptado para si. Importe o seu certificado como ficheiro .p12 ou .pfx.
settings-smime-import = Importar…
settings-smime-import-prompt = Importar
settings-smime-import-button = Importar
settings-smime-cancel = Cancelar
settings-smime-password = Palavra-passe de { $file }
settings-smime-password-detail = A palavra-passe com que o ficheiro foi exportado. O Nimbra guarda o certificado no { -secrets }, nunca o ficheiro nem a palavra-passe.
settings-smime-password-placeholder = Palavra-passe
settings-smime-issued = Emitido por { $issuer }, válido até { $date }
settings-smime-remove = Remover
settings-smime-remove-ask = Remover o certificado de { $address }?
settings-smime-remove-detail = O e-mail encriptado para este certificado não abrirá neste { -device } até o importar novamente.
settings-smime-sign = Assinar mensagens novas
settings-smime-sign-detail = Os destinatários podem ver que a mensagem é sua e não foi alterada.
settings-smime-encrypt = Encriptar mensagens novas
settings-smime-encrypt-detail = Só os destinatários com certificado as podem ler. O Nimbra fica com o certificado de um destinatário quando este lhe envia e-mail assinado.
settings-smime-unreadable = Não foi possível ler esse ficheiro.
settings-smime-wrong-password = Essa palavra-passe não abre o ficheiro.
settings-smime-no-key = O ficheiro tem um certificado, mas não tem chave privada. Exporte-o novamente com a chave.
settings-smime-not-for-mail = Este certificado não serve para assinar nem encriptar e-mail.
settings-smime-not-for-address = Este certificado é de um endereço que não é o desta conta.
settings-smime-expired = Este certificado expirou.
settings-smime-keychain = Não foi possível guardar o certificado no { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Chave
settings-openpgp-key-detail = Assine o seu e-mail e leia o e-mail encriptado para si. Crie uma chave ou importe a sua como ficheiro .asc, .gpg ou .key.
settings-openpgp-create = Criar chave
settings-openpgp-creating = A criar…
settings-openpgp-import = Importar…
settings-openpgp-import-prompt = Importar
settings-openpgp-import-button = Importar
settings-openpgp-cancel = Cancelar
settings-openpgp-passphrase = Frase secreta de { $file }
settings-openpgp-passphrase-detail = Esta chave está protegida por uma frase secreta. O Nimbra pede-a uma vez e guarda a chave no { -secrets }, nunca o ficheiro nem a frase secreta.
settings-openpgp-passphrase-placeholder = Frase secreta
settings-openpgp-fingerprint = Impressão digital { $fingerprint }
settings-openpgp-details = { $algorithm }, criada a { $created }
settings-openpgp-details-expires = { $algorithm }, criada a { $created }, expira a { $expires }
settings-openpgp-public = Chave pública
settings-openpgp-public-detail = Partilhe-a para que lhe possam enviar e-mail encriptado e verificar a sua assinatura.
settings-openpgp-export = Exportar…
settings-openpgp-backup = Fazer cópia da chave secreta
settings-openpgp-backup-detail = Quem tiver este ficheiro pode ler o e-mail encriptado para si e assinar em seu nome. Guarde-o num local seguro.
settings-openpgp-backup-button = Fazer cópia…
settings-openpgp-backup-passphrase = Frase secreta da cópia
settings-openpgp-backup-passphrase-detail = Protege o ficheiro. Vai precisar dela para importar a chave novamente. Deixe-a vazia para guardar a chave sem frase secreta.
settings-openpgp-backup-file = secreta
settings-openpgp-save = Guardar…
settings-openpgp-saved = { $name } guardado.
settings-openpgp-not-saved = Não foi possível guardar o ficheiro: { $error }
settings-openpgp-remove = Remover
settings-openpgp-remove-ask = Remover a chave OpenPGP de { $address }?
settings-openpgp-remove-detail = O e-mail encriptado para esta chave não abrirá neste { -device } até a importar novamente. Faça primeiro uma cópia se esta for a única.
settings-openpgp-scheme = O e-mail novo usa
settings-openpgp-scheme-detail = Esta conta tem um certificado S/MIME e uma chave OpenPGP. Escolha com qual as mensagens novas são assinadas e encriptadas.
settings-openpgp-sign = Assinar mensagens novas com OpenPGP
settings-openpgp-sign-detail = Os destinatários podem ver que a mensagem é sua e não foi alterada.
settings-openpgp-encrypt = Encriptar mensagens novas com OpenPGP
settings-openpgp-encrypt-detail = Só os destinatários cuja chave OpenPGP o Nimbra tem as podem ler.
settings-openpgp-unreadable = Esse ficheiro não é uma chave OpenPGP.
settings-openpgp-wrong-passphrase = Essa frase secreta não desbloqueia a chave.
settings-openpgp-no-secret = Essa é uma chave pública. Importe a chave secreta para assinar e ler e-mail encriptado.
settings-openpgp-not-for-address = Esta chave é de um endereço que não é o desta conta.
settings-openpgp-unusable = Esta chave expirou, foi revogada ou não pode ser usada.
settings-openpgp-keychain = Não foi possível guardar a chave no { -secrets }.
settings-openpgp-not-created = Não foi possível criar a chave: { $error }
settings-openpgp-people = Chaves OpenPGP de outras pessoas
settings-openpgp-people-detail = As chaves com que o Nimbra encripta o e-mail para outras pessoas e verifica as assinaturas delas.
settings-openpgp-people-import-title = Importar uma chave pública
settings-openpgp-people-empty = Ainda sem chaves
settings-openpgp-people-empty-detail = O Nimbra adiciona uma quando a importa, a encontra ao escrever ou a adiciona a partir de uma mensagem.
settings-openpgp-people-added =
    { $count ->
        [one] { $count } chave adicionada.
       *[other] { $count } chaves adicionadas.
    }
settings-openpgp-origin-imported = Importada
settings-openpgp-origin-autocrypt = Do e-mail da pessoa
settings-openpgp-origin-wkd = Do domínio da pessoa
settings-openpgp-origin-keyserver = De keys.openpgp.org
settings-openpgp-origin-attached = Anexada a uma mensagem
settings-openpgp-origin-manual = Adicionada por si
settings-openpgp-trust-unverified = Não verificada
settings-openpgp-trust-verified = Verificada
settings-openpgp-trust-changed = Alterada
settings-openpgp-verify = Verificar…
settings-openpgp-verify-ask = Compare esta impressão digital com { $address }
settings-openpgp-verify-detail = Peça à pessoa que lhe leia a dela, pessoalmente ou numa chamada. Marque-a como verificada só se todos os grupos coincidirem.
settings-openpgp-mark-verified = Marcar como verificada
settings-openpgp-remove-key-ask = Remover a chave de { $address }?
settings-openpgp-remove-key-detail = O e-mail para { $address } não pode ser encriptado até o Nimbra voltar a ter uma chave para esse endereço.
settings-attachment-reminder = Lembrete de anexo
settings-attachment-reminder-detail = Antes de enviar, pergunta quando a mensagem menciona um anexo mas não tem nenhum.
settings-compose-in-window = Abrir novas mensagens e respostas numa nova janela
