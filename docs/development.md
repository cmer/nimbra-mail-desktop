# Developing Nimbra

How to build and run Nimbra, open any screen directly, work on the engine beside it, and where the code lives. [CONTRIBUTING.md](../CONTRIBUTING.md) has what a good change looks like, and [testing.md](testing.md) how it is tested.

- [Building](#building)
- [Screenshot states](#screenshot-states)
- [Looking at the printed page](#looking-at-the-printed-page)
- [Working on the engine](#working-on-the-engine)
- [Layout](#layout)
- [Sidebar glass](#sidebar-glass)
- [App icon](#app-icon)
- [Live tests](#live-tests)
- [Releases](#releases)

## Building

```sh
scripts/gpui-patch.sh sync
cargo run
```

Nimbra builds GPUI 0.3.0 with a patch (`patches/gpui.patch`: what GPUI does not do yet and Nimbra needs, listed at its top). It needs Rust 1.100 or newer. Cargo takes the patched crates from `third_party/gpui/<crate>`, which is not in the repo: `scripts/gpui-patch.sh sync` downloads the published crates, checks their checksums and applies the patch. Run it once after cloning and again when the patch changes; it does nothing when the folder is current, and `run-dev.sh`, `bundle-macos.sh` and CI run it for you. To change the patch, edit `third_party/gpui` and run `scripts/gpui-patch.sh write`; `check` confirms the folder is exactly the crates plus the patch.

Nimbra's mail engine is its own repo, [nimbra-core](https://github.com/nimbra-mail/core); Cargo fetches it from GitHub at the release tag in `Cargo.toml`. To change the engine and the app together, see [Working on the engine](#working-on-the-engine).

Without an account set up, or with `NIMBRA_DEMO=1`, Nimbra runs on built-in sample data and never touches the network. To use a real account in a build of your own, see [Connecting your mail](accounts.md#gmail).

To build the Mac app:

```sh
./scripts/bundle-macos.sh
open target/bundle/Nimbra.app
```

This builds the release binary and wraps it in `Nimbra.app` with the app icon. It needs Xcode 26 or newer. The script signs the app with your Developer ID or Apple Development certificate if one is in the keychain (override with `NIMBRA_SIGN_IDENTITY`). Signing matters for day-to-day use: macOS ties Keychain permission to the app's signature, so an unsigned build asks for the Keychain after every rebuild. For development, `./scripts/run-dev.sh` builds, signs and runs the debug binary the same way.

GPUI is built with the `runtime_shaders` feature, so Xcode's Metal toolchain is not required.

Apple Contacts works only from the bundled, signed `Nimbra.app`: macOS asks for Contacts only on behalf of an app whose Info.plist has `NSContactsUsageDescription`, and the hardened runtime needs the `com.apple.security.personal-information.addressbook` entitlement (`scripts/entitlements.plist`, applied by `scripts/sign-macos.sh`). A bare `cargo run` binary has neither, so Settings shows Apple Contacts as not available on this Mac, as it does on Linux.

New-mail notifications show the sender's picture in place of the app's icon, as in Messages, only in a build signed with the Communication Notifications entitlement. That entitlement comes from a provisioning profile: in the Apple Developer portal, turn on Communication Notifications for the `com.riangle.nimbra` App ID, make a Developer ID provisioning profile for it, and point `NIMBRA_PROVISIONING_PROFILE` at the downloaded `.provisionprofile` when running `scripts/bundle-macos.sh` (or `scripts/sign-macos.sh`). The script embeds it and adds the entitlement. Without it the picture shows beside the notification's text instead.

## Screenshot states

`NIMBRA_SCREEN=welcome`, `palette` (the command palette), `palette-move` (Move to), `finder` (the search panel, holding `NIMBRA_SEARCH` if set), `zero`, `loading`, `compose`, `compose-suggest`, `compose-account` (a new message with the Add account sheet over it), `send-later` (a new message with Send later's menu open) and `send-later-date` (its calendar), `scheduled-toast` (the notice Send later shows, with its View), `draft`, `bulk` (three threads picked), `window`, `more`, `offline`, `snooze`, `snooze-time`, `shortcuts`, `account` (and `account-servers`), `update`, `update-download`, `updated`, `up-to-date`, `settings`, `settings-accounts` (and `settings-accounts-picture`, where the first account shows as having a chosen picture, for its ×), `settings-remove`, `settings-appearance`, `settings-reading`, `settings-composing` (also `settings-composing-html` and `settings-composing-preview`, on the sample's HTML signature, and `settings-composing-ai`, with writing help's chat open on the signature when writing help is on), `settings-notifications`, `settings-privacy` (`NIMBRA_APPLE_CONTACTS=off`, `waiting`, `authorized`, `reading`, `denied`, `denied-off`, `failed` or `restricted` picks the Apple Contacts row's state), `settings-assistants` (Settings › Assistants MCP on sample answers, nothing read; `settings-assistants-files` with Any file chosen, and its warning), `delete-label` (a label two accounts have, asking which to delete it from), `edit-label` (the label sheet editing a label, with a color picked), `settings-shortcuts` (also `settings-shortcuts-record`, `settings-shortcuts-replace`, `settings-shortcuts-search` and `settings-shortcuts-reset`), `settings-about` or `about`, `settings-diagnostics` (Settings › Diagnostics on a sample report, with an account in each state: all kept, downloading, paused after an error, changes waiting, not started, the log shown; `settings-diagnostics-accounts` with the accounts shown too) opens that screen directly on the sample data. `NIMBRA_SHORTCUTS_TAB=<n>` switches the shortcuts sheet to tab n a second after it opens. `NIMBRA_THEME=light` starts in light mode. `NIMBRA_SCROLLBARS=1` starts with scroll bars shown. `NIMBRA_SIDEBAR=closed` (or `open`) starts with the sidebar hidden or docked, and `NIMBRA_LIST=closed` with the list hidden. `NIMBRA_LIST_WIDTH=<px>` sets the list's width. `NIMBRA_MAILBOX=sent` (or `starred`, `snoozed`, `scheduled`, `drafts`, `done`, `all`, `important`, `spam`, `trash`, or a Split Inbox tab: `primary`, `updates`, `promotions`, `social`) opens that mailbox first. `NIMBRA_OPEN=<row>` opens that thread first. `NIMBRA_READER=1` starts in the native reader view. `NIMBRA_SEARCH=<query>` starts with a search run. `NIMBRA_SHIFT=<px>` moves the window sideways. `NIMBRA_NOTIFY_TEST=1` posts one sample notification, to check the setup. `NIMBRA_PICTURES=<folder>` gives the sample senders profile pictures from `<folder>/<source>/<address>.png` (`apple`, `business`, `gravatar`, `website` or `google`), following the sources in Settings; sample data never asks the network for pictures.

## Looking at the printed page

The printed page (`src/print.rs`) can be looked at without printing: `NIMBRA_PRINT_OUT=<folder> cargo test print_sample -- --ignored` writes the sample thread as a conversation (in its reader text and in its own formatting) and as one message, as HTML files to open in Safari.

## Working on the engine

To build the app against your own copy of [nimbra-core](https://github.com/nimbra-mail/core) instead of the release, clone it next to this repo and switch to it:

```sh
git clone https://github.com/nimbra-mail/core ../core
scripts/local-core.sh on      # build nimbra-core from ../core
scripts/local-core.sh status  # which one is in use
scripts/local-core.sh off     # back to the release tag
```

`on` writes a gitignored `.cargo/config.toml` with a `[patch]` for the git dependency; `Cargo.toml` stays as it is. While it is on, `Cargo.lock` points nimbra-core at the local path: run `off` before committing (CI rejects a `Cargo.lock` without the GitHub source). To take up a new engine release, change the tag in `Cargo.toml` (both entries) and run `cargo update -p nimbra-core`.

## Layout

The mail engine (providers, MIME, discovery, the encrypted store, sending, contacts, signatures, snooze) is not in
this repo: it is [nimbra-core](https://github.com/nimbra-mail/core), which the iOS app runs too. Cargo takes it from
GitHub at a release tag (or from `../core`, with [`scripts/local-core.sh on`](#working-on-the-engine)); `crate::mail`, `crate::gmail` and the rest are its
modules, brought in by name in `src/main.rs`. Changes to how mail is fetched, kept or sent go there.

**The Mac app** (`src/`, GPUI):

- `src/theme.rs`: colours for dark and light, fonts, gradients
- `src/usage.rs`: the anonymous usage count
- `src/update.rs`: the app's own updates (the feed, the download and its checks)
- `src/checking.rs`, `src/arrival.rs`, `src/quitting.rs`: checks for mail, Inbox Zero at launch, and what quitting has to finish
- `src/signature_images.rs`: signature images drawn natively, from the core's downloaded copies
- `src/pictures.rs`: sender pictures in place of initials, from the sources in Settings › Appearance (`nimbra_core::avatars`)
- `src/webview/`, `src/mail_views.rs`: the locked-down web view (shared rules in `mod.rs`, one file per platform), and the emails in their own formatting inside a conversation
- `src/editor.rs`, `src/editor.html`: the formatted message editor, a system web view running Nimbra's own page
- `src/app.rs`: the app's state, key actions and the window's layout; the rest of the `Nimbra` type continues in `accounts.rs`, `mailbox.rs`, `threads.rs`, `labels.rs`, `finder.rs`, `composer.rs`, `outgoing.rs` and `menus.rs`
- `src/sidebar.rs`, `src/list.rs`, `src/reading.rs`, `src/snooze_menu.rs`, `src/palette.rs`: the sidebar, the thread list (with Inbox Zero), the reading pane, the Snooze menu and the command palette
- `src/snooze_parse.rs`: the times typed in the Snooze menu's field (`7d`, `16:30`, `mon 4pm`), read into a moment
- `src/list_look.rs`, `src/when.rs`: the list's layout from Settings › Appearance (Reading pane, Density, Between messages, Preview on two lines, Make unread mail stand out and Account colors, kept in `list.json`), and the date groups and row times
- `src/integration.rs`, `src/system_events.rs`, `src/notify.rs`, `src/system.rs`: what macOS tells the app (links, notification answers, wake, network, appearance, display options) and what the app does with it; notifications, the Dock badge and opening at login
- `src/settings_window.rs`, `src/message_window.rs`, `src/add_account.rs`: the Settings window, a conversation in a window of its own, and the sheet that adds an IMAP account
- `src/window_frame.rs`, `src/place.rs`: the main window's frame, and the account and mailbox it shows, across launches
- `src/wallpaper.rs`, `src/blur.rs`: the sidebar's glass (see [Sidebar glass](#sidebar-glass))
- `src/ui.rs`, `src/input.rs`: shared building blocks and the text field
- `src/i18n.rs`, `locales/`: the languages Nimbra speaks: every word the app shows is a Fluent message in `locales/<id>/` (English in `en-US`), drawn with `t!("key")`; `build.rs` builds the files in (see [Translations](../CONTRIBUTING.md#translations))
- `assets/`: the app icon, bundled Geist fonts (with italics) and Instrument Serif (only for Inbox zero's Classic look) (OFL), the wordmark outlined from Instrument Serif and Lucide-style icons

Code that differs between macOS, Windows and other systems sits behind one module per capability; see [Platforms](platforms.md).

## Sidebar glass

The sidebar is glass over the desktop picture. `src/wallpaper.rs` puts a native layer with the desktop picture, blurred, under the app's drawing, placed where the picture is on screen, so the glass shows the desktop and never another app's window; macOS moves it with the window, so it never lags. Under it, `src/blur.rs` still asks the window server for a backdrop blur, because GPUI's own blurred window mode did not blur on macOS 27. That call is a private API: fine for now, but a risk for App Store review. Windows and Linux fall back to GPUI's built-in behaviour.

## App icon

The icon source is `assets/AppIcon.icon`, an Icon Composer document (layers plus `icon.json`); the same file works for iOS. It is designed in Figma (🎨 Brand · App icon), as "Icon 1 · Square · Light" and "· Dark", each built from the AppIcon/Fill, Glow, Corona, Eclipse and Flap components. Every layer is a full 1024×1024 picture with its colours and its shading in it, so no layer is glass: Icon Composer only gives the icon the system's shape, edge and shadow.

`icon.json` gives it all of macOS's appearances. Default is the light icon (a soft lavender backdrop, the flap in ink) and Dark the violet one with the lavender flap: a layer that differs in Dark has a `-dark` twin (`flap-dark.png`, `backdrop-dark.png` and so on) shown only there. Clear and Tinted show only the mark: the flap and the corona around the disc, in white.

To take a new design from Figma, export each layer as a 1024 px PNG with its transparency (`backdrop`, `glow`, `corona`, `eclipse`, `flap`) into `default-light/` and `default-dark/`, and each alternate as `<key>.png` (1024 px, square), then run `scripts/app-icons.py --import <folder>`. Without `--import` it writes `icon.json` and renders the default's pictures again: the Dock's (below), Settings › About's `assets/app-icon.png` and `app-icon-dark.png` (192 px), `assets/windows/nimbra.ico` and the listings' `.github/assets/app-icon-512.png`. It needs Xcode's Icon Composer and ImageMagick. Then run `scripts/linux-icons.sh` for Linux.

Render a preview from the command line (`--rendition` takes `Default`, `Dark`, `ClearLight`, `ClearDark`, `TintedLight` or `TintedDark`):

```sh
"/Applications/Xcode.app/Contents/Applications/Icon Composer.app/Contents/Executables/ictool" \
  assets/AppIcon.icon --export-image --output-file icon.png \
  --platform macOS --rendition Default --width 512 --height 512 --scale 1
```

The search panel, the Linux tray and the sidebar's Settings row use flat icons, without the system's glass, which is noise that small: `assets/app-icon-36.png` and `app-icon-56.png` (and `-dark`), the Figma boards exported as PNG, cut to the icon's shape and shrunk smoothly. The README shows `.github/assets/icon-light.png` and `icon-dark.png`, exported from Figma the same way at 256 px.

### Alternate icons

Settings › Appearance › App Icon offers fourteen alternates beside the default (`src/app_icon.rs`). They are designed in Figma (🎨 Brand · App icon › Alternate app icons), each a single 1024 px picture, and rendered to `assets/app-icons/<key>.png` (512 px, the icon 412 px in the middle, the Dock's margin around it) by `scripts/app-icons.py --import`, which puts each picture in a throwaway Icon Composer document so it gets the system's shape and edge. The pictures are not kept in the repository: export them again to render the alternates again. A picked icon is set as the Dock icon while the app runs. While it is closed, the Dock tile plug-in (`macos/DockTile`, built into `Contents/PlugIns` by `scripts/bundle-macos.sh` and signed before the app) shows it: it reads the choice from the app's preferences (`DockIcon`) and the picture from `Contents/Resources/AppIcons`, and the app tells it of a change with a distributed notification. Finder still shows the bundle's own icon. A Dock that ran before the plug-in was installed may need `killall Dock` to load it.

## Live tests

The IMAP and SMTP code, in [nimbra-core](https://github.com/nimbra-mail/core), has live tests against local Dovecot and Mailpit servers (OrbStack or Docker); its `docs/testing.md` has the setup.

## Releases

`./scripts/release <version>` builds, signs, notarizes and publishes a release; see [releasing.md](releasing.md). What changed in each version is in [CHANGELOG.md](../CHANGELOG.md).
