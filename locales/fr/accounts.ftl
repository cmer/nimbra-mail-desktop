# Accounts: signing in and out, adding and removing them, and their pictures.

accounts-convert-jmap = Passer à JMAP
accounts-convert-wait = Terminez d’abord les brouillons et les modifications en attente.
accounts-convert-later = Supprimez d’abord les envois programmés et les reports.
accounts-convert-failed = Impossible de changer. IMAP reste inchangé.
accounts-convert-busy = Le changement précédent n’est pas encore terminé. Réessayez dans un instant.
accounts-convert-restart = Redémarrez Nimbra pour terminer le changement précédent, puis réessayez.
accounts-convert-save = Changement interrompu. Les données IMAP sont conservées.
accounts-check-jmap = Rechercher JMAP
accounts-checking-jmap = Recherche de JMAP…
accounts-jmap-missing = Ce serveur ne propose pas JMAP.
accounts-jmap-unreachable = Impossible de joindre le serveur pour rechercher JMAP.
accounts-jmap-found = Ce serveur propose aussi JMAP.
accounts-protocol = Protocole

accounts-no-microsoft = Ce compte se connecte avec Microsoft, qui n’est pas configuré sur votre { -device } (NIMBRA_MICROSOFT_CLIENT_ID).
accounts-google-not-set-up = Pour ajouter un compte Gmail, la connexion Google doit d’abord être configurée.
accounts-sign-in-other = Connectez-vous à l’autre compte dans votre navigateur.
# { $error } is what went wrong, as the engine or server said it.
accounts-not-added = Aucun compte n’a été ajouté : { $error }
accounts-already-there = Ce compte est déjà dans Nimbra.
accounts-picture-not-yet = Nimbra ne peut pas encore garder d’image pour ce compte. Réessayez dans un instant.
# The button of the file picker for an account’s picture.
accounts-choose = Choisir
accounts-continues-in-browser = Nimbra continue dans sa fenêtre principale et dans votre navigateur.
accounts-allow-profile = Autorisez l’accès à votre profil dans votre navigateur, puis revenez.
accounts-photo-not-added = La photo n’a pas été ajoutée : { $error }
accounts-allow-deletion = Autorisez la suppression définitive dans votre navigateur, puis revenez.
accounts-nothing-deleted = Rien n’a été supprimé : { $error }
accounts-cleared = Le courrier conservé sur votre { -device } a été effacé. Il sera téléchargé à nouveau au besoin.
accounts-still-sending = Un message de ce compte est encore en cours d’envoi. Réessayez de vous déconnecter dans un instant.
# { $email } is the account’s address.
accounts-removed = { $email } a été supprimé. Son courrier a été retiré de votre { -device }.
# { $email } is the account’s address.
accounts-turned-off = { $email } est désactivé. Réactivez-le dans Réglages › Comptes.
accounts-still-sending-off = Un message de ce compte est encore en cours d’envoi. Réessayez de le désactiver dans un instant.
accounts-signed-out-other = Vous êtes déconnecté de ce compte. Son courrier a été retiré de votre { -device }.
accounts-signed-out = Vous êtes déconnecté. Le courrier conservé sur votre { -device } a été supprimé.
accounts-picture-not-opened = Nimbra n’a pas pu ouvrir ce fichier. Choisissez une autre image.
accounts-picture-not-read = Nimbra n’a pas pu lire ce fichier. Choisissez une autre image.

## Adding an account, or signing in to one again: the cards and the form.

accounts-private = Privé par défaut.
accounts-add-inbox = Ajouter une boîte de réception
accounts-add-another-inbox = Ajouter une autre boîte de réception
accounts-another-address = Autre adresse
accounts-close = Fermer
# Settings › Accounts, the page the form is on: the back link and the page’s title.
accounts-accounts = Comptes
accounts-add-account = Ajouter un compte
accounts-card-google = Gmail et Google Workspace. Connectez-vous sur la page de Google.
accounts-card-google-app-password = Gmail, avec un mot de passe d’application de votre compte Google.
accounts-card-microsoft = Outlook.com, Hotmail et Microsoft 365. Connectez-vous sur la page de Microsoft.
accounts-card-other = Fastmail, iCloud, Zoho ou votre propre domaine. Nimbra trouve les serveurs.
accounts-fastmail-title = Fastmail se connecte avec un jeton d’API
accounts-fastmail-body = Créez-en un dans les réglages de Fastmail avec l’accès à Mail, et à Email submission pour que Nimbra puisse envoyer. Votre mot de passe reste chez Fastmail.
accounts-jmap-title = Ce serveur prend en charge JMAP
accounts-jmap-body = Connectez-vous avec votre mot de passe. Si votre fournisseur propose des mots de passe d’application ou des clés d’API, ils fonctionnent aussi.
accounts-jmap-foreign = Le serveur JMAP indiqué pour { $asked } est { $name }, qui appartient à une autre organisation. Quelqu’un se fait peut-être passer pour votre fournisseur afin d’obtenir votre mot de passe. Ne continuez avec ce serveur que si votre fournisseur vous l’a donné.
accounts-make-api-token = Créer un jeton d’API
accounts-google-review-title = Google examine encore Nimbra
accounts-google-review-body = En attendant, ajoutez Gmail avec un mot de passe d’application. Cela prend une minute et nécessite la validation en deux étapes.
accounts-make-app-password = Créer un mot de passe d’application
accounts-make-app-specific-password = Créer un mot de passe pour app
accounts-step-by-step = Pas à pas
# Under the form: another way to sign in to the same address.
accounts-rather-imap = Vous préférez IMAP ?
accounts-use-password-instead = Utiliser plutôt un mot de passe
accounts-use-imap-instead = Utiliser plutôt IMAP
accounts-takes-tokens = Ce serveur accepte aussi les jetons d’API.
accounts-use-token-instead = Utiliser plutôt un jeton d’API
accounts-has-jmap = Ce serveur prend aussi en charge JMAP.
accounts-use-jmap-instead = Utiliser plutôt JMAP
accounts-manual-prompt = Vous connaissez les réglages du serveur ?
accounts-manual-setup = Configurer manuellement

## The form’s fields and buttons.

accounts-email = E-mail
accounts-password = Mot de passe
accounts-app-password = Mot de passe d’application
accounts-api-token = Jeton d’API
accounts-user-name = Nom d’utilisateur
accounts-jmap-server = Serveur JMAP
accounts-incoming = Entrant (IMAP)
accounts-outgoing = Sortant (SMTP)
accounts-port = Port
accounts-security = Sécurité
accounts-smtp-own-login = Utiliser un autre identifiant pour le serveur sortant (SMTP)
accounts-password-hint = Mot de passe ou mot de passe d’application
accounts-username-hint = En général, votre adresse
# The Gmail form’s app password field.
accounts-app-password-hint = 16 lettres fournies par Google
accounts-token-hint = Collez le jeton ici
accounts-secret-hint = Mot de passe, mot de passe d’application ou clé d’API
accounts-back = Retour
accounts-help = Aide
accounts-checking = Vérification…
accounts-add = Ajouter

## What the form says under its fields.

accounts-finish-microsoft = Terminez la connexion à Microsoft dans votre navigateur…
accounts-checking-token = Recherche du serveur et vérification du jeton…
accounts-checking-jmap-password = Recherche du serveur et vérification du mot de passe…
accounts-checking-password = Recherche des serveurs et vérification du mot de passe…
accounts-kept-token = Conservé dans { $os ->
        [macos] le trousseau de votre Mac
        [windows] le Gestionnaire d’identification Windows
       *[linux] votre trousseau de connexion
    }. Révoquez-le chez Fastmail à tout moment.
accounts-kept-jmap = Conservé dans { $os ->
        [macos] votre trousseau
        [windows] le Gestionnaire d’identification Windows
       *[linux] votre trousseau de connexion
    }. La connexion en deux étapes nécessite un mot de passe d’application ou une clé d’API.
accounts-kept-password = Conservé dans { $os ->
        [macos] le trousseau de votre Mac
        [windows] le Gestionnaire d’identification Windows
       *[linux] votre trousseau de connexion
    }. La connexion en deux étapes nécessite un mot de passe d’application.

## What went wrong while adding an account.

accounts-servers-not-found = Nimbra n’a pas trouvé les serveurs de ce compte. Vérifiez-les ci-dessus.
accounts-whole-address = Saisissez votre adresse e-mail complète.
accounts-paste-token = Collez le jeton d’API.
accounts-type-password = Saisissez le mot de passe du compte.
accounts-smtp-login-missing = Saisissez le nom d’utilisateur et le mot de passe du serveur sortant.
accounts-smtp-login-refused = Le serveur sortant (SMTP) n’a pas accepté son nom d’utilisateur et son mot de passe.
# { $provider } is a provider’s name, such as Yahoo.
accounts-oauth-missing = Les comptes { $provider } nécessitent la connexion propre à { $provider }, que Nimbra n’a pas encore.
accounts-microsoft-off = La connexion avec Microsoft est désactivée dans cette version d’essai.
accounts-microsoft-unreachable = Le serveur de messagerie de Microsoft est injoignable. Vérifiez la connexion et réessayez.
accounts-no-jmap = Nimbra n’a pas trouvé de serveur JMAP pour cette adresse. Vérifiez l’adresse, ou ajoutez-la sous Autre adresse avec un mot de passe.
accounts-jmap-not-found = Nimbra n’a pas trouvé de serveur JMAP pour cette adresse. Saisissez son adresse ci-dessus, ou passez à IMAP.
accounts-jmap-server-missing = Saisissez l’adresse du serveur JMAP.
accounts-jmap-server-https = Le serveur JMAP doit utiliser HTTPS.
accounts-jmap-server-invalid = Ce n’est pas une adresse de serveur JMAP valide.
accounts-google-app-password-only = Saisissez un mot de passe d’application de votre compte Google. Nimbra ne peut pas encore utiliser la connexion Google pour les nouveaux comptes.
accounts-server-unreachable = Le serveur est injoignable. Vérifiez la connexion et réessayez.
accounts-icloud-custom-domain = Pour une adresse sur votre propre domaine, iCloud se connecte avec votre adresse iCloud, pas celle-ci. Saisissez-la comme Nom d’utilisateur ci-dessous (elle se termine par @icloud.com, @me.com ou @mac.com) et utilisez un mot de passe pour app créé sur account.apple.com.
accounts-use-app-password-google = Utilisez un mot de passe d’application de votre compte Google, pas votre mot de passe Google.
accounts-use-app-password-yahoo = Yahoo n’accepte ici qu’un mot de passe d’application, pas votre mot de passe Yahoo. Créez-en un dans les réglages Sécurité du compte de Yahoo et collez-le.
accounts-use-app-password-aol = AOL n’accepte ici qu’un mot de passe d’application, pas votre mot de passe AOL. Créez-en un dans les réglages Sécurité du compte d’AOL et collez-le.
accounts-use-app-password-apple = iCloud n’accepte ici qu’un mot de passe pour app, pas le mot de passe de votre compte Apple. Créez-en un sur account.apple.com, sous Connexion et sécurité, et collez-le.
# Put after accounts-server-refused’s first sentence. { $said } is the server’s own words.
accounts-server-said = {" "}Il a répondu : « { $said } ».
# { $which } is "incoming" (IMAP) or "outgoing" (SMTP); { $reason } is accounts-server-said, or nothing.
accounts-server-refused = { $which ->
        [incoming] Le serveur entrant (IMAP) n’a pas accepté ce mot de passe.{ $reason } Vérifiez qu’IMAP est activé pour le compte et, avec la connexion en deux étapes, utilisez un mot de passe d’application.
       *[outgoing] Le serveur sortant (SMTP) n’a pas accepté ce mot de passe.{ $reason } Vérifiez qu’IMAP est activé pour le compte et, avec la connexion en deux étapes, utilisez un mot de passe d’application.
    }
accounts-server-not-reached = { $which ->
        [incoming] Le serveur entrant (IMAP) est injoignable. Vérifiez son nom et son port.
       *[outgoing] Le serveur sortant (SMTP) est injoignable. Vérifiez son nom et son port.
    }
# { $error } is what went wrong, as the engine or server said it.
accounts-server-error = { $which ->
        [incoming] Serveur entrant (IMAP) : { $error }
       *[outgoing] Serveur sortant (SMTP) : { $error }
    }
accounts-port-number = { $which ->
        [incoming] Le port entrant est un nombre, comme 993 ou 465.
       *[outgoing] Le port sortant est un nombre, comme 993 ou 465.
    }
accounts-already-with-google = Cette adresse est déjà dans Nimbra, avec Google.
# The certificate a server showed is for another name: { $name } is a name it is for, that works. { $which } is "incoming" (IMAP) or "outgoing" (SMTP).
accounts-certificate-other-name = { $which ->
        [incoming] Le certificat du serveur entrant (IMAP) est pour un autre nom : { $name }. Nimbra peut utiliser ce nom et vérifie le certificat comme d’habitude.
       *[outgoing] Le certificat du serveur sortant (SMTP) est pour un autre nom : { $name }. Nimbra peut utiliser ce nom et vérifie le certificat comme d’habitude.
    }
# The same, but { $name } is a name of another organisation than the server asked for, { $asked }: its host, or an attacker. The button only fills in the name.
accounts-certificate-foreign-name = { $which ->
        [incoming] Le serveur entrant (IMAP) de { $asked } a présenté un certificat pour { $name }, qui appartient à une autre organisation. Quelqu’un se fait peut-être passer pour votre fournisseur afin d’obtenir votre mot de passe. Ne continuez avec ce nom que si votre fournisseur vous l’a donné.
       *[outgoing] Le serveur sortant (SMTP) de { $asked } a présenté un certificat pour { $name }, qui appartient à une autre organisation. Quelqu’un se fait peut-être passer pour votre fournisseur afin d’obtenir votre mot de passe. Ne continuez avec ce nom que si votre fournisseur vous l’a donné.
    }
# A server on this computer (a program such as Proton Mail Bridge) has a certificate of its own. { $fingerprint } is its SHA-256 fingerprint.
accounts-certificate-local = { $which ->
        [incoming] Le serveur entrant (IMAP) de cet ordinateur ({ $host }) a son propre certificat, comme Proton Mail Bridge. Ne lui faites confiance que si vous avez installé un tel programme. SHA-256 : { $fingerprint }
       *[outgoing] Le serveur sortant (SMTP) de cet ordinateur ({ $host }) a son propre certificat, comme Proton Mail Bridge. Ne lui faites confiance que si vous avez installé un tel programme. SHA-256 : { $fingerprint }
    }
# The button under accounts-certificate-other-name and accounts-certificate-foreign-name.
accounts-certificate-use-host = Utiliser { $name }
# The button under accounts-certificate-local.
accounts-certificate-trust = Faire confiance à ce certificat
accounts-incoming-port-a11y = Port, Entrant (IMAP)
accounts-outgoing-port-a11y = Port, Sortant (SMTP)
accounts-incoming-security-a11y = Sécurité, Entrant (IMAP)
accounts-outgoing-security-a11y = Sécurité, Sortant (SMTP)
accounts-outgoing-user-name-a11y = Nom d’utilisateur, Sortant (SMTP)
accounts-outgoing-password-a11y = Mot de passe, Sortant (SMTP)
