# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = On this { -device }
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Other service
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = On this { -device }

## Settings › AI

settings-tab-ai = AI
settings-ai-on = Writing help
settings-ai-on-detail = Summaries, translations and edits from a model you choose. Nimbra has no server of its own: requests go only where you pick below.
settings-ai-missing-model = Choose a model below. Until then, writing help stays hidden in your mail.
settings-ai-missing-key = Add your API key below. Until then, writing help stays hidden in your mail.
settings-ai-missing-program = The program isn't installed where Nimbra looks. Install it and sign in, or choose another provider. Until then, writing help stays hidden in your mail.
settings-ai-missing-address = This address can't be used: it needs https, or plain http to localhost. Until it's fixed, writing help stays hidden in your mail.
settings-ai-provider = Where requests go
settings-ai-provider-label = Provider
settings-ai-stays-local = Stays on this { -device }: your mail isn't sent anywhere.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Sends the mail you ask about to { $provider }, under its terms.
settings-ai-voice = Write like me
settings-ai-voice-detail-local = Shows the model up to 10 emails you sent, so what it writes sounds like you. They stay on this { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Shows the model up to 10 emails you sent, so what it writes sounds like you. They are sent to { $provider } with your request.
settings-ai-address = Address
settings-ai-address-local-detail = Where Ollama, LM Studio, llama.cpp or Jan listens on this { -device }.
settings-ai-address-detail = The service's OpenAI-compatible address, starting with https://.
settings-ai-address-invalid = Use an https:// address, or an http:// one on this { -device }.
settings-ai-detecting = Looking for Ollama and LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Running now: { $runtimes }
settings-ai-detected-none = Nothing is running at the usual addresses.
settings-ai-install-hint = Install Ollama or LM Studio, then pull a model such as qwen3.5:9b or gemma4:12b.
settings-ai-key = API key
settings-ai-key-placeholder = Paste your API key
settings-ai-key-detail = Kept in { -secrets }, never shown again.
settings-ai-key-optional = Only if the service asks for one. Kept in { -secrets }.
settings-ai-key-saved = Saved in { -secrets }.
settings-ai-key-save = Save
settings-ai-key-forget = Forget
settings-ai-model = Model
settings-ai-model-default = Default
settings-ai-model-detail = The models this provider offers you.
settings-ai-models-loading = Loading models…
settings-ai-models-unavailable = No models
settings-ai-models-none = It offers no models.
settings-ai-models-none-local = No models yet. Pull one, then Refresh.
settings-ai-models-no-runtime = Nothing is running. Start Ollama or LM Studio, then Refresh.
settings-ai-models-no-key = Save your API key first.
settings-ai-models-refused = The key was refused.
settings-ai-refresh = Refresh
settings-ai-limit = Answer length limit
settings-ai-limit-detail = The most a model may write for one answer, in tokens, its thinking included. Raise it if answers stop before they're finished.
settings-ai-cli-program = Program
settings-ai-cli-missing = Not found. Install it and sign in, then open this again.
settings-ai-cli-model-detail = Default is the model Claude Code picks. The others are always its latest of that kind.
settings-ai-codex-model-detail = The model Codex picks for you.
settings-ai-claude-code-note = Runs through your own Claude Code, on your Claude plan and under Anthropic's terms. Nimbra never reads your sign-in, and gives it no tools.
settings-ai-codex-note = Runs through your own Codex, on your ChatGPT plan or key and under OpenAI's terms. Nimbra never reads your sign-in, and stops it if it tries to use a tool.
settings-ai-gemini-note = Get a key in Google AI Studio, from a Cloud project with billing turned on. On Google's free tier, what you send may be used to improve Google's products and read by its reviewers.
settings-ai-antigravity-model-detail = The models your Antigravity offers. Default is the one it picks.
settings-ai-antigravity-note = Runs through your own Antigravity, on your Google account or key and under Google's terms. Nimbra never reads your sign-in, and stops it if it tries to use a tool. Needs version 1.5.1 or newer.
settings-ai-try = Try it
settings-ai-try-detail = Fixes a short sentence, to check it answers.
settings-ai-try-button = Try
settings-ai-try-running = Asking…
# { $answer }: the model's answer.
settings-ai-try-worked = It works: “{ $answer }”
settings-ai-facts = How it works
settings-ai-fact-server = Nimbra has no AI service and no server in between: it talks straight to the provider you choose, with your own key or sign-in.
settings-ai-fact-review = Nothing is sent, moved or changed by a model. You see every answer first, and choose what to keep.
settings-ai-fact-tools = Models get the text you ask about and nothing else: no tools, no files, no other mail.

## The reader's card

ai-card-summary = Summary
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Translation · { $language }
ai-card-thinking = Thinking…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] like { $count } of your emails
   *[other] like { $count } of your emails
}
ai-card-copy = Copy
ai-card-again = Try again
ai-card-close = Close
ai-card-open-settings = Open Settings
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = This sends the conversation to { $provider }, under its terms. You'll be asked only once.
ai-card-continue = Continue
ai-card-cancel = Cancel
ai-menu-summarize = Summarize
ai-menu-translate = Translate message
ai-menu-translate-to = Translate to…
ai-language-search = Search languages
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Translate to “{ $language }”
ai-review-go = Go

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Writing help
ai-menu-write = Write…
ai-menu-reply = Reply…
ai-menu-tone = Change tone…
ai-menu-ask = Ask…
ai-menu-back = Back
ai-action-write = Write
ai-action-reply = Reply
ai-action-improve = Improve
ai-action-fix-grammar = Fix grammar
ai-action-shorten = Shorten
ai-action-expand = Expand
ai-action-ask = Ask
ai-tone-friendlier = Friendlier
ai-tone-more-formal = More formal
ai-tone-more-direct = More direct
ai-tone-more-confident = More confident
ai-card-title = Writing help
ai-ask-write = What should it say?
ai-ask-reply = What should the reply say? (optional)
ai-ask-ask = What should change?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Accept
ai-chip-decline = Decline politely
ai-chip-more-time = Ask for more time
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = This sends what you wrote, and the conversation you reply to, to { $provider }, under its terms. You'll be asked only once.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = This sends what you wrote, the conversation you reply to, and up to 10 emails you sent before, as examples of how you write, to { $provider }, under its terms. You'll be asked only once.
ai-review-nothing = Write something first, or select the text to change.
ai-review-replace = Replace
ai-review-insert = Insert
ai-review-apply-tip = Put it in the message
ai-review-stop = Stop
ai-review-discard = Discard

## What went wrong (`AiError`)

ai-error-not-set-up = Writing help isn't set up yet: choose a provider and a model in Settings › AI.
ai-error-bad-endpoint = That address can't be used. Use https://, or http:// only on this { -device }.
ai-error-unreachable = Nothing answered. Is the model running, and are you online?
ai-error-unauthorized = The key or sign-in was refused.
ai-error-rate-limited = The provider is busy or your plan's limit is reached. Try again later.
ai-error-no-such-model = That model isn't available. Pick another in Settings › AI.
ai-error-too-long = That's too long for this model.
ai-error-provider = The provider couldn't answer this time.
ai-error-bad-answer = The answer couldn't be read.
ai-error-cli-missing = The program isn't installed where Nimbra looks.
ai-error-cli-signed-out = It isn't signed in. Open it in a terminal and sign in first.
ai-error-tool-refused = It tried to use a tool, so Nimbra stopped it.
ai-error-cli-outdated = This version is too old for Nimbra. Update it, then try again.
ai-error-cli-extras = It has hooks or MCP servers set up, which could run before Nimbra can stop them. Remove them, or choose another provider.
ai-error-timed-out = No answer in time.
ai-error-cancelled = Stopped.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = The answer reached the limit of { $limit } tokens and stopped before it was finished.
ai-limit-change = Change limit
