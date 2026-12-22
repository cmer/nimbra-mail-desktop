# Privacy and security

What Nimbra keeps, where it keeps it, what it sends, and to whom.

- [Your mail and your Mac](#your-mail-and-your-mac)
- [Writing help](#writing-help)
- [Assistants](#assistants)
- [Telemetry](#telemetry)

## Your mail and your Mac

- **Your mail stays on your Mac.** Nimbra talks straight to Gmail, Microsoft or your IMAP and SMTP servers; there is no server of its own in between, and your mail never goes anywhere else.
- **Encrypted at rest.** Mailboxes, opened threads, counts, the offline queue and snoozes are kept in `~/Library/Application Support/Nimbra/store`. Each record is encrypted with ChaCha20-Poly1305 using a key kept only in the system keychain (`nimbra` / `store-key`); the files alone, or a backup of them, are unreadable. Search results are never stored. On an IMAP account, a sent message whose copy the server could not put in Sent is kept in that account's store, encrypted the same way, until Nimbra files it in Sent, for up to 14 days, and then deleted; filing it never sends the message again. When an account's sign-in ends, that account's store and its key are deleted; a keychain that cannot be read deletes nothing.
- **Mail kept on this Mac.** **Settings › Privacy & Security › Mail on this Mac › Keep mail on this Mac for** sets how far back mail is kept (1 year by default, or 3 months up to Everything), filled in slowly in the background; older mail is deleted. **Clear all** deletes all of it, for every account, with the pictures and the address suggestions, and Apple Contacts data when that is on (which also turns it off); the space it took is given back. An account's page in **Settings › Accounts** clears that account's mail alone, leaving the pictures, Apple Contacts and the other accounts. Your mail stays on the server.
- **Secrets in the Keychain.** Sign-ins, refresh tokens and passwords live only in the system keychain. OAuth client files stay in `~/.config/nimbra`, never in the repo.
- **Locked-down email.** Mail opens in its original formatting by default: its own HTML in a system web view with scripts off, navigation blocked, and remote scripts, frames, fonts and forms blocked by a content security policy; mail that tries to send you somewhere by itself (a meta refresh) is stopped. Only `http`, `https` and `mailto` links are clickable, and they open in your browser when you click them. `⇧V` switches to the native reader view, which drops scripts, styles and forms.
- **Links to an email.** A link Copy Nimbra link makes (`nimbra://message/…`) holds only the email's Message-ID, which is written in the email itself: no account, no address, nothing else. Opening one looks in the mail kept on this Mac first, then asks your own accounts' servers for it (as a search does), and nowhere else. A link only ever opens an email, never archives, deletes or sends it, so a link someone else makes can at most show you your own mail.
- **Remote images.** Loading an image from the sender's server can tell them you opened the mail. Mail opens in its original formatting, which loads remote images by default, tracking pixels included; turn off **Settings › Reading › Load remote images** to hold them back, and **Load images** over an email then shows them for that conversation. In the reader view (`⇧V`) they always wait until you click **Load images**, and images marked as 3 pixels or smaller (the usual tracking pixels) are never fetched there.
- **Profile pictures.** To find a sender's picture Nimbra asks the sources on in **Settings › Appearance › Profile Pictures**, in their order: Business Logos only for mail that passed DMARC, the others for any mail that did not fail it. **Business Logos** (on by default) asks the sender's domain for its BIMI logo. **Gravatar** (off until you turn it on) is sent a SHA-256 hash of the sender's address, which is easy to reverse for an address someone already knows or guesses, and sees your IP address, so it can learn who writes to you. **Website Icons** (off until you turn it on) asks the sender's company website for its icon, which shows that site your IP address. **Google Icons** (off until you turn it on) asks Google's favicon service for that same icon, which shows Google the sender's domain and your IP address, so it can learn who writes to you. Each request goes over HTTPS to public addresses only, with size limits. Pictures and misses are kept encrypted like your mail, and **Settings › Privacy & Security › Clear mail kept on this Mac** deletes them.
- **Private picture requests.** In **Settings › Privacy & Security › Profile Pictures**, **Encrypted DNS** (on by default) looks picture sites and their logo records up at 1.1.1.1 over HTTPS, so your network's resolver and the sender's DNS server do not see them.
- **Apple Contacts.** **Apple Contacts** is off by default. If you turn it on in **Settings › Privacy & Security**, Nimbra asks macOS for permission to read your contacts, and uses their names, addresses and photos to suggest people as you write, to find them in search, and to show their photo. They are read on your Mac and never sent anywhere. A contact's photo is shown on mail unless it failed DMARC. What Nimbra keeps from your contacts is encrypted like your mail, and deleted when you turn the setting off, when you take the permission away, when you choose **Clear mail kept on this Mac** in Privacy & Security, and when you sign out of your last account. You can withdraw the permission at any time in System Settings › Privacy & Security › Contacts. Nimbra never syncs contacts from Google, Microsoft or any other server.
- **Your account's picture.** Nimbra asks your provider for your own profile photo (Google's People API; Microsoft Graph's `/me/photo`, with the `User.Read` permission alone). With **Gravatar** on, it also asks Gravatar for the picture of your own address when the provider has none, which sends Gravatar a hash of that address and your IP address. With **Apple Contacts** on, the photo on your own card is used when the provider has none, read on this Mac, and Gravatar is then not asked. A picture you choose in **Settings › Accounts** is read from the file you pick, kept encrypted with that account's mail, and never sent anywhere. Your picture shows on your own mail from what is on this Mac, with no request for it.
- **TLS everywhere.** IMAP and SMTP use rustls with certificates always checked.
- **Updates.** Downloaded builds look for a new version at `nimbra.me/releases/latest.json` a minute after opening and every six hours after that; that request carries nothing about you or your mail. A new version is downloaded from GitHub and only kept if its checksum matches, it is signed with Nimbra's Developer ID (Team 62TSR9B3L6) and notarized by Apple, and it is the version it says. Then the sidebar offers **Restart**, and it replaces the old app when Nimbra quits. Turn it off in **Settings › General › Update automatically**; builds you make yourself never update.
- **News about new features: only if you say yes.** A minute into the third launch, Nimbra asks once whether you want its newsletter (and Settings › About › Get Nimbra news asks again whenever you open it). Saying no, or closing it, sends nothing. Saying yes sends the address you chose, and nothing else, to `nimbra.me/api/subscribe`, which adds it to the newsletter list at Brevo (EU). The launch count and whether it has asked are kept in `news.json` in the data folder, and never sent. See [`src/news.rs`](../src/news.rs).
- **Telemetry: two anonymous counts, nothing else.** See [Telemetry](#telemetry) for exactly what is sent and how to turn it off.

## Writing help

Writing help is off until you turn it on, and is covered in full in [Writing help](ai.md).

- **Your choice of model, and nobody else's.** It uses a model on your own computer (Ollama, LM Studio), your own API key (Anthropic, OpenAI, another service), or the Claude Code or Codex you installed. Nimbra has no server in between and never sees what is sent or answered.
- **Mail leaves your computer only if you choose a provider that isn't on it.** Then the text an action needs goes to that provider, under its terms, and Nimbra asks the first time. With a model on your computer, nothing is sent anywhere.
- **Only what's needed, only when asked.** Text you change, or the conversation you reply to or summarize: sender names, dates and text, without addresses, attachments or quoted history. With **Write like me** on (it's off until you turn it on), also the text of up to 10 emails you sent, as examples of how you write: without the addresses they went to, their subject, quoted history, signature or links, and with email addresses written in them masked (names written in them stay). Forwards, drafts, deleted mail, spam and encrypted mail are never used, and Nimbra asks again before the first one goes to a provider that isn't on your computer. Nothing is sent in the background, and nothing is kept.
- **Keys stay encrypted.** API keys are kept encrypted like your mail, with the key in the system keychain, and never written to a settings file or the log. Nimbra never reads Claude Code's or Codex's sign-in.
- **The model can only write.** No tools, no files, no other mail, and nothing changes in your message until you put the answer in.

## Assistants

Assistants are off until you turn them on, and are covered in full in [Assistants](assistants.md).

- **Mail an assistant reads leaves your Mac.** With assistants on, the mail of the accounts you allow goes to that assistant's provider (Anthropic for Claude, for example), under its terms. Nimbra never trains on your mail and sends nothing to a server of its own.
- **Only what you allow.** Each account allows nothing until you choose its level in **Settings › Assistants MCP**: Read, Triage, Drafts or Send. Each new assistant is asked about once, and **Recent activity** lists everything assistants did, without the text of any message.
- **Nothing sent without you.** A message an assistant wants to send opens in Nimbra, whole, and goes only when you press Send there; you can still undo it for a few seconds after.

## Telemetry

Nimbra has telemetry, and this is all of it. We count two things: how many computers open Nimbra each day, and how many times a day it is opened. That's how we know whether anyone uses it.

**What is sent.** Each time an official build of Nimbra is launched, it sends this one event to [PostHog](https://posthog.com), hosted in the EU:

```json
{
  "api_key": "<Nimbra's PostHog project key: public, and can only send events>",
  "event": "app_opened",
  "distinct_id": "<random, new for every event>",
  "properties": {
    "first_today": true,
    "app_version": "0.1.0",
    "os": "macos",
    "os_version": "26",
    "macos_version": "26",
    "$process_person_profile": false,
    "$geoip_disable": true
  }
}
```

- `os` is `macos`, `windows` or `linux`, and `os_version` its major version (`26`, `11`), or on Linux the distribution and its version (`ubuntu 26.04`). `macos_version` is only on Mac events, for older charts.
- `first_today` is true on the first launch of the day on that computer. Counting those gives daily users; counting every event gives opens. The day of the last launch is kept on your computer in `last-opened` (`~/Library/Application Support/Nimbra` on a Mac, `%APPDATA%\Nimbra` on Windows, `~/.local/share/nimbra` on Linux), and never sent.
- `distinct_id` is random and new every time, so two launches can't be linked to each other or to you.
- `$process_person_profile: false` tells PostHog to keep no profile, and `$geoip_disable: true` to skip working out where you are. The project is also set to discard IP addresses.

**What is never sent.** Your name, your addresses, your accounts or which providers you use, anything about your mail (senders, subjects, counts, labels), what you do in the app, crash data, or any ID that lasts beyond one event.

**When it isn't sent.** When you turn off **Settings › Privacy & Security › Anonymous usage counts**; in debug builds and test runs; in builds made without `NIMBRA_POSTHOG_KEY`, which includes any build you make yourself; and whenever you're offline (that launch just isn't counted).

**Check it yourself.** [`src/usage.rs`](../src/usage.rs) is the whole thing, and a test there fails if the event ever carries anything more.
