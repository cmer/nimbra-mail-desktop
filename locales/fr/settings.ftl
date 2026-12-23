# Settings › General

settings-language = Langue
settings-language-detail = Menus, réglages et avis. Système utilise la langue choisie sur votre { -device }.
settings-language-system = Système

# The sections, in the sidebar and as each page's title.
settings-tab-general = Général
settings-tab-accounts = Comptes
settings-tab-appearance = Apparence
settings-tab-reading = Lecture
settings-tab-composing = Rédaction
settings-tab-notifications = Notifications
settings-tab-privacy = Confidentialité et sécurité
settings-tab-assistants = Assistants MCP
settings-tab-shortcuts = Raccourcis
settings-tab-about = À propos
settings-tab-diagnostics = Diagnostic
settings-sections-a11y = Sections des réglages

settings-cancel = Annuler

# Placeholders of Settings' fields: a new signature's name, the name mail goes out with
# (a sample person's name), an added address's name, and the search fields.
settings-signature-name-placeholder = Sans titre
settings-address-name-placeholder = Jean Dupont
settings-always-bcc-placeholder = archives@example.com
settings-alias-name-placeholder = Nom
settings-search = Rechercher un réglage
settings-shortcuts-search = Rechercher un raccourci

# Settings search results.
settings-search-empty = Aucun réglage correspondant

# Settings › Diagnostics

settings-diagnostics-detail = Un rapport sur l’état de Nimbra, pour aider à résoudre un problème, comme un compte qui ne finit pas de se charger. Il est créé sur votre { -device } et ne part nulle part tant que vous ne l’envoyez ou ne le copiez pas. Les adresses, mots de passe et connexions sont masqués, et aucun de vos messages n’y figure.
settings-diagnostics-making = Création du rapport…
settings-diagnostics-email = Envoyer au support
# { $address } is support's email address.
settings-diagnostics-emailed = Un message à { $address } est ouvert dans la fenêtre principale, avec le rapport en pièce jointe. Décrivez ce qui s’est passé, puis envoyez-le.
settings-diagnostics-copy = Copier
settings-diagnostics-copied = Copié. Collez-le dans un message à { $address } ou dans un rapport sur GitHub.
settings-diagnostics-log = Afficher le fichier journal
settings-diagnostics-refresh = Actualiser
# The page's explanation, and under it, beside a lock, what is never in the report
# (settings-diagnostics-detail, in two).
settings-diagnostics-intro = Un rapport sur l’état de Nimbra, pour aider à résoudre un problème, comme un compte qui ne finit pas de se charger. Il est créé sur votre { -device } et ne part nulle part tant que vous ne l’envoyez ou ne le copiez pas.
settings-diagnostics-private = Les adresses, mots de passe et connexions sont masqués, et aucun de vos messages n’y figure.
# The summary card: when the report was made, and the mailbox shown with its state.
settings-diagnostics-made = Rapport créé
settings-diagnostics-mailbox = Boîte affichée
settings-diagnostics-state-sample = Exemples de messages
settings-diagnostics-state-signed-out = Déconnecté
settings-diagnostics-state-signing-in = Connexion en cours
settings-diagnostics-state-loading = Chargement
settings-diagnostics-state-loaded = Chargée
settings-diagnostics-state-failed = Échec
# Under the mailbox's state while the first load waits on a server. { $n } is the count,
# for the plural; { $count } is the same count as shown.
settings-diagnostics-busy =
    { $n ->
        [one] En attente du serveur, 1 essai
       *[other] En attente du serveur, { $count } essais
    }
# The Accounts card: each account by its kind, "Shown" on the one shown, and how far its
# mail has come down to this computer.
settings-diagnostics-no-accounts = Aucun compte pour l’instant
settings-diagnostics-shown = Affiché
settings-diagnostics-all-kept = Tout conservé
settings-diagnostics-downloading = Téléchargement
settings-diagnostics-paused = En pause
settings-diagnostics-stopped = Arrêté
settings-diagnostics-not-started = Pas commencé
# { $count } is the number of conversations kept, as shown ("2,841").
settings-diagnostics-conversations =
    { $n ->
        [one] { $count } conversation
       *[other] { $count } conversations
    }
# After the conversations: { $month } is the oldest month kept ("December 2025").
settings-diagnostics-back-to = jusqu’en { $month }
# In amber under an account. { $why } is why its download last stopped.
settings-diagnostics-error = Dernière erreur : { $why }
# Then what waits to go out, its parts after it ("Waiting to go out · 3 changes").
settings-diagnostics-waiting = En attente d’envoi
settings-diagnostics-changes =
    { $n ->
        [one] { $count } modification
       *[other] { $count } modifications
    }
settings-diagnostics-stuck =
    { $n ->
        [one] Arrêté une fois
       *[other] Arrêté { $count } fois de suite
    }
# { $said } is what the app's log said of the last try, as it was written.
settings-diagnostics-last-try = Dernier essai : { $said }
# The log's last lines, folded under its title with how many there are.
settings-diagnostics-log-title = Journal
settings-diagnostics-lines =
    { $n ->
        [one] { $count } ligne
       *[other] { $count } lignes
    }
settings-diagnostics-no-log = Il n’y a pas de journal sur ce système.
settings-diagnostics-log-empty = Le journal est vide.
# In the log's title: each line wrapped, rather than on one line scrolling sideways.
settings-diagnostics-wrap = Retour à la ligne
# Clear log, in the log's title, and the question it asks first.
settings-diagnostics-clear = Effacer le journal
settings-diagnostics-clear-title = Effacer le journal ?
settings-diagnostics-clear-detail = Le journal de Nimbra sur cet ordinateur est vidé, et les nouvelles lignes commencent dès maintenant. Cette action est irréversible.
settings-diagnostics-clear-confirm = Effacer
settings-diagnostics-clear-failed = Le journal n’a pas pu être effacé.

# Settings › Privacy & Security › Blocked senders

settings-blocked = Expéditeurs bloqués
settings-blocked-what = Leurs messages vont directement dans le libellé Bloqués, marqués comme lus, sans notification.
settings-blocked-how = Pour bloquer quelqu’un, ouvrez son message et choisissez Bloquer dans le menu ⋯ de ce message.
settings-blocked-none = Personne n’est bloqué
settings-blocked-unblock = Débloquer
# Beside "Blocked senders" when no one is blocked (else the number).
settings-blocked-count-none = Aucun

# A notice when the system refused to make Nimbra the default mail app.
settings-mail-app-not-made =
    { $os ->
        [macos] macOS n’a pas fait de Nimbra l’app de messagerie par défaut. Réessayez dans un instant.
        [windows] Windows n’a pas fait de Nimbra l’app de messagerie par défaut. Réessayez dans un instant.
       *[linux] Votre système n’a pas fait de Nimbra l’app de messagerie par défaut. Réessayez dans un instant.
    }

# The dialog before removing an account.
settings-sign-out = Se déconnecter
# { $email } is the account's address.
settings-sign-out-title = Se déconnecter de { $email } ?
settings-sign-out-detail = Nimbra se déconnecte de ce compte et supprime ses messages de votre { -device }. Ses messages sur le serveur, et vos autres comptes, restent tels quels.
# The switch beside each account in Settings › Accounts: off, Nimbra stops checking the
# account and leaves it out of the main window, keeping its sign-in and mail.
settings-account-turn-off = Désactiver le compte
settings-account-turn-on = Activer le compte
# The switch's tip when the account is the only one on.
settings-account-last-on = Au moins un compte reste activé

# Settings › General

settings-login = Ouvrir Nimbra à l’ouverture de session
settings-check-every = Relever le courrier
# The choices of how often to check: "10 s", "1 min".
settings-seconds = { $n } s
settings-minutes = { $n } min
settings-save-to = Enregistrer les pièces jointes dans
settings-save-downloads = Téléchargements
# The choice that picks a folder (before one is picked).
settings-save-other = Autre…
settings-save-ask = Demander à chaque fois
# The button of the system's folder picker.
settings-save-choose = Choisir
# { $folder } is the folder's name.
settings-save-ask-detail = Demande pour chaque fichier, en partant de { $folder }.
# Nimbra's icon in the tray (the menu bar on a Mac), and closing the window leaving it running.
settings-tray =
    { $os ->
        [macos] Afficher Nimbra dans la barre des menus
       *[other] Garder Nimbra dans la zone de notification
    }
settings-tray-detail =
    { $os ->
        [macos] Ouvrez Nimbra, relevez le courrier ou quittez depuis son icône dans la barre des menus.
       *[other] Fermer la fenêtre laisse Nimbra ouvert dans la zone de notification, où il relève le courrier et vous prévient. Quittez depuis le menu de son icône.
    }
# Linux, on a desktop with no tray (GNOME without an extension).
settings-tray-none = Votre bureau n’a pas de zone de notification où garder Nimbra, donc fermer la fenêtre quitte Nimbra.
settings-auto-update = Mettre à jour automatiquement
# What the update check does: where it looks differs (the Mac's feed is on nimbra.me,
# Windows' on Nimbra's GitHub releases, Linux's package source).
settings-auto-update-detail =
    { $os ->
        [macos] Cherche une nouvelle version sur nimbra.me toutes les quelques heures, la télécharge en arrière-plan et vous propose de redémarrer. La vérification n’envoie rien d’autre que la requête.
        [windows] Cherche une nouvelle version parmi les publications de Nimbra sur GitHub toutes les quelques heures, la télécharge en arrière-plan et vous propose de redémarrer. La vérification n’envoie rien d’autre que la requête.
       *[linux] Cherche une nouvelle version sur nimbra.me toutes les quelques heures et vous la propose. Votre système l’installe depuis le dépôt de paquets de Nimbra, puis vous redémarrez. La vérification n’envoie rien d’autre que la requête.
    }
settings-mail-app = App de messagerie par défaut
settings-mail-app-make-default = Définir par défaut
settings-mail-app-windows = Ouvre les Paramètres de Windows, où vous choisissez Nimbra pour les e-mails.

# Settings › Accounts

settings-account-add = Ajouter un compte
settings-no-account = Aucun compte pour l’instant
settings-drag-to-reorder = Faites glisser pour réorganiser
# Tooltips of an account's photo.
settings-account-choose-picture = Choisir une image
settings-account-remove-picture = Retirer l’image
settings-account-sign-in-again = Se reconnecter
settings-account-sign-in-again-tip = Se connecter avec un nouveau mot de passe ou une nouvelle clé d’API
# A Fastmail account's button, for a new API token.
settings-account-new-token = Nouveau jeton
settings-account-new-token-tip = Se connecter avec un nouveau jeton d’API
settings-account-photo-sign-in-tip = Pour afficher votre photo Microsoft
settings-account-photo-microsoft = Afficher votre photo Microsoft
settings-account-photo-microsoft-detail = Cliquez sur Se reconnecter ci-dessus pour que Microsoft la partage. En attendant, vous pouvez choisir une image à vous.
settings-account-photo-google = Afficher votre photo Google
settings-account-photo-google-detail = Autorisez une fois votre profil de base dans votre navigateur, avec ce même compte.
settings-account-photo-allow = Autoriser
settings-account-photo-letter = Une lettre au lieu de votre photo ?
settings-account-photo-letter-detail = Google donne cette image à toutes les apps. La vôtre nécessite l’API People activée dans le projet Google Cloud de Nimbra.
settings-account-photo-check-again = Vérifier à nouveau
settings-account-photo-none = Google n’a pas de photo pour ce compte
settings-account-photo-none-detail = Si vous en avez défini une, l’administrateur de votre Workspace la cache peut-être aux apps.

# Settings › Appearance

settings-theme = Thème
settings-theme-system = Système
settings-theme-light = Clair
settings-theme-dark = Sombre
settings-colors = Couleurs
# The sets of colours' names.
settings-colors-nimbra = Nimbra
settings-colors-mono = Mono
settings-colors-one = One
settings-colors-nord = Nord
settings-colors-jetbrains = JetBrains
settings-colors-meridian = Méridien
settings-colors-custom = Personnalisé
settings-custom-start = Partir de
settings-custom-start-detail = Copie les couleurs claires et sombres d’un ensemble, à modifier ensuite
settings-custom-start-pick = Choisir…
settings-custom-editing = Modification
settings-custom-editing-detail = Les thèmes clair et sombre ont chacun leurs couleurs
settings-custom-background = Arrière-plan
settings-custom-text = Texte
settings-custom-sidebar = Barre latérale
settings-custom-sidebar-text = Texte de la barre latérale
settings-custom-icons = Icônes de la barre latérale
settings-custom-icons-detail = Dossiers et libellés chacun dans sa couleur, ou tous dans celle du texte de la barre latérale
settings-custom-icons-color = Multicolore
settings-custom-icons-plain = Une couleur
settings-custom-accent = Accent
settings-custom-gradient-end = Fin du dégradé
settings-custom-alert = Suppression et alertes
settings-custom-star = Étoiles et rappels
settings-custom-done = Terminé
settings-custom-hex-detail = Une couleur hex, ou l’une de celles-ci
settings-custom-low-contrast = Du texte peut être difficile à lire sur son arrière-plan
settings-custom-send = Envoyer
settings-interface-size = Taille de l’interface
settings-interface-size-detail = Tout le contenu des fenêtres de Nimbra ({ -alt }{ -mod }+ et { -alt }{ -mod }−)
settings-follow-text-size = Suivre la taille du texte du système
settings-follow-text-size-detail = La taille de l’interface grandit avec la taille du texte choisie dans les réglages d’accessibilité du système
settings-text-size = Taille du texte des messages
# { $size } is the size's name, in lowercase ("default").
settings-text-size-detail = Le texte de vos e-mails : { $size } ({ -mod }+ et { -mod }−)
settings-contrast = Contraste
settings-contrast-detail = Augmenté dessine le texte et les bords plus nettement. Système suit les réglages d’accessibilité du système.
settings-contrast-system = Système
settings-contrast-increased = Augmenté
settings-scrollbars = Afficher les barres de défilement
settings-scrollbars-detail = Une barre à côté de chaque liste et e-mail qui défile, pour voir où vous en êtes et la faire glisser.
settings-app-icon = Icône de l’app
settings-inbox-type = Type de boîte de réception
settings-inbox-default = Par défaut
settings-inbox-starred-first = Suivis en premier
settings-reading-pane = Volet de lecture
settings-pane-right = À droite de la liste
settings-pane-no-split = Sans partage
settings-density = Densité
settings-density-default = Par défaut
settings-density-comfortable = Confortable
settings-density-compact = Compacte
settings-separation = Entre les messages
settings-separation-none = Rien
settings-separation-lines = Lignes
settings-separation-stripes = Bandes
settings-subject-own-line = Objet sur sa propre ligne
settings-subject-own-line-detail = Dans la liste des messages, le début de l’e-mail s’affiche sous l’objet.
settings-two-line-preview = Aperçu sur deux lignes
settings-two-line-preview-detail = Sous l’objet, le début de l’e-mail tient sur deux lignes, dans la hauteur d’une seule.
settings-unread-stand-out = Faire ressortir les e-mails non lus
settings-unread-stand-out-detail = E-mails non lus en gras, e-mails lus plus discrets.
settings-account-colors = Couleurs des comptes
settings-account-colors-detail = Dans une liste de plusieurs comptes, comme Toutes les boîtes de réception, une fine barre à gauche de chaque e-mail montre la couleur de son compte.
settings-inbox-zero = Inbox Zero
# What Inbox Zero shows: the sun or the moon as the clock puts them, or the old big headline.
settings-inbox-zero-daylight = Soleil et lune
settings-inbox-zero-classic = Classique
settings-row-buttons = Boutons sur une conversation, jusqu’à quatre
settings-row-button-done = Marquer comme traité
settings-row-button-snooze = Reporter
settings-row-button-remind = Me rappeler sans réponse
settings-row-button-read = Marquer comme lu ou non lu
settings-row-button-star = Suivre
settings-row-button-trash = Placer dans la corbeille
settings-row-button-spam = Signaler comme spam
settings-newest-first = Message le plus récent en premier
settings-newest-first-detail = Les conversations s’ouvrent avec le dernier message en haut.
settings-conversations = Regrouper les messages en conversations
settings-conversations-detail = Les réponses sont réunies sur une seule ligne. Désactivé, la liste affiche chaque e-mail séparément.
settings-pictures = Photos de profil

# The mail text size's names, in Settings and over each message.
settings-text-size-small = Petite
settings-text-size-default = Par défaut
settings-text-size-medium = Moyenne
settings-text-size-large = Grande
settings-text-size-extra-large = Très grande
settings-text-size-huge = Énorme
settings-text-size-largest = Maximale
# The popover's line and a notice: { $size } is the size's name ("Large text size").
settings-text-size-named = Taille de texte : { $size }
settings-text-size-back-to-default = Revenir à la taille par défaut

# The app icons' names (Settings › Appearance › App Icon).
settings-app-icon-nimbra = Automatique
settings-app-icon-nimbra-light = Nimbra clair
settings-app-icon-nimbra-dark = Nimbra sombre
settings-app-icon-daybreak = Aube
settings-app-icon-borealis = Boréale
settings-app-icon-ember = Braise
settings-app-icon-tide = Marée
settings-app-icon-graphite = Graphite
settings-app-icon-paper = Papier
settings-app-icon-full-moon = Pleine lune
settings-app-icon-synthwave = Synthwave
settings-app-icon-sakura = Sakura
settings-app-icon-spectrum = Spectre
settings-app-icon-luxe = Luxe
settings-app-icon-blue-moon = Lune bleue
settings-app-icon-lunar-tide = Marée lunaire
settings-app-icon-starlight = Lumière des étoiles
settings-app-icon-detail = Affichée dans { -dock }, même quand Nimbra est fermé.

# Settings › Privacy & Security › Contacts and Profile Pictures

settings-contacts = Contacts
settings-apple-contacts = Contacts Apple
# The buttons under what went wrong with Apple Contacts.
settings-contacts-try-again = Réessayer
settings-contacts-allow = Autoriser l’accès
settings-contacts-open-settings = Ouvrir Réglages Système
settings-encrypted-dns = DNS chiffré
settings-encrypted-dns-detail = Les recherches d’images passent par 1.1.1.1 en HTTPS.

# Settings › Reading

settings-mark-read = Marquer comme lu
settings-mark-read-opened = À l’ouverture
settings-mark-read-after =
    { $n ->
        [one] Après { $n } seconde
       *[other] Après { $n } secondes
    }
settings-mark-read-manually = Manuellement
settings-space-next-unread = Espace ouvre le prochain non lu
settings-space-next-unread-detail = À la fin d’un message, Espace passe à la prochaine conversation non lue.
settings-original = Afficher la mise en forme d’origine
settings-original-detail = Appuyez sur ⇧V pour changer un seul message.
settings-images = Charger les images distantes
settings-images-detail = Les images peuvent indiquer aux expéditeurs que vous avez ouvert leur message.
settings-images-from = Toujours charger les images de
settings-images-from-what = Leurs images distantes se chargent même quand les images sont désactivées, si l’e-mail prouve qu’il vient bien d’eux.
settings-images-from-how = Pour ajouter un expéditeur ou un domaine, choisissez « Toujours de » sous « Charger les images » dans l’un de leurs e-mails.
settings-images-from-none = Personne pour l’instant
settings-images-from-remove = Retirer
settings-reader-images = Afficher les images en mode lecture
settings-reader-images-detail = Désactivez pour une lecture épurée. Vous pouvez toujours afficher les images d’un e-mail.
settings-dark-emails = Assombrir les e-mails en thème sombre
settings-dark-emails-detail = Les images gardent leurs couleurs.

# Settings › Composing

settings-undo-send = Annuler l’envoi
settings-undo-send-off = Désactivé
settings-quote = Inclure l’original dans les réponses
settings-done-after-answer = Marquer comme terminé après une réponse ou un transfert
settings-done-after-answer-detail = Une fois le message envoyé, la conversation quitte la boîte de réception, comme avec Terminé.
settings-send-from = Envoyer les nouveaux messages depuis
settings-send-from-detail = Utilisé dans Toutes les boîtes de réception et pour les liens venant d’autres apps. Dans un seul compte, sa propre adresse est utilisée.

# Settings › Composing › Addresses

settings-addresses = Adresses
settings-addresses-no-account = Ajoutez un compte pour envoyer depuis ses autres adresses.
settings-addresses-account = Compte
settings-addresses-account-gmail = Les adresses depuis lesquelles ce compte peut envoyer, telles que Gmail les liste.
settings-addresses-account-jmap = Les adresses depuis lesquelles ce compte peut envoyer, telles que son serveur les liste, et celles que vous ajoutez.
settings-addresses-account-other = Les autres adresses depuis lesquelles ce compte envoie. Une réponse part de celle à laquelle le message a été envoyé.
settings-addresses-name = Votre nom
settings-addresses-name-detail = Les messages de cette adresse partent avec ce nom, comme dans « Jean Dupont <jean@dupont.fr> ». Laissez vide pour n’envoyer que l’adresse.
settings-always-bcc = Toujours en Cci
settings-always-bcc-detail = Chaque message envoyé par ce compte, réponses et transferts compris, part aussi vers ces adresses en Cci. Séparez-les par des virgules. Retirez-en une d’un message dans son champ Cci.
# { $address } is where replies go.
settings-addresses-reply-to = Réponses à { $address }
# A pill beside an address that Gmail lists.
settings-addresses-from-gmail = De Gmail
# A pill: { $server } is the SMTP server Gmail sends the address's mail through.
settings-addresses-via = Via { $server }
# A pill: { $server } is the provider's name ("Fastmail").
settings-addresses-from-server = De { $server }
settings-addresses-gmail-default = Les nouveaux messages partent de celle-ci, comme dans Gmail.
settings-addresses-remove = Retirer l’adresse
settings-addresses-unaligned = Gmail l’envoie depuis ses propres serveurs, donc certains destinataires peuvent la traiter comme du spam. Dans Gmail, envoyez-la par son propre serveur SMTP, ou ajoutez Gmail aux enregistrements SPF et DKIM de son domaine.
settings-addresses-add-gmail = Ajouter une adresse
settings-addresses-add-gmail-detail = Gmail vérifie d’abord qu’elle vous appartient. Nimbra la récupère quand elle est prête.
settings-addresses-open-gmail = Ouvrir les paramètres Gmail
settings-addresses-add = Ajouter
# Under the card of addresses.
settings-addresses-caption-gmail = Elles viennent de « Envoyer des e-mails en tant que » dans Gmail et restent synchronisées. Gmail n’envoie depuis une adresse qu’une fois celle-ci confirmée.
settings-addresses-caption-jmap = Ajoutez d’abord l’adresse comme identité dans les réglages de votre fournisseur. Nimbra la récupère quand elle est prête, et n’envoie depuis une adresse saisie que si une identité la couvre.
settings-addresses-caption-other = Configurez d’abord l’adresse chez votre fournisseur de messagerie. Nimbra l’utilise via le serveur de ce compte, et un serveur qui ne la connaît pas peut refuser le message ou l’envoyer depuis votre propre adresse.
# Why an address typed in could not be added.
settings-addresses-not-an-address = Ce n’est pas une adresse e-mail.
settings-addresses-own-address = C’est l’adresse du compte lui-même.
settings-addresses-already-there = Cette adresse est déjà là.

# Settings › Composing › Signatures

settings-signatures = Signatures
settings-signatures-by-address = Signatures par adresse
settings-signature-gmail-own = Gmail a une signature pour cette adresse. Utilisez-la par défaut pour ce compte.
settings-signature-use-gmail = Utiliser celle de Gmail
settings-signature-use-gmail-tip = Ajoute la signature que Gmail a pour cette adresse
settings-signature-account-default = Par défaut du compte
settings-signature-none = Aucune signature
settings-signatures-no-account = Ajoutez un compte pour lui donner des signatures.
settings-signatures-account = Chaque compte a ses signatures, et celles partagées par tous.
# A notice: { $n } is how many signatures an account can have.
settings-signature-limit = Un compte peut avoir { $n } signatures.
settings-signature-new = Nouvelle signature
settings-signature-sent-with = Envoyé avec Nimbra
# Beside the default signature, and its badge.
settings-signature-default = Par défaut
settings-signature-make-default = Définir par défaut
settings-signature-none-detail-empty = Les messages de ce compte n’ont pas de signature. Créez-en une avec Nouvelle signature.
settings-signature-none-detail = Les messages de ce compte commencent sans signature. Choisissez-en une dans l’éditeur quand vous le souhaitez.
settings-signature-shared = Utiliser dans tous les comptes
settings-signature-shared-detail = La même signature dans tous vos comptes. Une modification ici s’applique à chacun.
# Over the signature's name field (shown in capitals).
settings-signature-name = Nom
settings-signature-delete = Supprimer la signature
# The editor's three forms.
settings-signature-text = Texte
settings-signature-html = HTML
settings-signature-preview = Aperçu
settings-signature-mode-a11y = Format de la signature
settings-signature-text-hint = Mise en forme comme un message : { -mod }B, { -mod }I, { -mod }U et { -mod }K pour les liens.
settings-signature-html-hint = Les scripts, formulaires et liens dangereux sont retirés à l’enregistrement.
settings-signature-preview-hint = Les images sont conservées sur votre { -device }.
settings-signature-refresh-images = Actualiser les images
settings-signature-ai-tip = La créer avec l’aide à la rédaction
settings-signature-ai-placeholder = Décrivez votre signature : nom, fonction, téléphone, liens…
settings-signature-ai-change = Demandez un changement : plus petite, un lien, deux colonnes…
settings-signature-ai-hint = Dites ce qu’elle doit contenir : votre nom, fonction, entreprise, téléphone, site web et couleurs. Pour un logo, donnez son adresse https://. Chaque réponse remplace la signature, et Annuler rétablit la précédente.
settings-signature-ai-go = Créer
settings-signature-ai-stop = Arrêter
settings-signature-ai-writing = Rédaction de votre signature…
settings-signature-ai-notice = Cela envoie votre demande, et votre signature actuelle, à { $provider }, selon ses conditions. La question ne vous sera posée qu’une fois.
settings-signature-ai-undo = Annuler
settings-signature-ai-undo-tip = Revenir à la signature d’avant les changements de l’aide à la rédaction
settings-signature-html-only = Cette signature contient du HTML que l’éditeur de texte ne peut pas conserver. Modifiez-la en HTML.
settings-signature-edit-html = Modifier en HTML
settings-signature-empty = Cette signature est vide.
settings-signature-placeholder = Écrivez votre signature…
# The signature's picture (a logo), in rows under its editor. It is sent inside each
# message, not as an attachment.
settings-signature-picture = Image
settings-signature-picture-detail = Un logo ou une photo : PNG, JPEG, GIF ou WebP. L’image est intégrée à chaque message, pas en pièce jointe. Elle s’insère au curseur : faites-la glisser pour la déplacer, cliquez dessus pour la redimensionner.
settings-signature-picture-add = Ajouter une image…
# On the button while the chosen file is being prepared.
settings-signature-picture-adding = Ajout…
# The Open dialog's button.
settings-signature-picture-prompt = Choisir
# Why the file chosen could not be the picture.
settings-signature-picture-unreadable = Le fichier n’a pas pu être lu.
settings-signature-picture-too-large = Ce fichier dépasse 10 Mo. Choisissez-en un plus petit.
settings-signature-picture-not-picture = Nimbra ne peut pas utiliser ce fichier. Choisissez une image PNG, JPEG, GIF ou WebP.
settings-signature-picture-too-detailed = Cette image est trop détaillée pour une signature. Un logo plus simple convient mieux.
settings-signature-picture-not-saved = L’image n’a pas pu être enregistrée sur votre { -device }.

# The dialog before deleting a signature. { $name } is its name.
settings-signature-delete-title = Supprimer « { $name } » ?
settings-signature-delete-shared = Elle est partagée, donc tous les comptes la perdent. Les messages déjà envoyés et les brouillons la gardent telle quelle.
settings-signature-delete-detail = Les nouveaux messages ne peuvent plus l’utiliser. Les messages déjà envoyés et les brouillons la gardent telle quelle.
settings-signature-delete-confirm = Supprimer

# Settings › Shortcuts
# { $preset } is a set of keys to start from, named after an app: Nimbra, Gmail, Apple
# Mail or Outlook.

settings-shortcuts-keys-like = Touches comme
# Under "Keys like": how many shortcuts were changed from the preset's.
settings-shortcuts-changed-from =
    { $n ->
        [one] { $n } modifié par rapport à { $preset }
       *[other] { $n } modifiés par rapport à { $preset }
    }
# The dialog before putting every shortcut back.
settings-shortcuts-reset-title = Réinitialiser tous les raccourcis ?
settings-shortcuts-reset-confirm = Réinitialiser
settings-shortcuts-reset-own =
    { $n ->
        [one] Le raccourci que vous avez modifié reprend ses propres touches.
       *[other] Les { $n } raccourcis que vous avez modifiés reprennent leurs propres touches.
    }
settings-shortcuts-reset-to =
    { $n ->
        [one] Le raccourci que vous avez modifié reprend les touches de { $preset }.
       *[other] Les { $n } raccourcis que vous avez modifiés reprennent les touches de { $preset }.
    }
# The dialog before taking another preset's keys over keys changed by hand.
settings-shortcuts-preset-title = Utiliser les raccourcis de { $preset } ?
settings-shortcuts-preset-confirm = Utiliser { $preset }
settings-shortcuts-preset-detail =
    { $n ->
        [one] Le raccourci que vous avez modifié prend aussi les touches de { $preset }.
       *[other] Les { $n } raccourcis que vous avez modifiés prennent aussi les touches de { $preset }.
    }

# Settings › Notifications

settings-notify = M’avertir des nouveaux messages
settings-mute-new-mail = Désactiver les notifications de nouveaux messages
settings-mute-spaces = Espaces en sourdine
# Under a switch the system's settings keep from working.
settings-notifications-blocked = Désactivées pour Nimbra dans { -notification-settings }.
# Setup in the macOS Notifications pane. Allow Notifications is the system switch.
settings-notification-send-test = Envoyer un test
settings-notification-testing = En attente du système…
settings-notification-failed = Impossible d’envoyer une notification. Vérifiez vos réglages système.
settings-guide-ask = Autoriser les alertes de nouveaux messages
settings-guide-ask-detail = Votre { -device } va demander si Nimbra peut vous envoyer des notifications.
settings-guide-allow = Demander l’autorisation
settings-guide-prompt = En attente de l’autorisation
settings-guide-prompt-detail = Choisissez « Autoriser » dans la demande de { -os }.
settings-guide-checking = Vérification des réglages de notification…
settings-guide-bundle = Ouvrez Nimbra.app pour configurer les notifications.
settings-guide-unavailable = Impossible d’accéder aux réglages de notification
settings-guide-manual = Ouvrez Réglages Système › Notifications › Nimbra, puis revenez ici.
settings-guide-blocked = Les notifications sont désactivées pour Nimbra sur ce { -device }
settings-guide-still-blocked = Les notifications sont toujours désactivées dans Réglages Système
settings-guide-still-quiet = Les bannières sont toujours désactivées dans Réglages Système
settings-guide-allow-detail = Dans Réglages Système › Notifications › Nimbra, activez « Autoriser les notifications ». Revenez ici pour tester.
settings-guide-quiet = Les bannières sont désactivées
settings-guide-banner-detail = Dans Réglages Système › Notifications › Nimbra, choisissez « Bannières » ou « Alertes ». Revenez ici pour tester.
settings-guide-open = Ouvrir Réglages Système
settings-guide-check = Vérifier à nouveau
settings-guide-ready = Les notifications sont autorisées
settings-guide-sample = Ceci est une notification de test de Nimbra.
settings-guide-test-detail = Envoyez une bannière de test sans utiliser vos messages.
settings-guide-confirm = Avez-vous vu la bannière de test ?
settings-guide-seen = Oui, je l’ai vue
settings-guide-not-seen = Non
settings-guide-done = Les notifications fonctionnent
settings-guide-missing = Vérifiez Concentration et bannières
settings-guide-focus = Dans le centre de contrôle, vérifiez si un mode Concentration fait taire Nimbra. Dans Réglages Système › Notifications › Nimbra, choisissez « Bannières » ou « Alertes ». Puis réessayez.
settings-notify-about = M’avertir pour
settings-notify-inbox = Boîte de réception
settings-notify-all-folders = Tous les dossiers
settings-notify-all-folders-detail = Vos propres dossiers et libellés aussi. Jamais Spam, Corbeille ni Envoyés.
settings-sound = Émettre un son
settings-sound-hear = Écouter
settings-notification-pictures = Afficher la photo des expéditeurs
settings-notification-buttons = Boutons des notifications
settings-badge = Pastille sur l’icône
# macOS: the unread count beside Nimbra's icon in the menu bar, and why it is greyed out
# while that icon is off (Settings › General).
settings-menu-bar-count = Afficher les non lus dans la barre des menus
settings-menu-bar-count-off = Activez Afficher Nimbra dans la barre des menus, dans Général, pour l’utiliser.
settings-badge-counts = Nombre dans la pastille
settings-badge-spaces = Espaces dans la pastille

# Settings › Privacy & Security

settings-mail-here = Courrier sur votre { -device }
settings-keep-mail = Conserver le courrier sur votre { -device } pendant
settings-keep-mail-every = Pour tous les comptes. Un compte peut avoir son propre réglage sur sa page, dans Comptes.
# How far back mail is kept.
settings-keep-weeks =
    { $n ->
        [one] { $n } semaine
       *[other] { $n } semaines
    }
settings-keep-months =
    { $n ->
        [one] { $n } mois
       *[other] { $n } mois
    }
settings-keep-years =
    { $n ->
        [one] { $n } an
       *[other] { $n } ans
    }
settings-keep-everything = Tout
settings-clear = Effacer le courrier conservé sur votre { -device }
settings-clear-detail = Vos messages restent sur le serveur et sont téléchargés à nouveau au besoin.
settings-clear-detail-contacts = Vos messages restent sur le serveur et sont téléchargés à nouveau au besoin. Ce que Nimbra conserve de Contacts Apple est aussi supprimé, et Contacts Apple est désactivé.
settings-clear-button = Effacer
# Privacy's Clear: every account's mail.
settings-clear-all-button = Tout effacer
# The Clear button once clicked, asking for a second click.
settings-clear-armed = Cliquez à nouveau pour effacer
# Every account's mail on this device. { $size } is a size such as "4.8 GB".
settings-used = Utilisé sur votre { -device }
# { $messages } is settings-messages; { $accounts } is how many accounts.
settings-used-detail =
    { $accounts ->
        [one] { $messages } dans 1 compte
       *[other] { $messages } dans { $accounts } comptes
    }
# How many messages are kept. { $count } is the number, written for the language.
settings-messages =
    { $n ->
        [one] { $count } message
       *[other] { $count } messages
    }
# The storage bar's key. { $size }, { $free } and { $total } are sizes such as "4.8 GB".
settings-storage-nimbra = Nimbra · { $size }
settings-storage-this-account = Ce compte · { $size }
settings-storage-other-accounts = Autres comptes · { $size }
settings-storage-other-apps = Autres apps · { $size }
settings-storage-free = Libre · { $free } sur { $total }
settings-usage-counts = Comptage d’utilisation anonyme
settings-usage-counts-detail = Chaque lancement envoie un comptage avec les versions de l’app et de { -os } : aucun identifiant, aucune adresse, rien sur vos messages. Cela nous indique combien de personnes utilisent Nimbra.
# What Nimbra does to keep mail private, under the settings.
settings-fact-encrypted = Chiffré sur le disque
settings-fact-encrypted-detail =
    { $os ->
        [macos] Le courrier sur votre { -device } est verrouillé par une clé conservée uniquement dans votre trousseau.
        [windows] Le courrier sur votre { -device } est verrouillé par une clé conservée uniquement dans le Gestionnaire d’identification Windows.
       *[linux] Le courrier sur votre { -device } est verrouillé par une clé conservée uniquement dans votre trousseau de connexion.
    }
settings-fact-sign-ins =
    { $os ->
        [macos] Connexions dans le trousseau
        [windows] Connexions dans le Gestionnaire d’identification
       *[linux] Connexions dans le trousseau
    }
settings-fact-sign-ins-detail = Les mots de passe et connexions ne sont jamais écrits dans un fichier.
settings-fact-scopes = Uniquement le nécessaire
settings-fact-scopes-detail = Nimbra demande à lire, organiser et envoyer. La suppression définitive est demandée une fois.
settings-fact-safe = Courrier affiché en toute sécurité
settings-fact-safe-detail = Les scripts ne s’exécutent jamais et les liens s’ouvrent dans votre navigateur. Les images distantes, qui peuvent indiquer aux expéditeurs que vous avez ouvert leur message, sont à votre choix dans Réglages › Lecture.
settings-shortcuts-how = Cliquez sur un raccourci pour le modifier. Échap annule.
settings-shortcuts-search-clear = Effacer
settings-shortcuts-no-match = Aucun raccourci correspondant
# { $query } is what was typed in the search.
settings-shortcuts-no-match-detail = Rien ne s’appelle « { $query } ». Essayez un autre mot.
settings-shortcuts-reset-all = Réinitialiser tous les raccourcis
# In a shortcut's field while its new key is typed.
settings-shortcuts-type = Tapez un raccourci
settings-shortcuts-no-key = Aucune touche
# The tooltip of a shortcut's reset button (its own keys follow).
settings-shortcuts-reset-one = Réinitialiser
settings-shortcuts-replace = Remplacer
# The actions that have a key typed: { $one } and { $two } are their names.
settings-shortcuts-two = { $one } et { $two }
settings-shortcuts-more = { $one }, { $two } et { $n } autres
# { $key } is the keys, { $names } the actions that have them.
settings-shortcuts-take-back = Ses touches ({ $key }) sont maintenant utilisées par { $names }. Les reprendre ?
settings-shortcuts-replace-question = { $key } est utilisé par { $names }. Le remplacer ?
# A key typed for an action that needs a modifier.
settings-shortcuts-needs-chord =
    { $os ->
        [macos] Utilisez ici une touche avec ⌘ ou ⌃, pour qu’elle ne tape jamais dans votre message.
       *[other] Utilisez ici une touche avec Ctrl, pour qu’elle ne tape jamais dans votre message.
    }
# { $key } is the key typed, { $name } what it does already.
settings-shortcuts-fixed = { $key } correspond à { $name }, qui ne peut pas être modifié.

# Settings › About

# { $version } is Nimbra's version ("1.2.0").
settings-about-version = Version { $version }
# { $status } is what the last check for a new version found.
settings-about-version-status = Version { $version } · { $status }
settings-about-restart = Redémarrer pour mettre à jour
settings-about-update-now = Mettre à jour
settings-about-updating = Mise à jour…
settings-about-check = Rechercher des mises à jour
settings-about-checking = Vérification…
settings-about-website = Visiter le site web
# Opens the newsletter question again.
settings-about-news = Recevoir les actualités de Nimbra
settings-about-privacy = Confidentialité
settings-about-terms = Conditions

# Settings › Appearance › Profile Pictures: where sender pictures come from.
settings-source-apple-detail = La photo de la fiche d’une personne dans vos contacts. Lue sur votre { -device } et jamais envoyée ailleurs.
settings-source-business = Logos d’entreprise
settings-source-business-detail = Le logo d’une entreprise, uniquement sur les messages dont la provenance est prouvée.
settings-source-gravatar = Gravatar
settings-source-gravatar-detail = L’image que chacun définit sur Gravatar. Gravatar reçoit un hachage de leur adresse, qui peut y être associé, ainsi que votre adresse IP.
settings-source-website = Icônes de site web
settings-source-website-detail = L’icône du site web de l’entreprise de l’expéditeur. Ce site voit votre adresse IP.
settings-source-google = Icônes Google
settings-source-google-detail = La même icône, telle que Google la conserve, pour les sites qui refusent les apps. Google voit le domaine de l’expéditeur et votre adresse IP.
# A picture in a signature's preview not downloaded yet; { $alt } is its description.
settings-signature-image = Image
settings-signature-image-alt = Image : { $alt }

# Settings › Accounts › an account's page (its pencil button).
settings-account-edit = Modifier le compte
# What the user calls the account, shown in the sidebar instead of its address.
settings-account-nickname = Nom
settings-account-nickname-detail = Affiché dans la barre latérale à la place de l’adresse. Jamais envoyé.
settings-account-color = Couleur
settings-account-color-detail = Teinte la sélection dans la barre latérale quand ce compte est affiché.
settings-account-avatar-color = Couleur de l’avatar
settings-account-avatar-color-detail = Derrière vos initiales partout où il n’y a pas de photo, y compris sur vos e-mails.
settings-mailbox-behaviors = Comportements des boîtes
settings-mailbox-behavior = Comportement de la boîte
settings-mailbox-archive = Archives
settings-mailbox-trash = Corbeille
settings-mailbox-spam = Spam
settings-mailbox-sent = Envoyés
settings-mailbox-drafts = Brouillons
settings-mailbox-server = Par défaut du serveur
settings-mailbox-default = { $name } (par défaut)
settings-mailbox-all-mail = Tous les messages
settings-mailbox-gmail-detail = L’archivage peut aussi ajouter un libellé. Gmail garde ses propres Corbeille, Spam, Envoyés et Brouillons.
settings-mailbox-missing = Le dossier choisi n’est plus sur le serveur, celui par défaut est donc utilisé.
settings-mailbox-emptied = Le vider supprime définitivement tout ce qu’il contient.
settings-mailbox-trash-title = Utiliser « { $folder } » comme Corbeille ?
settings-mailbox-spam-title = Utiliser « { $folder } » comme Spam ?
settings-mailbox-use-trash = Utiliser comme Corbeille
settings-mailbox-use-spam = Utiliser comme Spam
# The group title above signing in again.
settings-account-sign-in = Connexion
settings-account-change-servers = Modifier les serveurs
# { $incoming } and { $outgoing } are the account's IMAP and SMTP server names.
settings-account-servers-detail = Entrant { $incoming }, sortant { $outgoing }. Modifiez-les ou le mot de passe : Nimbra les vérifie avant de les garder.
settings-account-token-detail = Se connecte avec un jeton d’API de Fastmail. Créez-en un nouveau si l’ancien ne fonctionne plus.
settings-account-password-detail = Se connecte avec son mot de passe ou une clé d’API.
settings-account-sign-in-microsoft = Se connecte avec Microsoft, dans votre navigateur.
settings-account-sign-in-google = Se connecte avec Google, dans votre navigateur.
# The group title above a Microsoft account's shared mailboxes: Microsoft 365 mailboxes
# its user has Full Access to (such as support@), shown under Shared in the sidebar.
settings-account-shared = Boîtes aux lettres partagées
settings-account-shared-detail = Les boîtes aux lettres auxquelles vous avez un accès total dans Microsoft 365, comme support@. Elles apparaissent sous Partagés dans la barre latérale.
settings-account-shared-add = Ajouter
# On the Add button while Nimbra checks with Microsoft that the mailbox can be opened.
settings-account-shared-checking = Vérification…
settings-account-shared-remove = Retirer la boîte aux lettres partagée
# The group title above the account's mail on this device.
settings-account-storage = Stockage
settings-account-storage-here = Sur votre { -device }
# { $messages } is settings-messages; { $date } a month and year, such as "January 2025".
settings-account-storage-detail = { $messages }, depuis { $date }
settings-account-storage-nothing = Rien de conservé pour l’instant
settings-account-clear = Effacer le courrier de ce compte
# { $size } is how much it frees, such as "1.2 GB".
settings-account-clear-detail = Libère environ { $size }. Son courrier reste sur le serveur et est téléchargé à nouveau au besoin. Le compte reste connecté.

## Assistants: apps like Claude or Cursor that use Nimbra through MCP.

settings-assistants-loading = Chargement…
settings-assistants-on = Laisser les assistants utiliser Nimbra
settings-assistants-on-detail = Claude, Cursor et les autres apps compatibles MCP peuvent accéder aux comptes que vous autorisez ci-dessous. Rien n’est partagé tant que vous n’avez pas choisi le niveau d’un compte.
settings-assistants-accounts = Comptes
settings-assistants-live = Utilisent Nimbra en ce moment
settings-assistants-off = Désactivé
settings-assistants-read = Lecture
settings-assistants-triage = Tri
settings-assistants-drafts = Brouillons
settings-assistants-send = Envoi
settings-assistants-off-detail = Les assistants ne voient pas ce compte.
settings-assistants-read-detail = Les assistants peuvent rechercher et lire son courrier et ses pièces jointes.
settings-assistants-triage-detail = Aussi archiver, mettre à la corbeille, suivre, appliquer des libellés et marquer le courrier comme lu ou non lu.
settings-assistants-drafts-detail = Aussi rédiger des brouillons. Ils sont seulement enregistrés dans Brouillons.
settings-assistants-send-detail = Aussi demander l’envoi d’un brouillon. Nimbra vous montre chaque message, et seul votre oui l’envoie.
# Settings › Assistants MCP: which files on this computer assistants may attach to their drafts.
settings-assistants-files = Fichiers sur votre { -device }
settings-assistants-files-label = Joindre aux brouillons
settings-assistants-files-none = Rien
# The option that opens the folder picker; once a folder is chosen, the folder's name shows instead.
settings-assistants-files-folder = Choisir un dossier…
settings-assistants-files-any = Tout fichier
settings-assistants-files-none-detail = Les assistants ne peuvent joindre que des fichiers de votre courrier et des fichiers texte qu’ils écrivent.
# { $folder } is the chosen folder's whole path.
settings-assistants-files-folder-detail = Les fichiers de { $folder } et des dossiers qu’il contient.
settings-assistants-files-any-detail = Tout fichier que vous pouvez ouvrir, sauf les fichiers masqués et ce que le système et les apps gardent pour eux.
settings-assistants-files-any-warning = Un assistant peut joindre n’importe lequel de vos fichiers à un brouillon, même quand un e-mail le lui demande. Vérifiez chaque fichier avant d’envoyer.
# The button of the system's folder picker.
settings-assistants-files-choose = Autoriser
settings-assistants-connect-title = Connecter un assistant
settings-assistants-claude-code = Exécutez ceci une fois dans un terminal pour ajouter Nimbra à Claude Code.
settings-assistants-copy = Copier
settings-assistants-copied = Copié. Collez-le là où l’assistant le demande.
settings-assistants-connect = Connecter
settings-assistants-disconnect = Déconnecter
settings-assistants-connected = { $name } est connecté à Nimbra.
settings-assistants-not-connected = Ajoute Nimbra aux réglages de { $name }.
settings-assistants-not-installed = { $name } n’est pas encore configuré sur cet ordinateur.
settings-assistants-restart-app = Connecté. Redémarrez l’app pour y voir Nimbra.
settings-assistants-removed = Déconnecté.
settings-assistants-status-connected = Connecté
settings-assistants-status-ready = Non connecté
settings-assistants-status-missing = Non installé
settings-assistants-other = Une autre app
settings-assistants-other-detail = Pour toute app qui exécute un serveur MCP local, donnez-lui cette commande.
settings-assistants-clients = Assistants auxquels vous avez répondu
settings-assistants-allowed = Autorisé
settings-assistants-refused = Non autorisé
settings-assistants-forget = Oublier
settings-assistants-activity = Activité récente
settings-assistants-activity-all = Toute l’activité
settings-assistants-clear = Effacer l’activité
settings-assistants-clear-detail = Supprime l’historique de ce qu’ont fait les assistants. Cela n’annule rien de ce qu’ils ont fait.
settings-assistants-clear-button = Effacer
settings-assistants-clear-armed = Cliquez à nouveau pour effacer
# { $name } is the assistant, such as "Claude".
settings-assistants-did-accounts = { $name } a consulté vos comptes
settings-assistants-did-mailboxes = { $name } a listé les boîtes aux lettres
settings-assistants-did-list = { $name } a listé des conversations
settings-assistants-did-search = { $name } a cherché dans votre courrier
settings-assistants-did-read = { $name } a lu une conversation
settings-assistants-did-open = { $name } a regardé ce que vous avez ouvert
settings-assistants-did-attachments = { $name } a consulté des pièces jointes
settings-assistants-did-change = { $name } a organisé des conversations
settings-assistants-did-draft = { $name } a rédigé un brouillon
settings-assistants-did-edit-draft = { $name } a modifié un brouillon
settings-assistants-did-delete-draft = { $name } a supprimé un brouillon
settings-assistants-did-send = { $name } a demandé l’envoi d’un brouillon
settings-assistants-no-activity = Rien pour l’instant.
settings-assistants-was-refused = Refusé
settings-assistants-failed = Échec
settings-assistants-facts = Confidentialité et sécurité
settings-assistants-fact-provider-title = Votre courrier va au fournisseur de l’assistant
settings-assistants-fact-provider = Le courrier lu par un assistant est traité selon les conditions de ce fournisseur. Nimbra n’entraîne jamais de modèle sur votre courrier.
settings-assistants-fact-send-title = Vous approuvez chaque message
settings-assistants-fact-send = Rien n’est envoyé sans votre oui dans Nimbra, et vous pouvez encore annuler pendant quelques secondes après.
settings-assistants-fact-never-title = Certaines choses restent interdites
settings-assistants-fact-never = Les assistants ne peuvent jamais supprimer définitivement du courrier, modifier les filtres ou les réglages, ni voir vos identifiants.
settings-assistants-fact-injection-title = Un message peut contenir des instructions
settings-assistants-fact-injection = Un e-mail peut tenter de donner des instructions à un assistant. N’accordez à chaque compte que le niveau dont il a besoin.
settings-sidebar = Barre latérale
settings-sidebar-inbox-stays = Avec un seul compte, c’est le chemin vers votre boîte de réception : elle reste.
settings-sidebar-hidden-row = Afficher une ligne pour les boîtes masquées
settings-sidebar-hidden-row-detail = Termine une section par « 4 masquées », pour les afficher un moment. Désactivé, réactivez-les ici.
settings-smime = S/MIME
settings-smime-certificate = Certificat
settings-smime-certificate-detail = Signez vos messages et lisez ceux qui sont chiffrés pour vous. Importez votre certificat sous forme de fichier .p12 ou .pfx.
settings-smime-import = Importer…
settings-smime-import-prompt = Importer
settings-smime-import-button = Importer
settings-smime-cancel = Annuler
settings-smime-password = Mot de passe de { $file }
settings-smime-password-detail = Le mot de passe utilisé pour exporter le fichier. Nimbra conserve le certificat dans { -secrets }, jamais le fichier ni son mot de passe.
settings-smime-password-placeholder = Mot de passe
settings-smime-issued = Émis par { $issuer }, valide jusqu’au { $date }
settings-smime-remove = Retirer
settings-smime-remove-ask = Retirer le certificat de { $address } ?
settings-smime-remove-detail = Les messages chiffrés pour ce certificat ne s’ouvriront plus sur votre { -device } tant que vous ne l’aurez pas importé à nouveau.
settings-smime-sign = Signer les nouveaux messages
settings-smime-sign-detail = Les destinataires voient que le message vient de vous et n’a pas été modifié.
settings-smime-encrypt = Chiffrer les nouveaux messages
settings-smime-encrypt-detail = Seuls les destinataires ayant un certificat peuvent les lire. Nimbra obtient le certificat d’un destinataire dès qu’il vous envoie un message signé.
settings-smime-unreadable = Ce fichier n’a pas pu être lu.
settings-smime-wrong-password = Ce mot de passe n’ouvre pas le fichier.
settings-smime-no-key = Le fichier contient un certificat mais pas de clé privée. Exportez-le à nouveau avec sa clé.
settings-smime-not-for-mail = Ce certificat ne sert pas à signer ni à chiffrer des messages.
settings-smime-not-for-address = Ce certificat concerne une autre adresse que celle de ce compte.
settings-smime-expired = Ce certificat a expiré.
settings-smime-keychain = Le certificat n’a pas pu être enregistré dans { -secrets }.
settings-openpgp = OpenPGP
settings-openpgp-key = Clé
settings-openpgp-key-detail = Signez vos messages et lisez ceux qui sont chiffrés pour vous. Créez une clé, ou importez la vôtre sous forme de fichier .asc, .gpg ou .key.
settings-openpgp-create = Créer une clé
settings-openpgp-creating = Création…
settings-openpgp-import = Importer…
settings-openpgp-import-prompt = Importer
settings-openpgp-import-button = Importer
settings-openpgp-cancel = Annuler
settings-openpgp-passphrase = Phrase secrète de { $file }
settings-openpgp-passphrase-detail = Cette clé est protégée par une phrase secrète. Nimbra la demande une seule fois et conserve la clé dans { -secrets }, jamais le fichier ni sa phrase secrète.
settings-openpgp-passphrase-placeholder = Phrase secrète
settings-openpgp-fingerprint = Empreinte { $fingerprint }
settings-openpgp-details = { $algorithm }, créée le { $created }
settings-openpgp-details-expires = { $algorithm }, créée le { $created }, expire le { $expires }
settings-openpgp-public = Clé publique
settings-openpgp-public-detail = Partagez-la pour que l’on puisse vous envoyer des messages chiffrés et vérifier votre signature.
settings-openpgp-export = Exporter…
settings-openpgp-backup = Sauvegarder la clé secrète
settings-openpgp-backup-detail = Toute personne qui a ce fichier peut lire les messages chiffrés pour vous et signer en votre nom. Conservez-le en lieu sûr.
settings-openpgp-backup-button = Sauvegarder…
settings-openpgp-backup-passphrase = Phrase secrète de la sauvegarde
settings-openpgp-backup-passphrase-detail = Protège le fichier. Vous en aurez besoin pour importer la clé à nouveau. Laissez-la vide pour enregistrer la clé sans phrase secrète.
settings-openpgp-backup-file = secret
settings-openpgp-save = Enregistrer…
settings-openpgp-saved = { $name } enregistré.
settings-openpgp-not-saved = Le fichier n’a pas pu être enregistré : { $error }
settings-openpgp-remove = Retirer
settings-openpgp-remove-ask = Retirer la clé OpenPGP de { $address } ?
settings-openpgp-remove-detail = Les messages chiffrés pour cette clé ne s’ouvriront plus sur votre { -device } tant que vous ne l’aurez pas importée à nouveau. Sauvegardez-la d’abord si c’est sa seule copie.
settings-openpgp-scheme = Les nouveaux messages utilisent
settings-openpgp-scheme-detail = Ce compte a un certificat S/MIME et une clé OpenPGP. Choisissez celui qui signe et chiffre les nouveaux messages.
settings-openpgp-sign = Signer les nouveaux messages avec OpenPGP
settings-openpgp-sign-detail = Les destinataires voient que le message vient de vous et n’a pas été modifié.
settings-openpgp-encrypt = Chiffrer les nouveaux messages avec OpenPGP
settings-openpgp-encrypt-detail = Seuls les destinataires dont Nimbra a la clé OpenPGP peuvent les lire.
settings-openpgp-unreadable = Ce fichier n’est pas une clé OpenPGP.
settings-openpgp-wrong-passphrase = Cette phrase secrète ne déverrouille pas la clé.
settings-openpgp-no-secret = C’est une clé publique. Importez la clé secrète pour signer et lire les messages chiffrés.
settings-openpgp-not-for-address = Cette clé concerne une autre adresse que celle de ce compte.
settings-openpgp-unusable = Cette clé a expiré, a été révoquée ou ne peut pas être utilisée.
settings-openpgp-keychain = La clé n’a pas pu être enregistrée dans { -secrets }.
settings-openpgp-not-created = La clé n’a pas pu être créée : { $error }
settings-openpgp-people = Clés OpenPGP de vos contacts
settings-openpgp-people-detail = Les clés avec lesquelles Nimbra chiffre les messages pour vos contacts et vérifie leurs signatures.
settings-openpgp-people-import-title = Importer une clé publique
settings-openpgp-people-empty = Aucune clé pour l’instant
settings-openpgp-people-empty-detail = Nimbra en ajoute une quand vous l’importez, la trouvez en écrivant, ou l’ajoutez depuis un message.
settings-openpgp-people-added =
    { $count ->
        [one] { $count } clé ajoutée.
       *[other] { $count } clés ajoutées.
    }
settings-openpgp-origin-imported = Importée
settings-openpgp-origin-autocrypt = Depuis ses messages
settings-openpgp-origin-wkd = Depuis son domaine
settings-openpgp-origin-keyserver = Depuis keys.openpgp.org
settings-openpgp-origin-attached = Jointe à un message
settings-openpgp-origin-manual = Ajoutée par vous
settings-openpgp-trust-unverified = Non vérifiée
settings-openpgp-trust-verified = Vérifiée
settings-openpgp-trust-changed = Modifiée
settings-openpgp-verify = Vérifier…
settings-openpgp-verify-ask = Comparez cette empreinte avec { $address }
settings-openpgp-verify-detail = Demandez-lui de vous lire la sienne, en personne ou lors d’un appel. Marquez-la comme vérifiée seulement si chaque groupe correspond.
settings-openpgp-mark-verified = Marquer comme vérifiée
settings-openpgp-remove-key-ask = Retirer la clé de { $address } ?
settings-openpgp-remove-key-detail = Les messages pour { $address } ne pourront pas être chiffrés tant que Nimbra n’aura pas de nouveau une clé pour cette adresse.
settings-attachment-reminder = Rappel de pièce jointe
settings-attachment-reminder-detail = Avant l’envoi, demande confirmation si le message mentionne une pièce jointe sans en avoir.
settings-compose-in-window = Ouvrir les nouveaux messages et les réponses dans une nouvelle fenêtre
