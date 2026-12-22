# Keyboard shortcuts

Everything in Nimbra has a key. In the app, `?` shows them all on one sheet, and a key hint appears next to a button
only while that key would do something.

These are the keys out of the box, in the sheet's groups. Any of them can be changed in **Settings › Shortcuts**: click
an action's keys and type the new one. A key another action has asks before it moves, so no key ever does two things,
and **Reset all shortcuts** brings every default back. The keys under [Always the same](#always-the-same) can't be
changed.

On a keyboard without `⌘`, most `⌘` keys also work with `⌃` (`⌃Z`, `⌃F`, `⌃↵`…).

## Move

| Key | Action |
| --- | --- |
| `J` / `K` or `↓` / `↑` | Next / previous thread (with **No split**, moves through the list without opening it) |
| `↵` | With **No split**, open the thread in the list's place; `esc` goes back to the list |
| `←` | Move the keys to the sidebar (a hidden sidebar comes in until you leave it); `↑` `↓` or `J` `K` walk its rows, `→` or `↵` opens one, `esc` goes back to the list |
| `⌥↑` / `⌥↓` | In the sidebar: move the row the keys are on up or down among the mailboxes, or the labels, beside it (as dragging it does). In the Space switcher, `⌥←` / `⌥→` move the Space |
| `⌥→` / `⌥←` | In the sidebar: put the label the keys are on inside the one above it, or take it out of the one it is in (a rename on the server; `Z` undoes it) |
| `Home` / `End` (or `⌘↑` / `⌘↓`) | First / last thread, or sidebar row |
| `X` | Pick or unpick the open thread |
| `⇧↑` / `⇧↓` (or `⇧K` / `⇧J`) | Pick more threads from the open one |
| `O` | Open the thread in its own window |
| `Space` / `⇧Space` | Page down / up through the message. With **Space opens the next unread** on (Settings › Reading), `Space` at the bottom of the message opens the next unread conversation below it, and with no conversation open, the first unread one, whose row is lit |
| `Tab` / `⇧Tab` | Move the keys from the list into the open conversation (in its own window too) and through what can be pressed there, in the order it reads: Expand all, folded messages, each message's buttons, its links (in the original formatting too), invites, codes and files. A violet ring shows where the keys are. `↵` or `Space` presses it (`↵` follows a link, and `Space` still pages there); `esc`, or `Tab` past the last, goes back to the list. The list's own keys (`J`, `K`, `E`…) keep working |
| `G` then `I` `S` `B` `T` `D` `A` | Go to Inbox, Starred, Snoozed, Sent, Drafts, All Mail |
| `G` then `L` | Go to Scheduled (while something is scheduled to send) |
| `⌘1` … `⌘9` | All inboxes, then each account (with one account, `⌘1` is the Inbox) |
| `⌘[` / `⌘]` | Back / forward through opened threads |

## Triage

| Key | Action |
| --- | --- |
| `E` | Mark done (clear them all to reach Inbox Zero) |
| `H` | Snooze menu (see [Snooze and Send later](#snooze-and-send-later)) |
| `V` | Move to a folder or label (see [Command palette and Move to](#command-palette-and-move-to)) |
| `L` | Add a label: the tag button's menu (Gmail, JMAP and Proton Mail Bridge, where mail has labels beside its folders) |
| `S` | Star or unstar |
| `U` | Mark the open thread as unread, or read again |
| `⌫`, `⌦` or `⌘⌫` | Move to trash |
| `!` | Report spam: moves the thread to Spam (Junk on Outlook and most mail servers) and opens the next one. In Spam, `!` moves it back to the inbox |
| `Z` or `⌘Z` | Undo the last archive, move, trash or spam report (an Undo pill also appears for a few seconds) |
| `⌘A` | Pick every thread in the list |
| `/` or `⌘F` | Search (`↵` runs it, `esc` clears it) |
| `⇧U` | Show only unread conversations, or all again (the list's **Unread** filter) |
| `⌘K` | Command palette: run any action, open a mailbox or label, or search, by typing |
| `⇧V` | Switch between the reader view and the email's original formatting |
| `⌘J` | Summarize the open thread with writing help (once it is set up in **Settings › AI**); again closes the summary |
| No key | **Translate message** puts the newest message in the language you last chose (or the app's); **Translate message to…** picks the language first. Both are in `⌘K` and can be given a key, and each message's ⋯ menu has **Translate** for that message. Several translations can be open side by side; each stays until you close it, and `esc` closes the newest |
| No key | **View source** shows the open message as it arrived, headers and body, to copy or save as an `.eml` file; **Copy source** copies it straight away. Both are in `⌘K`, View Source is in the Message menu, and each message's ⋯ menu has **View source** for that message |
| Right-click a thread, or `⇧F10` / the Menu key | More actions: mark read or unread, star, mark done, **Move to** and **Add a label** (point at one, or press `→` or `↵`, to pick a place; `←` goes back), find mail from the sender, open in Gmail, copy a link, report spam, trash |
| `⇧F10` / the Menu key in the sidebar | The menu of the label, mailbox or Space the keys are on, as a right-click opens it: edit, make one inside, **Move up**, **Move down** or delete a label; hide, move or empty a mailbox; rename, colour or delete a Space. `↑` `↓`, `↵` and `esc` work in it. With Orca, its own menu command opens it too (VoiceOver's `VO` `⇧` `M` doesn't yet) |
| `→` / `←` in Labels or Move to | Show or fold away the labels inside the lit one |

## Write

| Key | Action |
| --- | --- |
| `C` or `⌘N` | New message |
| `R` / `A` | Reply / reply all to the open thread |
| `F` | Forward the open thread |
| `⌘Z` | Undo send, for six seconds after Send |
| `⇧⌘S` | Send the open scheduled message now (in Scheduled); there `H` changes its time and `⌫` cancels its schedule |

## Compose

The keys for writing, in the composer.

| Key | Action |
| --- | --- |
| `⌘↵` | Send |
| `⇧⌘↵` | Send later: opens its menu of times and Pick a date |
| `⌘S` | Save the draft now (drafts also save themselves) |
| `⇧⌘A` | Attach files |
| `⇧⌘⌫` | Discard the draft (as the **Discard** button; `⌘Z` brings it back) |
| `⌘J` | Writing help: write, reply, improve, fix grammar, shorten, expand, change the tone, translate or ask, on the selection or else the whole message. The answer shows on a card above the message: `↵` replaces (one step `⌘Z` undoes), `esc` discards |
| `Tab` / `⇧Tab` | Move through the composer: From (with two or more accounts), To, the **Cc Bcc** pill, Cc, Bcc, Subject, the formatting toolbar, the message, the attached files and the footer's buttons, wrapping around; `⇧Tab` from the message goes back to the toolbar |
| `←` `→`, `↵` or `Space`, `⌫` | On the toolbar, the files and the footer: `←` `→` go along the buttons, `↵` or `Space` presses one, and on a file `⌫` takes it off. The toolbar's Font, Size, Colour and Align menus opened this way take the keys: `↑` `↓` (and `←` `→` in the colours) move, `↵` or `Space` picks, `esc` or `Tab` goes back to the message |
| `⇧⌘F` | Full-page composer on or off |
| `⌘B` / `⌘I` / `⌘U` | Bold / italic / underline (in the message) |
| `⌘K` | Add a link (in the message) |
| `⇧⌘V` or `⌥⇧⌘V` | Paste without formatting (in the message) |

Closing a composer that has something in it asks **Save this draft?**: `↵` saves it to Drafts, `⌘⌫` discards it, and
`esc` goes back to the field you were in. `⌘N`, or `R`, `A` or `F` on another message, with a composer open saves it to
Drafts the same way and opens the new one; Undo brings the other back. `R`, `A` and `F` on the message being answered
make its draft a Reply, Reply all or Forward, as the switch beside Cc Bcc does. While a message is written, `R`, `A` and `F` work
once the keyboard is out of it (click the email); the other single-letter keys stay off. The composer's menus (From,
Send later, writing help) answer to `↑` `↓`, `↵` or `Space`, and `esc`.

## Window

| Key | Action |
| --- | --- |
| `⌘B` | Show or hide the sidebar (hidden, it floats in when the pointer reaches the window's left edge) |
| `⇧⌘B` | Show or hide the message list (drag its right edge to resize it) |
| `⌘R` or pull the list down | Check for mail |
| `⇧⌘L` | Switch light and dark |
| `⌘P` / `⇧⌘P` | Print the conversation / the message you're reading |
| `⌘+` (or `⌘=`) / `⌘-` / `⌘0` | Emails' text bigger / smaller / default size (also the **Aa** button over each message) |
| `⌥⌘+` (or `⌥⌘=`) / `⌥⌘-` / `⌥⌘0` | Zoom the whole interface in / out / actual size |
| `↵` | Read the open thread in full view |
| `esc` | Back to the list |
| `⌃⇥` / `⌃⇧⇥` | Next Space / Space before |
| `⌘,` | Settings |
| `⌘W` | Close the window; Nimbra keeps running and checking mail (`⌘Q` quits) |
| `⌘M` | Minimise |
| `⌘H` | Hide Nimbra |
| `?` | Every shortcut on one sheet (`←` `→` or `1` to `5` switch its tabs, `esc` or `?` closes it) |

### Search in Settings

Settings opens on the section list, where `↑` and `↓` move through the sections and `↵` or `→` opens one.
Press `⌘F` (`Ctrl+F` on Windows and Linux) anywhere in Settings to search, or `⇧⇥` from the section list.
In the search field, `↓` goes to the first result, or to the first section when the field is empty. `↑` and
`↓` move through the results, and `↑` from the first one goes back to the field. `↵` jumps to the result
picked (the first one from the field) without changing the setting. `esc` clears the search and goes back
to the section list.

Search finds a setting by its name, its section, its explanation or a related word, in your language and in
English. For a setting that depends on another control, search can take you to its parent, such as
**Density** for two-line previews. For account settings, use the highlighted pencil to open the account.
You can also search for a keyboard shortcut by its action name.

## Always the same

These keys can't be changed, and no shortcut can take them.

| Key | Action |
| --- | --- |
| `⌘Q` | Quit |
| `⌘C` | Copy the text selected in a message |
| `⌘+` (or `⌘=`) / `⌘-` / `⌘0` | Emails' text bigger / smaller / default size (also the **Aa** button over each message) |
| `⌥⌘+` (or `⌥⌘=`) / `⌥⌘-` / `⌥⌘0` | Zoom the whole interface in / out / actual size |
| `esc` | Close a menu or sheet, or go back |
| `⌘1` … `⌘9` | Switch account |
| `⌃1` … `⌃9` | Go to the Space at that place in the switcher (`Alt+1` … `Alt+9` on Windows and Linux) |
| `→` | In the sidebar: open the row the keys are on |
| `⌥⌘H` | Hide others |
| `⌥⇧⌘I` | Report a problem |

## Labels and folders

The sheet that makes or edits a label or folder (**New label…**, **Edit…** in its menu, `⇧F10` on it in the sidebar)
works from the keyboard: `Tab` and `⇧Tab` go from its name to the accounts (from All inboxes), **Nest under**, the
colours, **Cancel** and **Save**. On the accounts and the colours, `←` `→` pick; on Nest under, `↑` `↓` pick the label it
goes in, its list showing, and `↵` or `Space` opens or closes the list. `↵` in the name saves, `esc` closes the sheet.

## Command palette and Move to

`⌘K` opens one bar over the window for everything: type a few letters of what you want and press `↵`. With nothing
typed it lists the actions for the open thread, then the rest, then your mailboxes, labels and accounts; as you type,
it finds them by their letters in order (`mov` finds Move to…, `acm` finds Clients/Acme), and its last row searches
your mail for what you typed. Each action shows its key, the one it has now in **Settings › Shortcuts**, so the
palette also teaches them. With a label open, it also has **Edit label** and **Delete label…**
for it, as the label's menu in the sidebar does.

`V` (or **Move to…** in the palette) opens the same bar on the places the open or picked threads can go: their
account's labels or folders, the inbox, Spam, and **New label…**. The last ones you moved to come first, on `1` `2`
`3`. A thread only moves within its own account.

| Key | What it does |
| --- | --- |
| type | Find an action, a mailbox or label, or (in Move to) a place |
| `↑` `↓` or `Tab` `⇧Tab` | Move through the rows |
| `↵` | Run the action, open the mailbox, or move there |
| `1` `2` `3` | In Move to, with nothing typed: the places moved to lately |
| `⌫` | In Move to, with nothing typed: back to the commands |
| `esc` or `⌘K` | Close it |

## Snooze and Send later

The Snooze menu (`H`) and Send later's (`⇧⌘↵`) work start to finish without the mouse.

| Where | Key | What it does |
| --- | --- | --- |
| The list of times | type `7d`, `2w`, `1h`, `30min`, `16:30`, `2027-01-15`… | A time of your own, shown first and lit (see [Snooze and reminders](guide.md#snooze-and-reminders)) |
| | `↑` `↓` or `Tab` `⇧Tab` | Move between the typed time, the times, Pick a date and (Snooze) Only if nobody replies |
| | `↵` | Pick the time lit, open Pick a date, or flip the switch (nothing while what is typed isn't a time) |
| | `Space` | While nothing is typed: the same as `↵`. Once something is, a space |
| | `→` | Open Pick a date, while it is lit and nothing is typed |
| | `esc` | Close the menu |
| Pick a date | `Tab` / `⇧Tab` | Move through the month before and after, the days, Time, the time field and the hours (while open), Quick times and Snooze or Schedule, wrapping around; the one the keyboard is on has a violet ring |
| | `↵` | Snooze or schedule for the day and time picked (on the hours, picks the hour) |
| | `Space` | Press what the keyboard is on: change the month, open or fold the hours, pick an hour, go back to Quick times |
| | `esc` or `⌫` | Back to the list of times |
| | `PgUp` / `PgDn` | The same day a month before or after |
| The days | `←` `→` / `↑` `↓` | A day / a week before or after; the month shown follows, and a day gone by can't be picked |
| | `Home` / `End` | The week's Monday / Sunday |
| The time field | type `9:30`, `21:00`, `4:45 PM`… | The time, as you type it |
| | `↑` / `↓` | The next / previous quarter hour |
| | `↵` | Snooze or schedule for it, if it reads as a time |
| The hours | `←` `→` / `↑` `↓` | The hour before or after / a row up or down |
| | `↵` or `Space` | Pick it |

In every menu, the pointer and the keys move the same highlight: the row under the pointer is the one `↑` and `↓`
move from.

Shortcuts with a bare letter (E, R, S…) work in the list and the reading pane, not while you're typing in a field.
The menu bar has the same actions under Message (and the command palette under Edit), without the single-letter
shortcuts, so they never fire while you type.
