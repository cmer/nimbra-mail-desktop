# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Sur votre { -device }
ai-provider-anthropic = API Anthropic
ai-provider-openai = API OpenAI
ai-provider-gemini = API Gemini
ai-provider-custom = Autre service
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Sur votre { -device }

## Settings › AI

settings-tab-ai = IA
settings-ai-on = Aide à la rédaction
settings-ai-on-detail = Résumés, traductions et retouches par un modèle de votre choix. Nimbra n’a aucun serveur à lui : les requêtes vont uniquement là où vous le choisissez ci-dessous.
settings-ai-missing-model = Choisissez un modèle ci-dessous. D’ici là, l’Aide à la rédaction reste masquée dans vos e-mails.
settings-ai-missing-key = Ajoutez votre clé d’API ci-dessous. D’ici là, l’Aide à la rédaction reste masquée dans vos e-mails.
settings-ai-missing-program = Le programme n’est pas installé là où Nimbra le cherche. Installez-le et connectez-vous, ou choisissez un autre fournisseur. D’ici là, l’Aide à la rédaction reste masquée dans vos e-mails.
settings-ai-missing-address = Cette adresse est inutilisable : elle doit être en https, ou en http simple vers localhost. Tant que ce n’est pas corrigé, l’Aide à la rédaction reste masquée dans vos e-mails.
settings-ai-provider = Destination des requêtes
settings-ai-provider-label = Fournisseur
settings-ai-stays-local = Reste sur votre { -device } : votre courrier n’est envoyé nulle part.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Envoie à { $provider } le courrier concerné par votre demande, selon ses conditions.
settings-ai-voice = Écrire comme moi
settings-ai-voice-detail-local = Montre au modèle jusqu’à 10 e-mails que vous avez envoyés, pour que ses textes vous ressemblent. Ils restent sur votre { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Montre au modèle jusqu’à 10 e-mails que vous avez envoyés, pour que ses textes vous ressemblent. Ils sont envoyés à { $provider } avec votre demande.
settings-ai-address = Adresse
settings-ai-address-local-detail = L’adresse où Ollama, LM Studio, llama.cpp ou Jan écoute sur votre { -device }.
settings-ai-address-detail = L’adresse compatible OpenAI du service, commençant par https://.
settings-ai-address-invalid = Utilisez une adresse https://, ou http:// sur votre { -device }.
settings-ai-detecting = Recherche d’Ollama et de LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = En cours d’exécution : { $runtimes }
settings-ai-detected-none = Rien ne tourne aux adresses habituelles.
settings-ai-install-hint = Installez Ollama ou LM Studio, puis téléchargez un modèle comme qwen3.5:9b ou gemma4:12b.
settings-ai-key = Clé API
settings-ai-key-placeholder = Collez votre clé API
settings-ai-key-detail = Conservée dans { -secrets }, jamais réaffichée.
settings-ai-key-optional = Seulement si le service en demande une. Conservée dans { -secrets }.
settings-ai-key-saved = Enregistrée dans { -secrets }.
settings-ai-key-save = Enregistrer
settings-ai-key-forget = Oublier
settings-ai-model = Modèle
settings-ai-model-default = Par défaut
settings-ai-model-detail = Les modèles que ce fournisseur vous propose.
settings-ai-models-loading = Chargement des modèles…
settings-ai-models-unavailable = Aucun modèle
settings-ai-models-none = Il ne propose aucun modèle.
settings-ai-models-none-local = Aucun modèle pour l’instant. Téléchargez-en un, puis actualisez.
settings-ai-models-no-runtime = Rien ne tourne. Lancez Ollama ou LM Studio, puis actualisez.
settings-ai-models-no-key = Enregistrez d’abord votre clé API.
settings-ai-models-refused = La clé a été refusée.
settings-ai-refresh = Actualiser
settings-ai-limit = Longueur maximale des réponses
settings-ai-limit-detail = Le maximum qu’un modèle peut écrire pour une réponse, en tokens, sa réflexion comprise. Augmentez-la si les réponses s’arrêtent avant d’être finies.
settings-ai-cli-program = Programme
settings-ai-cli-missing = Introuvable. Installez-le et connectez-vous, puis rouvrez cette page.
settings-ai-cli-model-detail = Par défaut, Claude Code choisit le modèle. Les autres sont toujours son modèle le plus récent de ce type.
settings-ai-codex-model-detail = Le modèle que Codex choisit pour vous.
settings-ai-claude-code-note = Passe par votre propre Claude Code, avec votre forfait Claude et selon les conditions d’Anthropic. Nimbra ne lit jamais votre connexion et ne lui donne aucun outil.
settings-ai-codex-note = Passe par votre propre Codex, avec votre forfait ChatGPT ou votre clé et selon les conditions d’OpenAI. Nimbra ne lit jamais votre connexion et l’arrête s’il tente d’utiliser un outil.
settings-ai-gemini-note = Obtenez une clé dans Google AI Studio, depuis un projet Cloud avec la facturation activée. Avec l’offre gratuite de Google, ce que vous envoyez peut servir à améliorer ses produits et être lu par ses évaluateurs.
settings-ai-antigravity-model-detail = Les modèles que votre Antigravity propose. Par défaut, c’est celui qu’il choisit.
settings-ai-antigravity-note = Passe par votre propre Antigravity, avec votre compte Google ou votre clé et selon les conditions de Google. Nimbra ne lit jamais votre connexion et l’arrête s’il tente d’utiliser un outil. Nécessite la version 1.5.1 ou plus récente.
settings-ai-try = Essayer
settings-ai-try-detail = Corrige une phrase courte, pour vérifier qu’il répond.
settings-ai-try-button = Essayer
settings-ai-try-running = Envoi de la demande…
# { $answer }: the model's answer.
settings-ai-try-worked = Ça marche : « { $answer } »
settings-ai-facts = Comment ça marche
settings-ai-fact-server = Nimbra n’a ni service d’IA ni serveur intermédiaire : il s’adresse directement au fournisseur que vous choisissez, avec votre propre clé ou connexion.
settings-ai-fact-review = Aucun modèle n’envoie, ne déplace ni ne modifie quoi que ce soit. Vous voyez chaque réponse d’abord, et choisissez ce que vous gardez.
settings-ai-fact-tools = Les modèles reçoivent le texte concerné et rien d’autre : aucun outil, aucun fichier, aucun autre message.

## The reader's card

ai-card-summary = Résumé
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Traduction · { $language }
ai-card-thinking = Réflexion…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] d’après { $count } de vos e-mails
   *[other] d’après { $count } de vos e-mails
}
ai-card-copy = Copier
ai-card-again = Réessayer
ai-card-close = Fermer
ai-card-open-settings = Ouvrir les Réglages
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = La conversation sera envoyée à { $provider }, selon ses conditions. Cette question ne vous sera posée qu’une fois.
ai-card-continue = Continuer
ai-card-cancel = Annuler
ai-menu-summarize = Résumer
ai-menu-translate = Traduire le message
ai-menu-translate-to = Traduire en…
ai-language-search = Rechercher une langue
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Traduire en « { $language } »
ai-review-go = Générer

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Aide à la rédaction
ai-menu-write = Écrire…
ai-menu-reply = Répondre…
ai-menu-tone = Changer le ton…
ai-menu-ask = Demander…
ai-menu-back = Retour
ai-action-write = Écrire
ai-action-reply = Répondre
ai-action-improve = Améliorer
ai-action-fix-grammar = Corriger la grammaire
ai-action-shorten = Raccourcir
ai-action-expand = Développer
ai-action-ask = Demander
ai-tone-friendlier = Plus amical
ai-tone-more-formal = Plus formel
ai-tone-more-direct = Plus direct
ai-tone-more-confident = Plus assuré
ai-card-title = Aide à la rédaction
ai-ask-write = Que doit-il dire ?
ai-ask-reply = Que doit dire la réponse ? (facultatif)
ai-ask-ask = Que faut-il changer ?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Accepter
ai-chip-decline = Refuser poliment
ai-chip-more-time = Demander plus de temps
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Votre texte, et la conversation à laquelle vous répondez, seront envoyés à { $provider }, selon ses conditions. Cette question ne vous sera posée qu’une fois.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Ceci envoie à { $provider }, selon ses conditions, ce que vous avez écrit, la conversation à laquelle vous répondez et jusqu’à 10 e-mails que vous avez déjà envoyés, comme exemples de votre façon d’écrire. La question ne vous sera posée qu’une fois.
ai-review-nothing = Écrivez d’abord quelque chose, ou sélectionnez le texte à modifier.
ai-review-replace = Remplacer
ai-review-insert = Insérer
ai-review-apply-tip = Placer dans le message
ai-review-stop = Arrêter
ai-review-discard = Supprimer

## What went wrong (`AiError`)

ai-error-not-set-up = L’aide à la rédaction n’est pas encore configurée : choisissez un fournisseur et un modèle dans Réglages › IA.
ai-error-bad-endpoint = Cette adresse ne peut pas être utilisée. Utilisez https://, ou http:// seulement sur votre { -device }.
ai-error-unreachable = Aucune réponse. Le modèle est-il lancé, et êtes-vous en ligne ?
ai-error-unauthorized = La clé ou la connexion a été refusée.
ai-error-rate-limited = Le fournisseur est surchargé ou la limite de votre forfait est atteinte. Réessayez plus tard.
ai-error-no-such-model = Ce modèle n’est pas disponible. Choisissez-en un autre dans Réglages › IA.
ai-error-too-long = C’est trop long pour ce modèle.
ai-error-provider = Le fournisseur n’a pas pu répondre cette fois.
ai-error-bad-answer = La réponse est illisible.
ai-error-cli-missing = Le programme n’est pas installé là où Nimbra le cherche.
ai-error-cli-signed-out = Il n’est pas connecté. Ouvrez-le dans un terminal et connectez-vous d’abord.
ai-error-tool-refused = Il a tenté d’utiliser un outil, alors Nimbra l’a arrêté.
ai-error-cli-outdated = Cette version est trop ancienne pour Nimbra. Mettez-la à jour, puis réessayez.
ai-error-cli-extras = Il a des hooks ou des serveurs MCP configurés, qui pourraient s’exécuter avant que Nimbra puisse les arrêter. Supprimez-les ou choisissez un autre fournisseur.
ai-error-timed-out = Pas de réponse à temps.
ai-error-cancelled = Arrêté.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = La réponse a atteint la limite de { $limit } tokens et s’est arrêtée avant d’être finie.
ai-limit-change = Modifier la limite
