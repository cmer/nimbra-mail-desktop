# Settings › General

settings-language = Idioma
settings-language-detail = Menús, ajustes y avisos. Sistema usa el idioma configurado en tu { -device }.
settings-language-system = Sistema

# The sections, in the sidebar and as each page's title.
settings-tab-general = General
settings-tab-accounts = Cuentas
settings-tab-appearance = Apariencia
settings-tab-reading = Lectura
settings-tab-composing = Redacción
settings-tab-notifications = Notificaciones
settings-tab-privacy = Privacidad y seguridad
settings-tab-assistants = Asistentes MCP
settings-tab-shortcuts = Atajos
settings-tab-about = Acerca de
settings-tab-diagnostics = Diagnóstico
settings-sections-a11y = Secciones de Ajustes

settings-cancel = Cancelar

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Sin título
settings-address-name-placeholder = Juan Pérez
settings-always-bcc-placeholder = archivo@example.com
settings-alias-name-placeholder = Nombre
settings-search = Buscar ajustes
settings-shortcuts-search = Buscar atajos

# Settings search results.
settings-search-empty = No hay ajustes que coincidan

# Settings › Diagnostics

settings-diagnostics-detail = Un informe sobre el estado de Nimbra, para ayudar con un problema como una cuenta que no termina de cargar. Se crea en este equipo y no va a ningún sitio hasta que lo envíes o lo copies. Las direcciones, contraseñas e inicios de sesión se ocultan, y no incluye nada de tu correo.
settings-diagnostics-making = Creando el informe…
settings-diagnostics-email = Enviar a soporte
# { $address } is support's email address.
settings-diagnostics-emailed = Hay un mensaje para { $address } abierto en la ventana principal, con el informe adjunto. Añade lo que pasó y envíalo.
settings-diagnostics-copy = Copiar
settings-diagnostics-copied = Copiado. Pégalo en un mensaje para { $address } o en un informe en GitHub.
settings-diagnostics-log = Mostrar archivo de registro
settings-diagnostics-refresh = Actualizar
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Un informe sobre el estado de Nimbra, para ayudar con un problema como una cuenta que no termina de cargar. Se crea en este equipo y no va a ningún sitio hasta que lo envíes o lo copies.
settings-diagnostics-private = Las direcciones, contraseñas e inicios de sesión se ocultan, y no incluye nada de tu correo.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Informe creado
settings-diagnostics-mailbox = Buzón mostrado
settings-diagnostics-state-sample = Correo de ejemplo
settings-diagnostics-state-signed-out = Sesión cerrada
settings-diagnostics-state-signing-in = Iniciando sesión
settings-diagnostics-state-loading = Cargando
settings-diagnostics-state-loaded = Cargado
settings-diagnostics-state-failed = Error
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] Esperando al servidor, 1 intento
       *[other] Esperando al servidor, { $count } intentos
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Aún no hay cuentas
settings-diagnostics-shown = Mostrada
settings-diagnostics-all-kept = Todo guardado
settings-diagnostics-downloading = Descargando
settings-diagnostics-paused = En pausa
settings-diagnostics-stopped = Detenida
settings-diagnostics-not-started = Sin empezar
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } conversación
       *[other] { $count } conversaciones
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = hasta { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Último error: { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = Pendiente de enviar
settings-diagnostics-changes =
    { $n ->
        [one] { $count } cambio
       *[other] { $count } cambios
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Detenido una vez
       *[other] Detenido { $count } veces seguidas
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Último intento: { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Registro
settings-diagnostics-lines =
    { $n ->
        [one] { $count } línea
       *[other] { $count } líneas
    }
settings-diagnostics-no-log = No hay registro en este sistema.
settings-diagnostics-log-empty = El registro está vacío.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Ajustar líneas
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Borrar registro
settings-diagnostics-clear-title = ¿Borrar el registro?
settings-diagnostics-clear-detail = El registro de Nimbra en este equipo se vacía y las nuevas líneas empiezan desde ahora. No se puede deshacer.
settings-diagnostics-clear-confirm = Borrar
settings-diagnostics-clear-failed = No se pudo borrar el registro.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Remitentes bloqueados
settings-blocked-what = Su correo va directamente a la etiqueta Bloqueados, marcado como leído, y nunca avisa.
settings-blocked-how = Para bloquear a alguien, abre su mensaje y elige Bloquear en el menú ⋯ de ese mensaje.
settings-blocked-none = No hay nadie bloqueado
settings-blocked-unblock = Desbloquear
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Ninguno

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS no convirtió Nimbra en la app de correo predeterminada. Vuelve a intentarlo en un momento.
        [windows] Windows no convirtió Nimbra en la app de correo predeterminada. Vuelve a intentarlo en un momento.
       *[linux] Tu sistema no convirtió Nimbra en la app de correo predeterminada. Vuelve a intentarlo en un momento.
    }

# The dialog before removing an account.
settings-sign-out = Cerrar sesión
# { $email } is the account's address.
settings-sign-out-title = ¿Cerrar sesión en { $email }?
settings-sign-out-detail = Nimbra cierra la sesión y elimina su correo de este { -device }. Su correo en el servidor y tus otras cuentas se quedan como están.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Desactivar cuenta
settings-account-turn-on = Activar cuenta
# The switch's tip when the account is the only one on.
settings-account-last-on = Al menos una cuenta sigue activada

# Settings › General

settings-login = Abrir Nimbra al iniciar sesión
settings-check-every = Comprobar correo nuevo
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Guardar adjuntos en
settings-save-downloads = Descargas
# The choice that picks a folder (before one is picked).
settings-save-other = Otra…
settings-save-ask = Preguntar siempre
# The button of the system's folder picker.
settings-save-choose = Elegir
# { $folder } is the folder's name.
settings-save-ask-detail = Pregunta por cada archivo, empezando en { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Mostrar Nimbra en la barra de menús
       *[other] Mantener Nimbra en el área de notificación
    }
settings-tray-detail =
    { $os ->
        [macos] Abre Nimbra, comprueba el correo o sal desde su icono en la barra de menús.
       *[other] Al cerrar la ventana, Nimbra sigue funcionando en el área de notificación, comprobando el correo y avisándote. Para salir, usa el menú de su icono.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Tu escritorio no tiene área de notificación donde dejar Nimbra, así que cerrar la ventana cierra Nimbra.
settings-auto-update = Actualizar automáticamente
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Busca una versión nueva en nimbra.me cada pocas horas, la descarga en segundo plano y te pide reiniciar. La comprobación no envía nada más que la solicitud.
        [windows] Busca una versión nueva en las versiones de Nimbra en GitHub cada pocas horas, la descarga en segundo plano y te pide reiniciar. La comprobación no envía nada más que la solicitud.
       *[linux] Busca una versión nueva en nimbra.me cada pocas horas y te la ofrece. Tu sistema la instala desde el origen de paquetes de Nimbra y luego reinicias. La comprobación no envía nada más que la solicitud.
    }
settings-mail-app = App de correo predeterminada
settings-mail-app-make-default = Usar por defecto
settings-mail-app-windows = Abre Configuración de Windows, donde eliges Nimbra para el correo.

# Settings › Accounts

settings-account-add = Añadir cuenta
settings-no-account = Aún no hay cuentas
settings-drag-to-reorder = Arrastra para reordenar
# Tooltips of an account's photo.
settings-account-choose-picture = Elegir una imagen
settings-account-remove-picture = Quitar imagen
settings-account-sign-in-again = Volver a iniciar sesión
settings-account-sign-in-again-tip = Inicia sesión con una contraseña o clave de API nueva
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nuevo token
settings-account-new-token-tip = Inicia sesión con un token de API nuevo
settings-account-photo-sign-in-tip = Para mostrar tu foto de Microsoft
settings-account-photo-microsoft = Mostrar tu foto de Microsoft
settings-account-photo-microsoft-detail = Haz clic en Volver a iniciar sesión arriba para que Microsoft la comparta. Mientras tanto, puedes elegir una imagen propia.
settings-account-photo-google = Mostrar tu foto de Google
settings-account-photo-google-detail = Permite una vez tu perfil básico en el navegador, con esta misma cuenta.
settings-account-photo-allow = Permitir
settings-account-photo-letter = ¿Una letra en lugar de tu foto?
settings-account-photo-letter-detail = Google da esta imagen a todas las apps. La tuya requiere la People API activada en el proyecto de Google Cloud de Nimbra.
settings-account-photo-check-again = Volver a comprobar
settings-account-photo-none = Google no tiene foto para esta cuenta
settings-account-photo-none-detail = Si pusiste una, puede que el administrador de tu Workspace no la comparta con las apps.

# Settings › Appearance

settings-theme = Tema
settings-theme-system = Sistema
settings-theme-light = Claro
settings-theme-dark = Oscuro
settings-colors = Colores
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Meridian
settings-colors-custom = Personalizado
settings-custom-start = Partir de
settings-custom-start-detail = Copia los colores claros y oscuros de un conjunto para cambiarlos desde ahí
settings-custom-start-pick = Elegir…
settings-custom-editing = Editando
settings-custom-editing-detail = Los temas claro y oscuro tienen cada uno sus propios colores
settings-custom-background = Fondo
settings-custom-text = Texto
settings-custom-sidebar = Barra lateral
settings-custom-sidebar-text = Texto de la barra lateral
settings-custom-icons = Iconos de la barra lateral
settings-custom-icons-detail = Carpetas y etiquetas cada una en su color, o todas en el color del texto de la barra lateral
settings-custom-icons-color = Multicolor
settings-custom-icons-plain = Un color
settings-custom-accent = Acento
settings-custom-gradient-end = Final del degradado
settings-custom-alert = Eliminar y alertas
settings-custom-star = Estrellas y recordatorios
settings-custom-done = Hecho
settings-custom-hex-detail = Un color hex, o uno de estos
settings-custom-low-contrast = Parte del texto puede ser difícil de leer sobre su fondo
settings-custom-send = Enviar
settings-interface-size = Tamaño de la interfaz
settings-interface-size-detail = Todo lo que hay en las ventanas de Nimbra ({ -alt }{ -mod }+ y { -alt }{ -mod }−)
settings-follow-text-size = Seguir el tamaño de texto del sistema
settings-follow-text-size-detail = El tamaño de la interfaz crece con el tamaño de texto elegido en los ajustes de accesibilidad del sistema
settings-text-size = Tamaño del texto del correo
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = El texto de tus correos: { $size } ({ -mod }+ y { -mod }−)
settings-contrast = Contraste
settings-contrast-detail = Aumentado dibuja el texto y los bordes con más fuerza. Sistema sigue los ajustes de accesibilidad del sistema.
settings-contrast-system = Sistema
settings-contrast-increased = Aumentado
settings-scrollbars = Mostrar barras de desplazamiento
settings-scrollbars-detail = Una barra junto a cada lista y correo que se desplaza, para ver dónde estás y arrastrarla.
settings-app-icon = Icono de la app
settings-inbox-type = Tipo de bandeja
settings-inbox-default = Predeterminada
settings-inbox-starred-first = Destacados primero
settings-reading-pane = Panel de lectura
settings-pane-right = A la derecha de la lista
settings-pane-no-split = Sin dividir
settings-density = Densidad
settings-density-default = Predeterminada
settings-density-comfortable = Cómoda
settings-density-compact = Compacta
settings-separation = Entre mensajes
settings-separation-none = Nada
settings-separation-lines = Líneas
settings-separation-stripes = Franjas
settings-subject-own-line = Asunto en su propia línea
settings-subject-own-line-detail = En la lista de mensajes, el inicio del correo va debajo del asunto.
settings-two-line-preview = Vista previa en dos líneas
settings-two-line-preview-detail = Bajo el asunto, el inicio del correo ocupa dos líneas, en la altura de una.
settings-unread-stand-out = Destacar el correo no leído
settings-unread-stand-out-detail = Correo no leído en negrita, el leído más discreto.
settings-account-colors = Colores de las cuentas
settings-account-colors-detail = En una lista de varias cuentas, como Todas las bandejas, una barra fina a la izquierda de cada correo muestra el color de su cuenta.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Sol y luna
settings-inbox-zero-classic = Clásico
settings-row-buttons = Botones en una conversación, hasta cuatro
settings-row-button-done = Marcar como hecho
settings-row-button-snooze = Posponer
settings-row-button-remind = Recordarme si no hay respuesta
settings-row-button-read = Marcar como leído o no leído
settings-row-button-star = Destacar
settings-row-button-trash = Mover a la papelera
settings-row-button-spam = Marcar como spam
settings-newest-first = Mensaje más reciente primero
settings-newest-first-detail = Las conversaciones se abren con el último mensaje arriba.
settings-conversations = Agrupar mensajes en conversaciones
settings-conversations-detail = Las respuestas van juntas en una fila. Desactivado, la lista muestra cada correo por separado.
settings-pictures = Fotos de perfil

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Pequeño
settings-text-size-default = Predeterminado
settings-text-size-medium = Mediano
settings-text-size-large = Grande
settings-text-size-extra-large = Muy grande
settings-text-size-huge = Enorme
settings-text-size-largest = Máximo
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Tamaño del texto: { $size }
settings-text-size-back-to-default = Volver al predeterminado

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automático
settings-app-icon-nimbra-light = Nimbra claro
settings-app-icon-nimbra-dark = Nimbra oscuro
settings-app-icon-daybreak = Amanecer
settings-app-icon-borealis = Boreal
settings-app-icon-ember = Brasa
settings-app-icon-tide = Marea
settings-app-icon-graphite = Grafito
settings-app-icon-paper = Papel
settings-app-icon-full-moon = Luna llena
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Espectro
settings-app-icon-luxe = Lujo
settings-app-icon-blue-moon = Luna azul
settings-app-icon-lunar-tide = Marea lunar
settings-app-icon-starlight = Luz de estrellas
settings-app-icon-detail = Se muestra en { -dock }, también con Nimbra cerrado.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Contactos
settings-apple-contacts = Contactos de Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Reintentar
settings-contacts-allow = Permitir acceso
settings-contacts-open-settings = Abrir Ajustes del Sistema
settings-encrypted-dns = DNS cifrado
settings-encrypted-dns-detail = Las búsquedas de imágenes van a 1.1.1.1 por HTTPS.

# Settings › Reading

settings-mark-read = Marcar como leído
settings-mark-read-opened = Al abrir
settings-mark-read-after =
    { $n ->
        [one] Tras { $n } segundo
       *[other] Tras { $n } segundos
    }
settings-mark-read-manually = Manualmente
settings-space-next-unread = La barra espaciadora abre el siguiente sin leer
settings-space-next-unread-detail = Al final de un mensaje, la barra espaciadora pasa a la siguiente conversación sin leer.
settings-original = Mostrar el formato original
settings-original-detail = Pulsa ⇧V para cambiar un solo mensaje.
settings-images = Cargar imágenes remotas
settings-images-detail = Las imágenes pueden avisar a los remitentes de que abriste su correo.
settings-images-from = Cargar siempre las imágenes de
settings-images-from-what = Sus imágenes remotas se cargan aunque las imágenes estén desactivadas, si el correo demuestra que viene de ellos.
settings-images-from-how = Para añadir un remitente o un dominio, elige «Siempre de» bajo «Cargar imágenes» en uno de sus correos.
settings-images-from-none = Nadie todavía
settings-images-from-remove = Quitar
settings-reader-images = Mostrar imágenes en la vista de lectura
settings-reader-images-detail = Desactívalo para leer sin distracciones. Un correo con imágenes puede mostrarlas igualmente.
settings-dark-emails = Oscurecer los correos en el tema oscuro
settings-dark-emails-detail = Las imágenes mantienen sus colores.

# Settings › Composing

settings-undo-send = Deshacer envío
settings-undo-send-off = Desactivado
settings-quote = Incluir el original en las respuestas
settings-done-after-answer = Marcar como hecho al responder o reenviar
settings-done-after-answer-detail = Una vez enviado, la conversación sale de Recibidos, como con Hecho.
settings-send-from = Enviar mensajes nuevos desde
settings-send-from-detail = Se usa en Todas las bandejas y para enlaces de otras apps. En una sola cuenta, se usa su propia dirección.

# Settings › Composing › Addresses

settings-addresses = Direcciones
settings-addresses-no-account = Añade una cuenta para enviar desde sus otras direcciones.
settings-addresses-account = Cuenta
settings-addresses-account-gmail = Las direcciones desde las que esta cuenta puede enviar, tal como las indica Gmail.
settings-addresses-account-jmap = Las direcciones desde las que esta cuenta puede enviar, tal como las indica su servidor, y las que añadas.
settings-addresses-account-other = Otras direcciones desde las que envía esta cuenta. Una respuesta sale desde aquella a la que se envió el mensaje.
settings-addresses-name = Tu nombre
settings-addresses-name-detail = El correo de esta dirección sale con él, como en «Juan Pérez <juan@perez.com>». Déjalo vacío para enviar solo la dirección.
settings-always-bcc = Cco siempre
settings-always-bcc-detail = Cada mensaje que envía esta cuenta, también respuestas y reenvíos, va a estas direcciones como Cco. Sepáralas con comas. Quita una de un mensaje en su Cco.
# { $address } is where replies go.
settings-addresses-reply-to = Las respuestas van a { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = De Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = A través de { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = De { $server }
settings-addresses-gmail-default = Los mensajes nuevos salen desde ella, como en Gmail.
settings-addresses-remove = Quitar dirección
settings-addresses-unaligned = Gmail la envía desde sus propios servidores, así que algunos destinatarios pueden tratarla como spam. En Gmail, envíala a través de su propio servidor SMTP o añade Gmail al SPF y DKIM de su dominio.
settings-addresses-add-gmail = Añadir una dirección
settings-addresses-add-gmail-detail = Gmail comprueba primero que es tuya. Nimbra la recoge cuando esté lista.
settings-addresses-open-gmail = Abrir los ajustes de Gmail
settings-addresses-add = Añadir
# Under the card of addresses.
settings-addresses-caption-gmail = Proceden de Enviar como en Gmail y se mantienen sincronizadas. Gmail solo envía desde una dirección una vez confirmada allí.
settings-addresses-caption-jmap = Primero añade la dirección como identidad en los ajustes de tu proveedor. Nimbra la recoge cuando esté lista, y solo envía desde una escrita a mano si una identidad la cubre.
settings-addresses-caption-other = Primero configura la dirección con tu proveedor de correo. Nimbra envía desde ella a través del servidor de esta cuenta, y un servidor que no la conozca puede rechazar el mensaje o enviarlo desde tu propia dirección.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Eso no es una dirección de correo.
settings-addresses-own-address = Esa es la dirección de la propia cuenta.
settings-addresses-already-there = Esa dirección ya está.

# Settings › Composing › Signatures

settings-signatures = Firmas
settings-signatures-by-address = Firmas por dirección
settings-signature-gmail-own = Gmail tiene una firma para esta dirección. Úsala como predeterminada de la cuenta.
settings-signature-use-gmail = Usar la de Gmail
settings-signature-use-gmail-tip = Añade la firma que Gmail tiene para esta dirección
settings-signature-account-default = Predeterminada de la cuenta
settings-signature-none = Sin firma
settings-signatures-no-account = Añade una cuenta para darle firmas.
settings-signatures-account = Cada cuenta tiene sus firmas, más las compartidas con todas.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Una cuenta puede tener { $n } firmas.
settings-signature-new = Nueva firma
settings-signature-sent-with = Enviado con Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Predeterminada
settings-signature-make-default = Usar por defecto
settings-signature-none-detail-empty = Los mensajes de esta cuenta no tienen firma. Crea una con Nueva firma.
settings-signature-none-detail = Los mensajes de esta cuenta empiezan sin firma. Elige una en el editor cuando la quieras.
settings-signature-shared = Usar en todas las cuentas
settings-signature-shared-detail = La misma firma en todas tus cuentas. Un cambio aquí se ve en todas.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nombre
settings-signature-delete = Eliminar firma
# The editor's three forms.
settings-signature-text = Texto
settings-signature-html = HTML
settings-signature-preview = Vista previa
settings-signature-mode-a11y = Formato de la firma
settings-signature-text-hint = Con formato como un mensaje: { -mod }B, { -mod }I, { -mod }U y { -mod }K para enlaces.
settings-signature-html-hint = Los scripts, formularios y enlaces no seguros se quitan al guardar.
settings-signature-preview-hint = Las imágenes se guardan en este { -device }.
settings-signature-refresh-images = Actualizar imágenes
settings-signature-ai-tip = Crearla con la ayuda para escribir
settings-signature-ai-placeholder = Describe tu firma: nombre, cargo, teléfono, enlaces…
settings-signature-ai-change = Pide un cambio: más pequeña, un enlace, dos columnas…
settings-signature-ai-hint = Di qué debe incluir: tu nombre, cargo, empresa, teléfono, sitio web y colores. Para un logotipo, da su dirección https://. Cada respuesta reemplaza la firma, y Deshacer recupera la anterior.
settings-signature-ai-go = Crear
settings-signature-ai-stop = Detener
settings-signature-ai-writing = Escribiendo tu firma…
settings-signature-ai-notice = Esto envía lo que pides, y la firma que tienes, a { $provider }, según sus condiciones. Solo se te preguntará una vez.
settings-signature-ai-undo = Deshacer
settings-signature-ai-undo-tip = Volver a la firma de antes de que la ayuda para escribir la cambiara
settings-signature-html-only = Esta firma tiene HTML que el editor de texto no puede conservar. Edítala en HTML.
settings-signature-edit-html = Editar en HTML
settings-signature-empty = Esta firma está vacía.
settings-signature-placeholder = Escribe tu firma…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Imagen
settings-signature-picture-detail = Un logo o una foto: PNG, JPEG, GIF o WebP. Va dentro de cada mensaje, no como adjunto. Se inserta en el cursor: arrástralo para moverlo y haz clic en él para cambiar su tamaño.
settings-signature-picture-add = Añadir imagen…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Añadiendo…
# The Open dialog's button.
settings-signature-picture-prompt = Elegir
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = No se pudo leer el archivo.
settings-signature-picture-too-large = Ese archivo supera los 10 MB. Elige uno más pequeño.
settings-signature-picture-not-picture = Nimbra no puede usar ese archivo. Elige una imagen PNG, JPEG, GIF o WebP.
settings-signature-picture-too-detailed = Esa imagen tiene demasiado detalle para una firma. Un logo más sencillo funciona mejor.
settings-signature-picture-not-saved = No se pudo guardar la imagen en este { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = ¿Eliminar «{ $name }»?
settings-signature-delete-shared = Está compartida, así que todas las cuentas la pierden. Los mensajes ya enviados y los borradores la conservan tal cual.
settings-signature-delete-detail = Los mensajes nuevos ya no podrán usarla. Los mensajes ya enviados y los borradores la conservan tal cual.
settings-signature-delete-confirm = Eliminar

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Teclas como
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] Uno cambiado respecto a { $preset }
       *[other] { $n } cambiados respecto a { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = ¿Restablecer todos los atajos?
settings-shortcuts-reset-confirm = Restablecer
settings-shortcuts-reset-own =
    { $n ->
        [one] El atajo que cambiaste vuelve a sus teclas originales.
       *[other] Los { $n } atajos que cambiaste vuelven a sus teclas originales.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] El atajo que cambiaste vuelve a las teclas de { $preset }.
       *[other] Los { $n } atajos que cambiaste vuelven a las teclas de { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = ¿Usar los atajos de { $preset }?
settings-shortcuts-preset-confirm = Usar los de { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] El atajo que cambiaste también toma las teclas de { $preset }.
       *[other] Los { $n } atajos que cambiaste también toman las teclas de { $preset }.
    }

# Settings › Notifications

settings-notify = Avisarme del correo nuevo
settings-mute-new-mail = Silenciar las notificaciones de correo nuevo
settings-mute-spaces = Silenciar espacios
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Desactivadas para Nimbra en { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Enviar prueba
settings-notification-testing = Esperando al sistema…
settings-notification-failed = No se pudo enviar una notificación. Revisa los ajustes del sistema.
settings-guide-ask = Permitir avisos de correo nuevo
settings-guide-ask-detail = Tu { -device } preguntará si Nimbra puede enviarte notificaciones.
settings-guide-allow = Pedir permiso
settings-guide-prompt = Esperando el permiso
settings-guide-prompt-detail = Elige «Permitir» en la solicitud de { -os }.
settings-guide-checking = Comprobando los ajustes de notificaciones…
settings-guide-bundle = Abre Nimbra.app para configurar las notificaciones.
settings-guide-unavailable = No se pudo acceder a los ajustes de notificaciones
settings-guide-manual = Abre Ajustes del Sistema › Notificaciones › Nimbra y vuelve aquí.
settings-guide-blocked = Las notificaciones de Nimbra están desactivadas en este { -device }
settings-guide-still-blocked = Las notificaciones siguen desactivadas en Ajustes del Sistema
settings-guide-still-quiet = Las tiras siguen desactivadas en Ajustes del Sistema
settings-guide-allow-detail = En Ajustes del Sistema › Notificaciones › Nimbra, activa «Permitir notificaciones». Vuelve aquí para probar.
settings-guide-quiet = Las tiras están desactivadas
settings-guide-banner-detail = En Ajustes del Sistema › Notificaciones › Nimbra, elige «Tiras» o «Alertas». Vuelve aquí para probar.
settings-guide-open = Abrir Ajustes del Sistema
settings-guide-check = Comprobar de nuevo
settings-guide-ready = Las notificaciones están permitidas
settings-guide-sample = Esta es una notificación de prueba de Nimbra.
settings-guide-test-detail = Envía una tira de prueba sin usar tu correo.
settings-guide-confirm = ¿Has visto la tira de prueba?
settings-guide-seen = Sí, la he visto
settings-guide-not-seen = No
settings-guide-done = Las notificaciones funcionan
settings-guide-missing = Revisa Concentración y las tiras
settings-guide-focus = En el centro de control, comprueba si un modo de concentración silencia Nimbra. En Ajustes del Sistema › Notificaciones › Nimbra, elige «Tiras» o «Alertas». Luego inténtalo de nuevo.
settings-notify-about = Avisar de
settings-notify-inbox = Recibidos
settings-notify-all-folders = Todas las carpetas
settings-notify-all-folders-detail = También tus propias carpetas y etiquetas. Nunca Spam, Papelera ni Enviados.
settings-sound = Reproducir un sonido
settings-sound-hear = Escuchar
settings-notification-pictures = Mostrar fotos de los remitentes
settings-notification-buttons = Botones de las notificaciones
settings-badge = Globo en el icono de la app
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Mostrar no leídos en la barra de menús
settings-menu-bar-count-off = Activa Mostrar Nimbra en la barra de menús, en General, para usarlo.
settings-badge-counts = Contar en el globo
settings-badge-spaces = Espacios en el globo

# Settings › Privacy & Security

settings-mail-here = Correo en este { -device }
settings-keep-mail = Guardar el correo en este { -device } durante
settings-keep-mail-every = Para todas las cuentas. Una cuenta puede tener su propia opción en su página, en Cuentas.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } semana
       *[other] { $n } semanas
    }
settings-keep-months =
    { $n ->
        [one] { $n } mes
       *[other] { $n } meses
    }
settings-keep-years =
    { $n ->
        [one] { $n } año
       *[other] { $n } años
    }
settings-keep-everything = Todo
settings-clear = Borrar el correo guardado en este { -device }
settings-clear-detail = Tu correo se queda en el servidor y se vuelve a descargar cuando haga falta.
settings-clear-detail-contacts = Tu correo se queda en el servidor y se vuelve a descargar cuando haga falta. Lo que Nimbra guarda de Contactos de Apple también se elimina, y Contactos de Apple se desactiva.
settings-clear-button = Borrar
# Privacy's Clear: every account's mail.
settings-clear-all-button = Borrar todo
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Haz clic otra vez para borrar
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Usado en este { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } en 1 cuenta
       *[other] { $messages } en { $accounts } cuentas
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } mensaje
       *[other] { $count } mensajes
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Esta cuenta · { $size }
settings-storage-other-accounts = Otras cuentas · { $size }
settings-storage-other-apps = Otras apps · { $size }
settings-storage-free = Libre · { $free } de { $total }
settings-usage-counts = Recuentos de uso anónimos
settings-usage-counts-detail = Cada inicio envía un recuento con las versiones de la app y de { -os }: sin ID, sin dirección, nada sobre tu correo. Nos dice cuántas personas usan Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Cifrado en el disco
settings-fact-encrypted-detail =
    { $os ->
        [macos] El correo de este { -device } está protegido con una clave guardada solo en tu llavero.
        [windows] El correo de este { -device } está protegido con una clave guardada solo en el Administrador de credenciales de Windows.
       *[linux] El correo de este { -device } está protegido con una clave guardada solo en tu anillo de claves de inicio de sesión.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Inicios de sesión en el llavero
        [windows] Inicios de sesión en el Administrador de credenciales
       *[linux] Inicios de sesión en el anillo de claves
    }
settings-fact-sign-ins-detail = Las contraseñas e inicios de sesión nunca se escriben en un archivo.
settings-fact-scopes = Solo lo que necesita
settings-fact-scopes-detail = Nimbra pide leer, organizar y enviar. Eliminar definitivamente lo pide una vez.
settings-fact-safe = El correo se muestra de forma segura
settings-fact-safe-detail = Los scripts nunca se ejecutan y los enlaces se abren en tu navegador. Las imágenes remotas, que pueden avisar a los remitentes de que abriste su correo, las decides tú en Ajustes › Lectura.
settings-shortcuts-how = Haz clic en un atajo para cambiarlo. Esc cancela.
settings-shortcuts-search-clear = Borrar
settings-shortcuts-no-match = No hay atajos que coincidan
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Nada se llama «{ $query }». Prueba con otra palabra.
settings-shortcuts-reset-all = Restablecer todos los atajos
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Escribe un atajo
settings-shortcuts-no-key = Sin tecla
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Restablecer
settings-shortcuts-replace = Reemplazar
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } y { $two }
settings-shortcuts-more = { $one }, { $two } y { $n } más
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Sus teclas ({ $key }) las usa ahora { $names }. ¿Recuperarlas?
settings-shortcuts-replace-question = { $key } lo usa { $names }. ¿Reemplazarlo?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Usa aquí una tecla con ⌘ o ⌃, para que nunca se escriba en tu mensaje.
       *[other] Usa aquí una tecla con Ctrl, para que nunca se escriba en tu mensaje.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } es { $name } y no se puede cambiar.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Versión { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Versión { $version } · { $status }
settings-about-restart = Reiniciar para actualizar
settings-about-update-now = Actualizar ahora
settings-about-updating = Actualizando…
settings-about-check = Buscar actualizaciones
settings-about-checking = Comprobando…
settings-about-website = Visitar el sitio web
# Opens the newsletter question again.
settings-about-news = Recibir noticias de Nimbra
settings-about-privacy = Privacidad
settings-about-terms = Términos

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = La foto de la ficha de una persona en tus contactos. Se lee en este { -device } y nunca se envía a ningún sitio.
settings-source-business = Logotipos de empresas
settings-source-business-detail = El logotipo propio de una empresa, solo en correo que se demuestre que procede de ella.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = La imagen que cada persona pone en Gravatar. Gravatar recibe un hash de su dirección, que puede asociarse a ella, y tu dirección IP.
settings-source-website = Iconos de sitios web
settings-source-website-detail = El icono del sitio web de la empresa del remitente. Ese sitio web ve tu dirección IP.
settings-source-google = Iconos de Google
settings-source-google-detail = El mismo icono tal como lo guarda Google, para sitios web que rechazan a las apps. Google ve el dominio del remitente y tu dirección IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Imagen
settings-signature-image-alt = Imagen: { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Editar cuenta
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nombre
settings-account-nickname-detail = Se muestra en la barra lateral en lugar de la dirección. Nunca se envía.
settings-account-color = Color
settings-account-color-detail = Tiñe lo seleccionado en la barra lateral mientras se muestra esta cuenta.
settings-account-avatar-color = Color del avatar
settings-account-avatar-color-detail = Detrás de tus iniciales donde no haya foto, también en tu correo.
settings-mailbox-behaviors = Comportamiento de los buzones
settings-mailbox-behavior = Comportamiento del buzón
settings-mailbox-archive = Archivo
settings-mailbox-trash = Papelera
settings-mailbox-spam = Spam
settings-mailbox-sent = Enviados
settings-mailbox-drafts = Borradores
settings-mailbox-server = Predeterminado del servidor
settings-mailbox-default = { $name } (predeterminado)
settings-mailbox-all-mail = Todos
settings-mailbox-gmail-detail = Al archivar también se puede añadir una etiqueta. Gmail mantiene su propia Papelera, Spam, Enviados y Borradores.
settings-mailbox-missing = La carpeta elegida ya no está en el servidor, así que se usa la predeterminada.
settings-mailbox-emptied = Vaciarla elimina para siempre todo lo que hay en esta carpeta.
settings-mailbox-trash-title = ¿Usar «{ $folder }» como Papelera?
settings-mailbox-spam-title = ¿Usar «{ $folder }» como Spam?
settings-mailbox-use-trash = Usar como Papelera
settings-mailbox-use-spam = Usar como Spam
# The group title above signing in again.
settings-account-sign-in = Inicio de sesión
settings-account-change-servers = Cambiar servidores
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Entrante { $incoming }, saliente { $outgoing }. Cámbialos o cambia la contraseña: Nimbra los comprueba antes de guardarlos.
settings-account-token-detail = Inicia sesión con un token de API de Fastmail. Crea uno nuevo si el anterior dejó de funcionar.
settings-account-password-detail = Inicia sesión con su contraseña o una clave de API.
settings-account-sign-in-microsoft = Inicia sesión con Microsoft, en tu navegador.
settings-account-sign-in-google = Inicia sesión con Google, en tu navegador.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Buzones compartidos
settings-account-shared-detail = Buzones a los que tienes acceso total en Microsoft 365, como support@. Aparecen en Compartidos en la barra lateral.
settings-account-shared-add = Añadir
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Comprobando…
settings-account-shared-remove = Quitar buzón compartido
# The group title above the account's mail on this device.
settings-account-storage = Almacenamiento
settings-account-storage-here = En este { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, desde { $date }
settings-account-storage-nothing = Aún no hay nada guardado
settings-account-clear = Borrar el correo de esta cuenta
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Libera unos { $size }. Su correo se queda en el servidor y se vuelve a descargar cuando haga falta. La cuenta sigue con la sesión iniciada.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Cargando…
settings-assistants-on = Permitir que los asistentes usen Nimbra
settings-assistants-on-detail = Claude, Cursor y otras apps compatibles con MCP pueden acceder a las cuentas que permitas abajo. No se comparte nada hasta que elijas el nivel de una cuenta.
settings-assistants-accounts = Cuentas
settings-assistants-live = Usando Nimbra ahora
settings-assistants-off = Desactivado
settings-assistants-read = Leer
settings-assistants-triage = Organizar
settings-assistants-drafts = Borradores
settings-assistants-send = Enviar
settings-assistants-off-detail = Los asistentes no pueden ver esta cuenta.
settings-assistants-read-detail = Los asistentes pueden buscar y leer su correo y sus adjuntos.
settings-assistants-triage-detail = Además, archivar, mover a la papelera, destacar, etiquetar y marcar correo como leído o no leído.
settings-assistants-drafts-detail = Además, escribir borradores. Solo se guardan en Borradores.
settings-assistants-send-detail = Además, pedir que se envíe un borrador. Nimbra te muestra cada mensaje, y solo tu sí lo envía.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Archivos en este { -device }
settings-assistants-files-label = Adjuntar a borradores
settings-assistants-files-none = Nada
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Elegir carpeta…
settings-assistants-files-any = Cualquier archivo
settings-assistants-files-none-detail = Los asistentes solo pueden adjuntar archivos de tu correo y archivos de texto que escriban ellos.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Archivos de { $folder } y de las carpetas que contiene.
settings-assistants-files-any-detail = Cualquier archivo que puedas abrir, salvo los archivos ocultos y lo que el sistema y las apps guardan para sí.
settings-assistants-files-any-warning = Un asistente puede adjuntar cualquiera de tus archivos a un borrador, también cuando un correo se lo pide. Revisa cada archivo antes de enviar.
# The button of the system's folder picker.
settings-assistants-files-choose = Permitir
settings-assistants-connect-title = Conectar un asistente
settings-assistants-claude-code = Ejecuta esto una vez en una terminal para añadir Nimbra a Claude Code.
settings-assistants-copy = Copiar
settings-assistants-copied = Copiado. Pégalo donde el asistente lo pida.
settings-assistants-connect = Conectar
settings-assistants-disconnect = Desconectar
settings-assistants-connected = { $name } está conectado a Nimbra.
settings-assistants-not-connected = Añade Nimbra a los ajustes de { $name }.
settings-assistants-not-installed = { $name } aún no está configurado en este equipo.
settings-assistants-restart-app = Conectado. Reinicia la app para ver Nimbra en ella.
settings-assistants-removed = Desconectado.
settings-assistants-status-connected = Conectado
settings-assistants-status-ready = No conectado
settings-assistants-status-missing = No instalado
settings-assistants-other = Otra app
settings-assistants-other-detail = Para cualquier app que ejecute un servidor MCP local, dale este comando.
settings-assistants-clients = Asistentes a los que respondiste
settings-assistants-allowed = Permitido
settings-assistants-refused = No permitido
settings-assistants-forget = Olvidar
settings-assistants-activity = Actividad reciente
settings-assistants-activity-all = Toda la actividad
settings-assistants-clear = Borrar actividad
settings-assistants-clear-detail = Elimina el registro de lo que hicieron los asistentes. No deshace nada de lo que hicieron.
settings-assistants-clear-button = Borrar
settings-assistants-clear-armed = Haz clic otra vez para borrar
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } consultó tus cuentas
settings-assistants-did-mailboxes = { $name } listó los buzones
settings-assistants-did-list = { $name } listó conversaciones
settings-assistants-did-search = { $name } buscó en tu correo
settings-assistants-did-read = { $name } leyó una conversación
settings-assistants-did-open = { $name } vio lo que tienes abierto
settings-assistants-did-attachments = { $name } consultó adjuntos
settings-assistants-did-change = { $name } organizó conversaciones
settings-assistants-did-draft = { $name } escribió un borrador
settings-assistants-did-edit-draft = { $name } editó un borrador
settings-assistants-did-delete-draft = { $name } eliminó un borrador
settings-assistants-did-send = { $name } pidió enviar un borrador
settings-assistants-no-activity = Nada todavía.
settings-assistants-was-refused = Rechazado
settings-assistants-failed = Falló
settings-assistants-facts = Privacidad y seguridad
settings-assistants-fact-provider-title = Tu correo va al proveedor del asistente
settings-assistants-fact-provider = El correo que lee un asistente se trata según las condiciones de ese proveedor. Nimbra nunca entrena con tu correo.
settings-assistants-fact-send-title = Apruebas cada mensaje
settings-assistants-fact-send = No se envía nada sin tu sí en Nimbra, y aún puedes deshacerlo durante unos segundos después.
settings-assistants-fact-never-title = Algunas cosas quedan fuera de su alcance
settings-assistants-fact-never = Los asistentes nunca pueden eliminar correo definitivamente, cambiar filtros ni ajustes, ni ver tus inicios de sesión.
settings-assistants-fact-injection-title = El correo puede traer instrucciones
settings-assistants-fact-injection = Un correo puede intentar dar instrucciones a un asistente. Da a cada cuenta solo el nivel que necesita.
settings-sidebar = Barra lateral
settings-sidebar-inbox-stays = Con una sola cuenta, es el camino a tu bandeja de entrada, así que se queda.
settings-sidebar-hidden-row = Mostrar una fila para los buzones ocultos
settings-sidebar-hidden-row-detail = Cierra una sección con «4 ocultos», para mostrarlos un momento. Desactivado, vuelve a activarlos aquí.
settings-smime = S/MIME
settings-smime-certificate = Certificado
settings-smime-certificate-detail = Firma tu correo y lee el correo cifrado para ti. Importa tu certificado como archivo .p12 o .pfx.
settings-smime-import = Importar…
settings-smime-import-prompt = Importar
settings-smime-import-button = Importar
settings-smime-cancel = Cancelar
settings-smime-password = Contraseña de { $file }
settings-smime-password-detail = La contraseña con la que se exportó el archivo. Nimbra guarda el certificado en { -secrets }, nunca el archivo ni su contraseña.
settings-smime-password-placeholder = Contraseña
settings-smime-issued = Emitido por { $issuer }, válido hasta { $date }
settings-smime-remove = Quitar
settings-smime-remove-ask = ¿Quitar el certificado de { $address }?
settings-smime-remove-detail = El correo cifrado para este certificado no se abrirá en este { -device } hasta que vuelvas a importarlo.
settings-smime-sign = Firmar los mensajes nuevos
settings-smime-sign-detail = Los destinatarios pueden ver que el mensaje es tuyo y no ha cambiado.
settings-smime-encrypt = Cifrar los mensajes nuevos
settings-smime-encrypt-detail = Solo los destinatarios con certificado pueden leerlos. Nimbra tiene el certificado de un destinatario en cuanto te envía correo firmado.
settings-smime-unreadable = No se pudo leer ese archivo.
settings-smime-wrong-password = Esa contraseña no abre el archivo.
settings-smime-no-key = El archivo tiene un certificado, pero no una clave privada. Vuelve a exportarlo con su clave.
settings-smime-not-for-mail = Este certificado no sirve para firmar ni cifrar correo.
settings-smime-not-for-address = Este certificado es para una dirección distinta a la de esta cuenta.
settings-smime-expired = Este certificado ha caducado.
settings-smime-keychain = No se pudo guardar el certificado en { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Clave
settings-openpgp-key-detail = Firma tu correo y lee el correo cifrado para ti. Crea una clave o importa la tuya como archivo .asc, .gpg o .key.
settings-openpgp-create = Crear clave
settings-openpgp-creating = Creando…
settings-openpgp-import = Importar…
settings-openpgp-import-prompt = Importar
settings-openpgp-import-button = Importar
settings-openpgp-cancel = Cancelar
settings-openpgp-passphrase = Frase de contraseña de { $file }
settings-openpgp-passphrase-detail = Esta clave está protegida con una frase de contraseña. Nimbra la pide una vez y guarda la clave en { -secrets }, nunca el archivo ni su frase de contraseña.
settings-openpgp-passphrase-placeholder = Frase de contraseña
settings-openpgp-fingerprint = Huella digital { $fingerprint }
settings-openpgp-details = { $algorithm }, creada el { $created }
settings-openpgp-details-expires = { $algorithm }, creada el { $created }, caduca el { $expires }
settings-openpgp-public = Clave pública
settings-openpgp-public-detail = Compártela para que puedan enviarte correo cifrado y comprobar tu firma.
settings-openpgp-export = Exportar…
settings-openpgp-backup = Hacer una copia de la clave secreta
settings-openpgp-backup-detail = Cualquiera que tenga este archivo puede leer el correo cifrado para ti y firmar en tu nombre. Guárdalo en un lugar seguro.
settings-openpgp-backup-button = Hacer copia…
settings-openpgp-backup-passphrase = Frase de contraseña de la copia
settings-openpgp-backup-passphrase-detail = Protege el archivo. La necesitarás para volver a importar la clave. Déjala vacía para guardar la clave sin ella.
settings-openpgp-backup-file = secreta
settings-openpgp-save = Guardar…
settings-openpgp-saved = Se guardó { $name }.
settings-openpgp-not-saved = No se pudo guardar el archivo: { $error }
settings-openpgp-remove = Quitar
settings-openpgp-remove-ask = ¿Quitar la clave OpenPGP de { $address }?
settings-openpgp-remove-detail = El correo cifrado para esta clave no se abrirá en este { -device } hasta que vuelvas a importarla. Haz antes una copia si es la única que tienes.
settings-openpgp-scheme = El correo nuevo usa
settings-openpgp-scheme-detail = Esta cuenta tiene un certificado S/MIME y una clave OpenPGP. Elige con cuál se firman y cifran los mensajes nuevos.
settings-openpgp-sign = Firmar los mensajes nuevos con OpenPGP
settings-openpgp-sign-detail = Los destinatarios pueden ver que el mensaje es tuyo y no ha cambiado.
settings-openpgp-encrypt = Cifrar los mensajes nuevos con OpenPGP
settings-openpgp-encrypt-detail = Solo pueden leerlos los destinatarios cuya clave OpenPGP tiene Nimbra.
settings-openpgp-unreadable = Ese archivo no es una clave OpenPGP.
settings-openpgp-wrong-passphrase = Esa frase de contraseña no desbloquea la clave.
settings-openpgp-no-secret = Es una clave pública. Importa la clave secreta para firmar y leer correo cifrado.
settings-openpgp-not-for-address = Esta clave es para una dirección distinta a la de esta cuenta.
settings-openpgp-unusable = Esta clave ha caducado, se revocó o no se puede usar.
settings-openpgp-keychain = No se pudo guardar la clave en { -secrets }.
settings-openpgp-not-created = No se pudo crear la clave: { $error }
settings-openpgp-people = Claves OpenPGP de otras personas
settings-openpgp-people-detail = Las claves con las que Nimbra cifra el correo para otras personas y comprueba sus firmas.
settings-openpgp-people-import-title = Importar una clave pública
settings-openpgp-people-empty = Aún no hay claves
settings-openpgp-people-empty-detail = Nimbra añade una cuando la importas, la encuentras mientras escribes o la añades desde un mensaje.
settings-openpgp-people-added =
    { $count ->
        [one] Se añadió { $count } clave.
       *[other] Se añadieron { $count } claves.
    }
settings-openpgp-origin-imported = Importada
settings-openpgp-origin-autocrypt = De su correo
settings-openpgp-origin-wkd = De su dominio
settings-openpgp-origin-keyserver = De keys.openpgp.org
settings-openpgp-origin-attached = Adjunta a un mensaje
settings-openpgp-origin-manual = Añadida por ti
settings-openpgp-trust-unverified = No verificada
settings-openpgp-trust-verified = Verificada
settings-openpgp-trust-changed = Cambiada
settings-openpgp-verify = Verificar…
settings-openpgp-verify-ask = Compara esta huella digital con { $address }
settings-openpgp-verify-detail = Pídele que te lea la suya, en persona o en una llamada. Márcala como verificada solo si coinciden todos los grupos.
settings-openpgp-mark-verified = Marcar como verificada
settings-openpgp-remove-key-ask = ¿Quitar la clave de { $address }?
settings-openpgp-remove-key-detail = El correo para { $address } no se podrá cifrar hasta que Nimbra vuelva a tener una clave para esa dirección.
settings-attachment-reminder = Recordatorio de adjuntos
settings-attachment-reminder-detail = Antes de enviar, pregunta si el mensaje menciona un adjunto pero no tiene ninguno.
settings-compose-in-window = Abrir los mensajes nuevos y las respuestas en una ventana nueva
