# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Cambiar a JMAP
accounts-convert-wait = Termina primero los borradores y los cambios pendientes.
accounts-convert-later = Quita primero los envíos programados y los pospuestos.
accounts-convert-failed = No se pudo cambiar. IMAP sigue igual.
accounts-convert-busy = El cambio anterior aún está terminando. Vuelve a intentarlo en un momento.
accounts-convert-restart = Reinicia Nimbra para terminar el cambio anterior y vuelve a intentarlo.
accounts-convert-save = Cambio interrumpido. Los datos de IMAP se conservan.
accounts-check-jmap = Buscar JMAP
accounts-checking-jmap = Buscando JMAP…
accounts-jmap-missing = Este servidor no ofrece JMAP.
accounts-jmap-unreachable = No se pudo contactar con el servidor para buscar JMAP.
accounts-jmap-found = Este servidor también ofrece JMAP.
accounts-protocol = Protocolo

accounts-no-microsoft = Esta cuenta inicia sesión con Microsoft, que no está configurado en este { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Para añadir una cuenta de Gmail, antes hay que configurar el inicio de sesión de Google.
accounts-sign-in-other = Inicia sesión en la otra cuenta en tu navegador.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = No se añadió ninguna cuenta: { $error }
accounts-already-there = Esa cuenta ya está en Nimbra.
accounts-picture-not-yet = Nimbra aún no puede guardar una imagen para esta cuenta. Vuelve a intentarlo en un momento.
# The button of the file picker for an account’s picture.
accounts-choose = Elegir
accounts-continues-in-browser = Nimbra sigue en su ventana principal y en tu navegador.
accounts-allow-profile = Permite el acceso a tu perfil en el navegador y luego vuelve.
accounts-photo-not-added = No se añadió la foto: { $error }
accounts-allow-deletion = Permite la eliminación definitiva en el navegador y luego vuelve.
accounts-nothing-deleted = No se eliminó nada: { $error }
accounts-cleared = Se borró el correo guardado en este { -device }. Se volverá a descargar cuando haga falta.
accounts-still-sending = Todavía se está enviando un mensaje de esta cuenta. Vuelve a cerrar sesión en un momento.
# { $email } is the account’s address.
accounts-removed = Se eliminó { $email }. Su correo se eliminó de este { -device }.
# { $email } is the account’s address.
accounts-turned-off = Se desactivó { $email }. Vuelve a activarla en Ajustes › Cuentas.
accounts-still-sending-off = Todavía se está enviando un mensaje de esta cuenta. Vuelve a desactivarla en un momento.
accounts-signed-out-other = Se cerró la sesión de esa cuenta. Su correo se eliminó de este { -device }.
accounts-signed-out = Sesión cerrada. Se eliminó el correo guardado en este { -device }.
accounts-picture-not-opened = Nimbra no pudo abrir ese archivo. Elige otra imagen.
accounts-picture-not-read = Nimbra no pudo leer ese archivo. Elige otra imagen.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privado por defecto.
accounts-add-inbox = Añade una bandeja de entrada
accounts-add-another-inbox = Añade otra bandeja de entrada
accounts-another-address = Otra dirección
accounts-close = Cerrar
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Cuentas
accounts-add-account = Añadir cuenta
accounts-card-google = Gmail y Google Workspace. Inicia sesión en la página de Google.
accounts-card-google-app-password = Gmail, con una contraseña de aplicación de tu cuenta de Google.
accounts-card-microsoft = Outlook.com, Hotmail y Microsoft 365. Inicia sesión en la página de Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho o tu propio dominio. Nimbra encuentra los servidores.
accounts-fastmail-title = Fastmail inicia sesión con un token de API
accounts-fastmail-body = Crea uno en los ajustes de Fastmail con acceso a Mail y a Email submission para que Nimbra pueda enviar. Tu contraseña se queda en Fastmail.
accounts-jmap-title = Este servidor tiene JMAP
accounts-jmap-body = Inicia sesión con tu contraseña. Si tu proveedor ofrece contraseñas de aplicación o claves de API, también sirven.
accounts-jmap-foreign = El servidor JMAP indicado para { $asked } es { $name }, que pertenece a otra organización. Puede que alguien se esté haciendo pasar por tu proveedor para obtener tu contraseña. Continúa con ese servidor solo si te lo dio tu proveedor.
accounts-make-api-token = Crear un token de API
accounts-google-review-title = Google aún está revisando Nimbra
accounts-google-review-body = Mientras tanto, añade Gmail con una contraseña de aplicación. Lleva un minuto y requiere la verificación en dos pasos activada.
accounts-make-app-password = Crear una contraseña de aplicación
accounts-make-app-specific-password = Crear una contraseña específica de app
accounts-step-by-step = Paso a paso
# Under the form: another way to sign in to the same address.
accounts-rather-imap = ¿Prefieres usar IMAP?
accounts-use-password-instead = Usar una contraseña
accounts-use-imap-instead = Usar IMAP
accounts-takes-tokens = Este servidor también acepta tokens de API.
accounts-use-token-instead = Usar un token de API
accounts-has-jmap = Este servidor también tiene JMAP.
accounts-use-jmap-instead = Usar JMAP
accounts-manual-prompt = ¿Conoces la configuración del servidor?
accounts-manual-setup = Configurar manualmente

## The form’s fields and buttons.

accounts-email = Correo
accounts-password = Contraseña
accounts-app-password = Contraseña de aplicación
accounts-api-token = Token de API
accounts-user-name = Nombre de usuario
accounts-jmap-server = Servidor JMAP
accounts-incoming = Entrante (IMAP)
accounts-outgoing = Saliente (SMTP)
accounts-port = Puerto
accounts-security = Seguridad
accounts-smtp-own-login = Usar otro inicio de sesión para el servidor saliente (SMTP)
accounts-password-hint = Contraseña o contraseña de aplicación
accounts-username-hint = Normalmente, tu dirección
# The Gmail form’s app password field.
accounts-app-password-hint = 16 letras de Google
accounts-token-hint = Pega el token aquí
accounts-secret-hint = Contraseña, contraseña de aplicación o clave de API
accounts-back = Atrás
accounts-help = Ayuda
accounts-checking = Comprobando…
accounts-add = Añadir

## What the form says under its fields.

accounts-finish-microsoft = Termina de iniciar sesión con Microsoft en tu navegador…
accounts-checking-token = Buscando el servidor y comprobando el token…
accounts-checking-jmap-password = Buscando el servidor y comprobando la contraseña…
accounts-checking-password = Buscando los servidores y comprobando la contraseña…
accounts-kept-token = Se guarda en { $os ->
        [macos] el llavero de tu Mac
        [windows] el Administrador de credenciales de Windows
       *[linux] tu anillo de claves de inicio de sesión
    }. Puedes revocarlo en Fastmail cuando quieras.
accounts-kept-jmap = Se guarda en { $os ->
        [macos] tu llavero
        [windows] el Administrador de credenciales de Windows
       *[linux] tu anillo de claves de inicio de sesión
    }. El inicio de sesión en dos pasos requiere una contraseña de aplicación o una clave de API.
accounts-kept-password = Se guarda en { $os ->
        [macos] el llavero de tu Mac
        [windows] el Administrador de credenciales de Windows
       *[linux] tu anillo de claves de inicio de sesión
    }. El inicio de sesión en dos pasos requiere una contraseña de aplicación.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra no pudo encontrar los servidores de esta cuenta. Revísalos arriba.
accounts-whole-address = Escribe tu dirección de correo completa.
accounts-paste-token = Pega el token de API.
accounts-type-password = Escribe la contraseña de la cuenta.
accounts-smtp-login-missing = Escribe el nombre de usuario y la contraseña del servidor saliente.
accounts-smtp-login-refused = El servidor saliente (SMTP) no aceptó su nombre de usuario y contraseña.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Las cuentas de { $provider } necesitan el inicio de sesión propio de { $provider }, que Nimbra todavía no tiene.
accounts-microsoft-off = El inicio de sesión con Microsoft está desactivado en esta versión preliminar.
accounts-microsoft-unreachable = No se pudo conectar con el servidor de correo de Microsoft. Revisa la conexión y vuelve a intentarlo.
accounts-no-jmap = Nimbra no pudo encontrar un servidor JMAP para esta dirección. Revisa la dirección o añádela en Otra dirección con una contraseña.
accounts-jmap-not-found = Nimbra no pudo encontrar un servidor JMAP para esta dirección. Escribe su dirección arriba o cambia a IMAP.
accounts-jmap-server-missing = Escribe la dirección del servidor JMAP.
accounts-jmap-server-https = El servidor JMAP debe usar HTTPS.
accounts-jmap-server-invalid = Esa no es una dirección de servidor JMAP válida.
accounts-google-app-password-only = Escribe una contraseña de aplicación de tu cuenta de Google. Nimbra aún no puede usar el inicio de sesión de Google para cuentas nuevas.
accounts-server-unreachable = No se pudo conectar con el servidor. Revisa la conexión y vuelve a intentarlo.
accounts-icloud-custom-domain = iCloud inicia sesión en una dirección de tu propio dominio con tu dirección de iCloud, no con esta. Escríbela como Nombre de usuario abajo (termina en @icloud.com, @me.com o @mac.com) y usa una contraseña específica de app de account.apple.com.
accounts-use-app-password-google = Usa una contraseña de aplicación de tu cuenta de Google, no tu contraseña de Google.
accounts-use-app-password-yahoo = Aquí Yahoo solo acepta una contraseña de aplicación, no tu contraseña de Yahoo. Crea una en los ajustes de Seguridad de la cuenta de Yahoo y pégala.
accounts-use-app-password-aol = Aquí AOL solo acepta una contraseña de aplicación, no tu contraseña de AOL. Crea una en los ajustes de Seguridad de la cuenta de AOL y pégala.
accounts-use-app-password-apple = Aquí iCloud solo acepta una contraseña específica de app, no la contraseña de tu Cuenta de Apple. Crea una en account.apple.com, en Inicio de sesión y seguridad, y pégala.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Respondió: «{ $said }».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] El servidor entrante (IMAP) no aceptó esa contraseña.{ $reason } Comprueba que IMAP esté activado en la cuenta y, si usas inicio de sesión en dos pasos, usa una contraseña de aplicación.
       *[outgoing] El servidor saliente (SMTP) no aceptó esa contraseña.{ $reason } Comprueba que IMAP esté activado en la cuenta y, si usas inicio de sesión en dos pasos, usa una contraseña de aplicación.
    }
accounts-server-not-reached = { $which ->
        [incoming] No se pudo conectar con el servidor entrante (IMAP). Revisa su nombre y puerto.
       *[outgoing] No se pudo conectar con el servidor saliente (SMTP). Revisa su nombre y puerto.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] El servidor entrante (IMAP): { $error }
       *[outgoing] El servidor saliente (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] El puerto entrante es un número, como 993 o 465.
       *[outgoing] El puerto saliente es un número, como 993 o 465.
    }
accounts-already-with-google = Esa dirección ya está en Nimbra, con Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] El certificado del servidor entrante (IMAP) es para otro nombre: { $name }. Nimbra puede usar ese nombre y comprueba el certificado como siempre.
       *[outgoing] El certificado del servidor saliente (SMTP) es para otro nombre: { $name }. Nimbra puede usar ese nombre y comprueba el certificado como siempre.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] El servidor entrante (IMAP) de { $asked } mostró un certificado para { $name }, que pertenece a otra organización. Puede que alguien se esté haciendo pasar por tu proveedor para obtener tu contraseña. Continúa con ese nombre solo si te lo dio tu proveedor.
       *[outgoing] El servidor saliente (SMTP) de { $asked } mostró un certificado para { $name }, que pertenece a otra organización. Puede que alguien se esté haciendo pasar por tu proveedor para obtener tu contraseña. Continúa con ese nombre solo si te lo dio tu proveedor.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] El servidor entrante (IMAP) de este equipo ({ $host }) tiene un certificado propio, como Proton Mail Bridge. Confía en él solo si configuraste un programa así. SHA-256: { $fingerprint }
       *[outgoing] El servidor saliente (SMTP) de este equipo ({ $host }) tiene un certificado propio, como Proton Mail Bridge. Confía en él solo si configuraste un programa así. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Usar { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Confiar en este certificado
accounts-incoming-port-a11y = Puerto, Entrante (IMAP)
accounts-outgoing-port-a11y = Puerto, Saliente (SMTP)
accounts-incoming-security-a11y = Seguridad, Entrante (IMAP)
accounts-outgoing-security-a11y = Seguridad, Saliente (SMTP)
accounts-outgoing-user-name-a11y = Nombre de usuario, Saliente (SMTP)
accounts-outgoing-password-a11y = Contraseña, Saliente (SMTP)
