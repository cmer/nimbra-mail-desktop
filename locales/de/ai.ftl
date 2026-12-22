# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Auf diesem { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Anderer Dienst
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Auf diesem { -device }

## Settings › AI

settings-tab-ai = KI
settings-ai-on = Schreibhilfe
settings-ai-on-detail = Zusammenfassungen, Übersetzungen und Überarbeitungen von einem Modell deiner Wahl. Nimbra hat keinen eigenen Server: Anfragen gehen nur dorthin, wo du es unten festlegst.
settings-ai-missing-model = Wähle unten ein Modell. Bis dahin bleibt die Schreibhilfe in deinen E-Mails ausgeblendet.
settings-ai-missing-key = Füge unten deinen API-Schlüssel hinzu. Bis dahin bleibt die Schreibhilfe in deinen E-Mails ausgeblendet.
settings-ai-missing-program = Das Programm ist nicht dort installiert, wo Nimbra sucht. Installiere es und melde dich an, oder wähle einen anderen Anbieter. Bis dahin bleibt die Schreibhilfe in deinen E-Mails ausgeblendet.
settings-ai-missing-address = Diese Adresse ist nicht nutzbar: Sie braucht https oder einfaches http zu localhost. Bis das behoben ist, bleibt die Schreibhilfe in deinen E-Mails ausgeblendet.
settings-ai-provider = Wohin Anfragen gehen
settings-ai-provider-label = Anbieter
settings-ai-stays-local = Bleibt auf diesem { -device }: Deine E-Mails werden nirgendwohin gesendet.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Sendet die E-Mails, zu denen du fragst, an { $provider }, zu dessen Bedingungen.
settings-ai-voice = Schreiben wie ich
settings-ai-voice-detail-local = Zeigt dem Modell bis zu 10 E-Mails, die du gesendet hast, damit seine Texte nach dir klingen. Sie bleiben auf diesem { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Zeigt dem Modell bis zu 10 E-Mails, die du gesendet hast, damit seine Texte nach dir klingen. Sie werden mit deiner Anfrage an { $provider } gesendet.
settings-ai-address = Adresse
settings-ai-address-local-detail = Wo Ollama, LM Studio, llama.cpp oder Jan auf diesem { -device } erreichbar ist.
settings-ai-address-detail = Die OpenAI-kompatible Adresse des Dienstes, beginnend mit https://.
settings-ai-address-invalid = Verwende eine https://-Adresse oder eine http://-Adresse auf diesem { -device }.
settings-ai-detecting = Suche nach Ollama und LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Läuft gerade: { $runtimes }
settings-ai-detected-none = Unter den üblichen Adressen läuft nichts.
settings-ai-install-hint = Installiere Ollama oder LM Studio und lade dann ein Modell wie qwen3.5:9b oder gemma4:12b.
settings-ai-key = API-Schlüssel
settings-ai-key-placeholder = API-Schlüssel einfügen
settings-ai-key-detail = Wird in { -secrets } aufbewahrt und nie wieder angezeigt.
settings-ai-key-optional = Nur wenn der Dienst einen verlangt. Wird in { -secrets } aufbewahrt.
settings-ai-key-saved = In { -secrets } gespeichert.
settings-ai-key-save = Speichern
settings-ai-key-forget = Vergessen
settings-ai-model = Modell
settings-ai-model-default = Standard
settings-ai-model-detail = Die Modelle, die dir dieser Anbieter anbietet.
settings-ai-models-loading = Modelle werden geladen…
settings-ai-models-unavailable = Keine Modelle
settings-ai-models-none = Dieser Anbieter bietet keine Modelle an.
settings-ai-models-none-local = Noch keine Modelle. Lade eines und klicke dann auf Aktualisieren.
settings-ai-models-no-runtime = Nichts läuft. Starte Ollama oder LM Studio und klicke dann auf Aktualisieren.
settings-ai-models-no-key = Speichere zuerst deinen API-Schlüssel.
settings-ai-models-refused = Der Schlüssel wurde abgelehnt.
settings-ai-refresh = Aktualisieren
settings-ai-limit = Maximale Antwortlänge
settings-ai-limit-detail = So viel darf ein Modell für eine Antwort höchstens schreiben, in Tokens, sein Nachdenken eingeschlossen. Erhöhe sie, wenn Antworten enden, bevor sie fertig sind.
settings-ai-cli-program = Programm
settings-ai-cli-missing = Nicht gefunden. Installiere es, melde dich an und öffne dies dann erneut.
settings-ai-cli-model-detail = Standard ist das Modell, das Claude Code wählt. Die anderen sind immer das neueste ihrer Art.
settings-ai-codex-model-detail = Das Modell, das Codex für dich wählt.
settings-ai-claude-code-note = Läuft über dein eigenes Claude Code, mit deinem Claude-Abo und zu den Bedingungen von Anthropic. Nimbra liest deine Anmeldung nie und gibt ihm keine Werkzeuge.
settings-ai-codex-note = Läuft über dein eigenes Codex, mit deinem ChatGPT-Abo oder Schlüssel und zu den Bedingungen von OpenAI. Nimbra liest deine Anmeldung nie und stoppt es, wenn es ein Werkzeug nutzen will.
settings-ai-gemini-note = Hol dir einen Schlüssel in Google AI Studio, aus einem Cloud-Projekt mit aktivierter Abrechnung. In Googles kostenloser Stufe kann das, was du sendest, zur Verbesserung von Googles Produkten genutzt und von seinen Prüfern gelesen werden.
settings-ai-antigravity-model-detail = Die Modelle, die dein Antigravity anbietet. Standard ist das, das es selbst wählt.
settings-ai-antigravity-note = Läuft über dein eigenes Antigravity, mit deinem Google-Konto oder Schlüssel und zu den Bedingungen von Google. Nimbra liest deine Anmeldung nie und stoppt es, wenn es ein Werkzeug nutzen will. Braucht Version 1.5.1 oder neuer.
settings-ai-try = Ausprobieren
settings-ai-try-detail = Korrigiert einen kurzen Satz, um zu prüfen, ob es antwortet.
settings-ai-try-button = Testen
settings-ai-try-running = Wird gefragt…
# { $answer }: the model's answer.
settings-ai-try-worked = Es funktioniert: „{ $answer }“
settings-ai-facts = So funktioniert es
settings-ai-fact-server = Nimbra hat keinen KI-Dienst und keinen Server dazwischen: Es spricht direkt mit dem Anbieter deiner Wahl, mit deinem eigenen Schlüssel oder deiner Anmeldung.
settings-ai-fact-review = Ein Modell sendet, verschiebt oder ändert nichts. Du siehst jede Antwort zuerst und entscheidest, was du behältst.
settings-ai-fact-tools = Modelle bekommen den Text, zu dem du fragst, und sonst nichts: keine Werkzeuge, keine Dateien, keine anderen E-Mails.

## The reader's card

ai-card-summary = Zusammenfassung
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Übersetzung · { $language }
ai-card-thinking = Denkt nach…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] wie { $count } deiner E-Mails
   *[other] wie { $count } deiner E-Mails
}
ai-card-copy = Kopieren
ai-card-again = Erneut versuchen
ai-card-close = Schließen
ai-card-open-settings = Einstellungen öffnen
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Dadurch wird die Konversation an { $provider } gesendet, zu dessen Bedingungen. Du wirst nur einmal gefragt.
ai-card-continue = Fortfahren
ai-card-cancel = Abbrechen
ai-menu-summarize = Zusammenfassen
ai-menu-translate = Nachricht übersetzen
ai-menu-translate-to = Übersetzen in…
ai-language-search = Sprachen suchen
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = In „{ $language }“ übersetzen
ai-review-go = Los

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Schreibhilfe
ai-menu-write = Schreiben…
ai-menu-reply = Antworten…
ai-menu-tone = Ton ändern…
ai-menu-ask = Fragen…
ai-menu-back = Zurück
ai-action-write = Schreiben
ai-action-reply = Antworten
ai-action-improve = Verbessern
ai-action-fix-grammar = Grammatik korrigieren
ai-action-shorten = Kürzen
ai-action-expand = Erweitern
ai-action-ask = Fragen
ai-tone-friendlier = Freundlicher
ai-tone-more-formal = Förmlicher
ai-tone-more-direct = Direkter
ai-tone-more-confident = Selbstbewusster
ai-card-title = Schreibhilfe
ai-ask-write = Was soll drinstehen?
ai-ask-reply = Was soll die Antwort sagen? (optional)
ai-ask-ask = Was soll sich ändern?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Zusagen
ai-chip-decline = Höflich absagen
ai-chip-more-time = Um mehr Zeit bitten
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Dadurch wird, was du geschrieben hast, und die Konversation, auf die du antwortest, an { $provider } gesendet, zu dessen Bedingungen. Du wirst nur einmal gefragt.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Dadurch werden dein Text, die Konversation, auf die du antwortest, und bis zu 10 früher gesendete E-Mails als Beispiele dafür, wie du schreibst, an { $provider } gesendet, zu dessen Bedingungen. Du wirst nur einmal gefragt.
ai-review-nothing = Schreib zuerst etwas oder wähle den Text aus, der geändert werden soll.
ai-review-replace = Ersetzen
ai-review-insert = Einfügen
ai-review-apply-tip = In die Nachricht übernehmen
ai-review-stop = Stoppen
ai-review-discard = Verwerfen

## What went wrong (`AiError`)

ai-error-not-set-up = Die Schreibhilfe ist noch nicht eingerichtet: Wähle einen Anbieter und ein Modell unter Einstellungen › KI.
ai-error-bad-endpoint = Diese Adresse kann nicht verwendet werden. Verwende https://, oder http:// nur auf diesem { -device }.
ai-error-unreachable = Keine Antwort. Läuft das Modell, und bist du online?
ai-error-unauthorized = Der Schlüssel oder die Anmeldung wurde abgelehnt.
ai-error-rate-limited = Der Anbieter ist ausgelastet oder das Limit deines Abos ist erreicht. Versuche es später noch einmal.
ai-error-no-such-model = Dieses Modell ist nicht verfügbar. Wähle unter Einstellungen › KI ein anderes.
ai-error-too-long = Das ist zu lang für dieses Modell.
ai-error-provider = Der Anbieter konnte diesmal nicht antworten.
ai-error-bad-answer = Die Antwort konnte nicht gelesen werden.
ai-error-cli-missing = Das Programm ist nicht dort installiert, wo Nimbra sucht.
ai-error-cli-signed-out = Es ist nicht angemeldet. Öffne es in einem Terminal und melde dich zuerst an.
ai-error-tool-refused = Es wollte ein Werkzeug nutzen, deshalb hat Nimbra es gestoppt.
ai-error-cli-outdated = Diese Version ist zu alt für Nimbra. Aktualisiere sie und versuche es dann noch einmal.
ai-error-cli-extras = Es hat Hooks oder MCP-Server eingerichtet, die laufen könnten, bevor Nimbra sie stoppen kann. Entferne sie oder wähle einen anderen Anbieter.
ai-error-timed-out = Keine Antwort in der vorgesehenen Zeit.
ai-error-cancelled = Gestoppt.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Die Antwort hat das Limit von { $limit } Tokens erreicht und endete, bevor sie fertig war.
ai-limit-change = Limit ändern
