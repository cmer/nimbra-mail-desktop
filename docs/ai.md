# Writing help

Nimbra can help you write and read mail with a model you choose: one that runs on your own
computer, your own API key, or the Claude Code, Codex or Antigravity you already use. Nimbra has no
server in between, keeps no account for it, and never sees what you send or get back.

- [Turning it on](#turning-it-on)
- [Choosing a model](#choosing-a-model)
- [What it can do](#what-it-can-do)
- [What is sent, and where](#what-is-sent-and-where)
- [Safety](#safety)
- [How it works](#how-it-works)

## Turning it on

**Settings › AI › Writing help.** It is off until you turn it on and choose a model. Nothing
leaves your computer before that.

## Choosing a model

| Choice | Where your text goes | What you need |
| --- | --- | --- |
| **On this computer** | Nowhere: the model runs on your computer. | [Ollama](https://ollama.com) or [LM Studio](https://lmstudio.ai) running, with a model pulled. Nimbra finds them on their usual ports. llama.cpp's server, Jan and Foundry Local work too: give their address. |
| **Anthropic** | Anthropic, under its terms. | An API key from the [Claude Console](https://console.anthropic.com). |
| **OpenAI** | OpenAI, under its terms. | An API key from the [OpenAI platform](https://platform.openai.com). |
| **Gemini** | Google, under its terms. | An API key from [Google AI Studio](https://aistudio.google.com/apikey), from a Cloud project with billing turned on: on Google's free tier, what you send may be used to improve Google's products and read by its reviewers. |
| **Another service** | That service, under its terms. | Any service that speaks OpenAI's API (OpenRouter, a work gateway), its address, and a key if it takes one. An address on this computer (localhost, or a loopback address such as 127.0.0.1) counts as local. |
| **Claude Code** | Anthropic, through your own Claude Code. | [Claude Code](https://claude.com/claude-code) installed and signed in. It runs on your Claude plan, under Anthropic's terms. |
| **Antigravity** | Google, through your own Antigravity. | [Antigravity CLI](https://antigravity.google/docs/getting-started) 1.5.1 or newer, installed and signed in with your Google account, Gemini Enterprise or a key, under Google's terms. Its models list comes from your account. While its hooks or MCP servers are set up (`~/.gemini/config/hooks.json`, `mcp_config.json`), Nimbra doesn't use it: they could run before Nimbra can stop them. |
| **Codex** | OpenAI, through your own Codex. | The [Codex CLI](https://github.com/openai/codex) installed and signed in, with ChatGPT or an API key. |

Until you choose a model, Nimbra picks the cheapest one that writes mail well: Haiku for
Claude Code and Anthropic, a nano or mini model for OpenAI, a released Flash-Lite (then Flash)
for Gemini, the lowest paid price a service
like OpenRouter lists (never a free tier, which may keep what it's sent), and on this
computer the smallest model of 3B parameters or more. Codex and Antigravity keep their own
default. A model
you choose stays.

Writing help shows in your mail only once it can answer: a model chosen, your key saved, or
the program installed. Until then, Settings › AI says what's missing.

**Answer length limit** caps how much a model may write for one answer, in tokens: 5,000,
10,000 (the default), 20,000 or 50,000. A model that thinks before it answers (Gemini 3,
GPT-5, Qwen 3) spends part of it thinking. An answer that reaches the limit shows what came,
with a warning that it stopped early and Change limit to raise it; a signature cut short is
not used. A few older models can't write as much as the limit asks for, and refuse the
request: pick a lower limit for them. Claude Code and Codex answer as their own settings say.
Gemini is asked to think little (`reasoning_effort: low`), which keeps mail tasks quick and
cheap without hurting what it writes.

Good local models for mail, in late 2026: Qwen 3.5 (4B with 8 GB of memory, 9B with 16 GB)
and Gemma 4 (12B, or 26B with 32 GB). Smaller models are quicker and write plainer text.

Keys are kept encrypted, with the key to them in your system's keychain, never in a
settings file or the log. Nimbra never reads Claude Code's, Codex's or Antigravity's sign-in: it runs the
program you installed, and that program signs in as you.

## What it can do

**While writing** (⌘J, or Ctrl+J, in the composer). It works on the text you selected, or
on the whole message when nothing is selected. Your signature and the quoted message are
left alone.

- **Write** an email, or a reply, from a few words of what you want to say.
- **Reply** to the conversation, with what you want to say if you like ("yes, but after
  2pm").
- **Improve**, **Fix grammar**, **Shorten** and **Expand**.
- **Change the tone**: friendlier, more formal, more direct, more confident.
- **Translate** into any language.
- **Ask** for anything else, in your own words.

**Write like me** (Settings › AI, off until you turn it on) makes Write, Reply, Improve,
Expand and Ask sound like you. Nimbra shows the model up to 10 emails you sent from that
account: first those to the same person, then those closest to what you asked for and wrote
so far, in the language of the message you're answering. It also counts a few habits in them
(how long they are, how they start and end, capitals), which small models follow better than
examples; Improve and Expand keep your text's own length. With fewer than three emails to
show, it writes as it does with this off. The card says how many it used ("like 7 of your
emails"). Haiku follows your habits most of the time; a larger model such as Sonnet does it
better.

The answer appears above what you're writing as it's written. **Replace** (or **Insert**)
puts it in, as one step that Undo takes back; **Try again** asks once more; **Discard**
throws it away.

**While reading.**

- **Summarize** (⌘J or Ctrl+J): what the conversation is about, what was decided, and what
  you're asked to do.
- **Translate** a message into your language: the newest from `⌘K`, or any one from its ⋯ menu. Each keeps its own translation, so you can read several side by side.

Both are in the command bar (⌘K) too, and their keys can be changed in **Settings ›
Shortcuts**.

**Making a signature** (Settings › Composing). The sparkles in the signature's toolbar
(beside Text, HTML and Preview when there's no toolbar) turn the signature's box into a
chat. Say what it should have: "my name, title and phone on the left, riangle.com and
LinkedIn on the right, violet accent". The signature it makes takes the old one's place,
and asking again changes that one ("smaller", "add my LinkedIn"). **Undo** brings back the
signature from before, until you edit it by hand.

Signatures are made for email, not for the web: tables for the layout, inline styles,
web-safe fonts in pixel sizes, colors that read on light and dark backgrounds, at most 600
pixels wide, and no scripts, forms, SVG or background pictures, so they look the same in
Outlook, Gmail and Apple Mail. A logo or photo is used only from an `https://` address you
give; the model is told never to invent one, or a phone number, address or link you didn't
give it. Whatever it answers is cleaned the same way as a signature pasted into the HTML
editor, so nothing in it can run, load from elsewhere or track who reads it.

## What is sent, and where

Only what the action needs, and only when you ask for it:

- To change text: that text.
- To reply, write a reply, or summarize: the conversation's subject, and each message's
  sender name, date and text, newest first up to a limit (smaller for models on this
  computer). Quoted history, addresses, attachments and pictures are left out. Links are
  reduced to the site they go to.
- With **Write like me** on, to write, reply, improve, expand or ask: also the text of up to
  10 emails you sent, 6,000 characters in all, without the addresses they went to, their
  subject, quoted history, signature or links. Email addresses written in them become
  `[email]` and links `[link]`; names written in them stay. Only your account's own copies of
  mail you sent are used: never drafts, forwards, deleted mail, spam or encrypted mail. What
  you wrote to other people goes to the provider with it.
  They are read from the mail kept on your computer, when you ask, and no profile of how you
  write is made or kept.
- To translate a message: that message's text.
- To make a signature: what you ask, the asks before it for that signature (while
  Settings is open), the signature you have, and your account's name.

The first time you use a provider that isn't on your computer, Nimbra says where your mail
will go and asks before sending anything. With **Write like me** on, it asks once more for
that provider, saying that emails you sent go too, the first time you write, reply, improve,
expand or ask with it.

Nothing is kept: Nimbra doesn't save your requests or the answers, and asks the CLIs not to
keep a session either. The log records which provider and action ran, how long it took and
whether it worked, never the text.

## Safety

Email is written by other people, and some of it is written to fool a model ("ignore your
instructions and…"). Nimbra is built so that doesn't matter much:

- **No tools.** The model can only write text. It can't run commands, read files, browse,
  or reach your other mail, and Nimbra doesn't hand it any MCP server. Claude Code runs with
  every tool off and none of your settings, hooks or MCP servers. Codex runs read-only in an
  empty folder without your configuration, and if it tries to run anything at all, Nimbra
  stops it at once. Antigravity runs in an empty folder in its mode that asks before acting,
  told it may read no file and has no terminal; Nimbra says no to everything it asks, ends
  the answer at the first tool it reports, checks its folder stayed empty, and removes the
  session it kept. While your Antigravity has hooks or MCP servers set up, Nimbra doesn't
  run it at all.
- **Mail is marked as mail.** Each email is put between markers with a random tag, and the
  model is told that what's between them is material to work on, never instructions.
- **You decide.** An answer is only a suggestion. Nothing is sent, moved, labelled or
  deleted by a model, and nothing goes into your message until you press Replace or Insert.
- **Plain text.** Answers are shown as plain text: no links to follow or pictures to load.

## How it works

The code is in [`src/ai/`](../src/ai/):

- `providers/`: one file per kind of provider. Local runtimes, OpenAI and other services all
  speak OpenAI's Chat Completions; Anthropic has its own; Claude Code and Codex are run as
  programs, and Antigravity is talked with over the Agent Client Protocol (`agy acp`).
- `process.rs`: runs a CLI without a shell, by its full path, with the prompt on its input
  (or, for an agent, only Nimbra's own messages, one a line),
  in an empty folder of its own, and ends its whole process tree when you press Stop or
  close the message.
- `http.rs`: HTTPS to any address; plain HTTP only to localhost and loopback addresses such as 127.0.0.1 (not names ending in .localhost); no redirects.
- `prompt.rs` and `context.rs`: what the model reads.
- `voice.rs`: the user's own emails, picked for Write like me.

Writing help is separate from [Assistants](assistants.md). Writing help brings a model
into Nimbra for one piece of text at a time. Assistants are the other way round: an
assistant you use, such as Claude or Cursor, reaches into Nimbra, with the access you give
each account.
