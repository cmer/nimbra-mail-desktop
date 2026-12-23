# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Passa a JMAP
accounts-convert-wait = Completa prima le bozze e le modifiche in sospeso.
accounts-convert-later = Rimuovi prima gli invii programmati e i posticipati.
accounts-convert-failed = Impossibile cambiare. IMAP resta invariato.
accounts-convert-busy = Il cambio precedente è ancora in corso. Riprova tra un momento.
accounts-convert-restart = Riavvia Nimbra per completare il cambio precedente, poi riprova.
accounts-convert-save = Cambio interrotto. I dati IMAP sono conservati.
accounts-check-jmap = Cerca JMAP
accounts-checking-jmap = Ricerca di JMAP…
accounts-jmap-missing = Questo server non offre JMAP.
accounts-jmap-unreachable = Impossibile raggiungere il server per cercare JMAP.
accounts-jmap-found = Questo server offre anche JMAP.
accounts-protocol = Protocollo

accounts-no-microsoft = Questo account accede con Microsoft, che non è configurato su questo { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Per aggiungere un account Gmail bisogna prima configurare l’accesso con Google.
accounts-sign-in-other = Accedi all’altro account nel browser.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Nessun account aggiunto: { $error }
accounts-already-there = Questo account è già in Nimbra.
accounts-picture-not-yet = Nimbra non può ancora salvare un’immagine per questo account. Riprova tra un momento.
# The button of the file picker for an account’s picture.
accounts-choose = Scegli
accounts-continues-in-browser = Nimbra continua nella finestra principale e nel browser.
accounts-allow-profile = Consenti l’accesso al profilo nel browser, poi torna qui.
accounts-photo-not-added = La foto non è stata aggiunta: { $error }
accounts-allow-deletion = Consenti l’eliminazione definitiva nel browser, poi torna qui.
accounts-nothing-deleted = Non è stato eliminato nulla: { $error }
accounts-cleared = La posta salvata su questo { -device } è stata cancellata. Verrà scaricata di nuovo quando serve.
accounts-still-sending = Un messaggio di questo account è ancora in invio. Esci di nuovo tra un momento.
# { $email } is the account’s address.
accounts-removed = { $email } rimosso. La sua posta è stata rimossa da questo { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } disattivato. Riattivalo in Impostazioni › Account.
accounts-still-sending-off = Un messaggio di questo account è ancora in invio. Disattivalo di nuovo tra un momento.
accounts-signed-out-other = Hai effettuato l’uscita da quell’account. La sua posta è stata rimossa da questo { -device }.
accounts-signed-out = Hai effettuato l’uscita. La posta salvata su questo { -device } è stata rimossa.
accounts-picture-not-opened = Nimbra non è riuscito ad aprire il file. Scegli un’altra immagine.
accounts-picture-not-read = Nimbra non è riuscito a leggere il file. Scegli un’altra immagine.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privato per impostazione predefinita.
accounts-add-inbox = Aggiungi una casella
accounts-add-another-inbox = Aggiungi un’altra casella
accounts-another-address = Altro indirizzo
accounts-close = Chiudi
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Account
accounts-add-account = Aggiungi account
accounts-card-google = Gmail e Google Workspace. Accedi dalla pagina di Google.
accounts-card-google-app-password = Gmail, con una password per le app del tuo Account Google.
accounts-card-microsoft = Outlook.com, Hotmail e Microsoft 365. Accedi dalla pagina di Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho o il tuo dominio. Nimbra trova i server.
accounts-fastmail-title = Fastmail accede con un token API
accounts-fastmail-body = Creane uno nelle impostazioni di Fastmail con accesso a Mail e a Email submission, così Nimbra può inviare. La tua password resta a Fastmail.
accounts-jmap-title = Questo server supporta JMAP
accounts-jmap-body = Accedi con la tua password. Se il tuo provider offre password per le app o chiavi API, va bene anche una di quelle.
accounts-jmap-foreign = Il server JMAP indicato per { $asked } è { $name }, che appartiene a un’altra organizzazione. Qualcuno potrebbe fingersi il tuo provider per ottenere la tua password. Continua con quel server solo se te l’ha dato il tuo provider.
accounts-make-api-token = Crea un token API
accounts-google-review-title = Google sta ancora esaminando Nimbra
accounts-google-review-body = Nel frattempo, aggiungi Gmail con una password per le app. Ci vuole un minuto e serve la verifica in due passaggi attiva.
accounts-make-app-password = Crea una password per le app
accounts-make-app-specific-password = Crea una password specifica per l’app
accounts-step-by-step = Passo dopo passo
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Preferisci IMAP?
accounts-use-password-instead = Usa una password
accounts-use-imap-instead = Usa IMAP
accounts-takes-tokens = Questo server accetta anche token API.
accounts-use-token-instead = Usa un token API
accounts-has-jmap = Questo server supporta anche JMAP.
accounts-use-jmap-instead = Usa JMAP
accounts-manual-prompt = Conosci le impostazioni del server?
accounts-manual-setup = Configura manualmente

## The form’s fields and buttons.

accounts-email = Email
accounts-password = Password
accounts-app-password = Password per le app
accounts-api-token = Token API
accounts-user-name = Nome utente
accounts-jmap-server = Server JMAP
accounts-incoming = In entrata (IMAP)
accounts-outgoing = In uscita (SMTP)
accounts-port = Porta
accounts-security = Sicurezza
accounts-smtp-own-login = Usa un altro accesso per il server in uscita (SMTP)
accounts-password-hint = Password o password per le app
accounts-username-hint = Di solito il tuo indirizzo
# The Gmail form’s app password field.
accounts-app-password-hint = 16 lettere da Google
accounts-token-hint = Incolla qui il token
accounts-secret-hint = Password, password per le app o chiave API
accounts-back = Indietro
accounts-help = Aiuto
accounts-checking = Verifica…
accounts-add = Aggiungi

## What the form says under its fields.

accounts-finish-microsoft = Completa l’accesso con Microsoft nel browser…
accounts-checking-token = Ricerca del server e verifica del token…
accounts-checking-jmap-password = Ricerca del server e verifica della password…
accounts-checking-password = Ricerca dei server e verifica della password…
accounts-kept-token = Salvato { $os ->
        [macos] nel Portachiavi del tuo Mac
        [windows] in Gestione credenziali di Windows
       *[linux] nel portachiavi di accesso
    }. Puoi revocarlo su Fastmail in qualsiasi momento.
accounts-kept-jmap = Salvata { $os ->
        [macos] nel tuo Portachiavi
        [windows] in Gestione credenziali di Windows
       *[linux] nel portachiavi di accesso
    }. Con l’accesso in due passaggi serve una password per le app o una chiave API.
accounts-kept-password = Salvata { $os ->
        [macos] nel Portachiavi del tuo Mac
        [windows] in Gestione credenziali di Windows
       *[linux] nel portachiavi di accesso
    }. Con l’accesso in due passaggi serve una password per le app.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra non è riuscito a trovare i server di questo account. Controllali qui sopra.
accounts-whole-address = Scrivi l’indirizzo email completo.
accounts-paste-token = Incolla il token API.
accounts-type-password = Scrivi la password dell’account.
accounts-smtp-login-missing = Scrivi il nome utente e la password del server in uscita.
accounts-smtp-login-refused = Il server in uscita (SMTP) non ha accettato il suo nome utente e la sua password.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Gli account { $provider } richiedono l’accesso di { $provider }, che Nimbra non ha ancora.
accounts-microsoft-off = L’accesso con Microsoft è disattivato in questa versione di anteprima.
accounts-microsoft-unreachable = Impossibile raggiungere il server di posta di Microsoft. Controlla la connessione e riprova.
accounts-no-jmap = Nimbra non ha trovato un server JMAP per questo indirizzo. Controlla l’indirizzo, oppure aggiungilo in Altro indirizzo con una password.
accounts-jmap-not-found = Nimbra non ha trovato un server JMAP per questo indirizzo. Inserisci il suo indirizzo qui sopra, oppure passa a IMAP.
accounts-jmap-server-missing = Scrivi l’indirizzo del server JMAP.
accounts-jmap-server-https = Il server JMAP deve usare HTTPS.
accounts-jmap-server-invalid = Questo non è un indirizzo valido per un server JMAP.
accounts-google-app-password-only = Scrivi una password per le app del tuo Account Google. Nimbra non può ancora usare l’accesso con Google per i nuovi account.
accounts-server-unreachable = Impossibile raggiungere il server. Controlla la connessione e riprova.
accounts-icloud-custom-domain = iCloud accede a un indirizzo sul tuo dominio con il tuo indirizzo iCloud, non con questo. Scrivilo come Nome utente qui sotto (finisce con @icloud.com, @me.com o @mac.com) e usa una password specifica per l’app da account.apple.com.
accounts-use-app-password-google = Usa una password per le app del tuo Account Google, non la password di Google.
accounts-use-app-password-yahoo = Qui Yahoo accetta solo una password per le app, non la password di Yahoo. Creane una nelle impostazioni Sicurezza account di Yahoo e incollala qui.
accounts-use-app-password-aol = Qui AOL accetta solo una password per le app, non la password di AOL. Creane una nelle impostazioni Sicurezza account di AOL e incollala qui.
accounts-use-app-password-apple = Qui iCloud accetta solo una password specifica per l’app, non la password dell’Account Apple. Creane una su account.apple.com, in Accesso e sicurezza, e incollala qui.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Ha risposto: «{ $said }».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Il server in entrata (IMAP) non ha accettato la password.{ $reason } Controlla che IMAP sia attivo per l’account e, con l’accesso in due passaggi, usa una password per le app.
       *[outgoing] Il server in uscita (SMTP) non ha accettato la password.{ $reason } Controlla che IMAP sia attivo per l’account e, con l’accesso in due passaggi, usa una password per le app.
    }
accounts-server-not-reached = { $which ->
        [incoming] Impossibile raggiungere il server in entrata (IMAP). Controlla il nome e la porta.
       *[outgoing] Impossibile raggiungere il server in uscita (SMTP). Controlla il nome e la porta.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Server in entrata (IMAP): { $error }
       *[outgoing] Server in uscita (SMTP): { $error }
    }
accounts-port-number = { $which ->
        [incoming] La porta in entrata è un numero, come 993 o 465.
       *[outgoing] La porta in uscita è un numero, come 993 o 465.
    }
accounts-already-with-google = Questo indirizzo è già in Nimbra, con Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Il certificato del server in entrata (IMAP) è per un altro nome: { $name }. Nimbra può usare quel nome e controlla il certificato come sempre.
       *[outgoing] Il certificato del server in uscita (SMTP) è per un altro nome: { $name }. Nimbra può usare quel nome e controlla il certificato come sempre.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Il server in entrata (IMAP) per { $asked } ha mostrato un certificato per { $name }, che appartiene a un’altra organizzazione. Qualcuno potrebbe fingersi il tuo provider per ottenere la tua password. Continua con quel nome solo se te l’ha dato il tuo provider.
       *[outgoing] Il server in uscita (SMTP) per { $asked } ha mostrato un certificato per { $name }, che appartiene a un’altra organizzazione. Qualcuno potrebbe fingersi il tuo provider per ottenere la tua password. Continua con quel nome solo se te l’ha dato il tuo provider.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Il server in entrata (IMAP) su questo computer ({ $host }) ha un certificato proprio, come Proton Mail Bridge. Fidati solo se hai configurato un programma del genere. SHA-256: { $fingerprint }
       *[outgoing] Il server in uscita (SMTP) su questo computer ({ $host }) ha un certificato proprio, come Proton Mail Bridge. Fidati solo se hai configurato un programma del genere. SHA-256: { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Usa { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Fidati di questo certificato
accounts-incoming-port-a11y = Porta, In entrata (IMAP)
accounts-outgoing-port-a11y = Porta, In uscita (SMTP)
accounts-incoming-security-a11y = Sicurezza, In entrata (IMAP)
accounts-outgoing-security-a11y = Sicurezza, In uscita (SMTP)
accounts-outgoing-user-name-a11y = Nome utente, In uscita (SMTP)
accounts-outgoing-password-a11y = Password, In uscita (SMTP)
