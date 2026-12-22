//! Menus, as a user does it: a right-click opens one (in a window of its own, or on Linux
//! drawn in the window that opened it), and the arrow keys and Return pick from it
//! (`MenuPopup::key_down`).

use super::*;
use crate::app::app_tests::{
    asked_of, inbox, launched_after, launched_with, left_on_all_inboxes, open_the_top, rows,
    server_with, signed_in, signed_in_to,
};
use gpui::VisualTestContext;
use nimbra_core::testing::Fake;

/// A right-click on the list's row `index` (`list.rs` calls this from the row's mouse down).
fn right_click(
    nimbra: &Entity<Nimbra>,
    cx: &mut VisualTestContext,
    index: usize,
) -> gpui::AnyWindowHandle {
    cx.update(|window, cx| {
        nimbra.update(cx, |nimbra, cx| {
            nimbra.open_row_menu(index, gpui::point(px(40.), px(80.)), window, cx)
        })
    });
    cx.run_until_parked();
    shown(nimbra, cx)
}

/// Picks `action` from the open row menu with ↓ and Return.
fn choose_row(
    nimbra: &Entity<Nimbra>,
    cx: &mut VisualTestContext,
    menu: gpui::AnyWindowHandle,
    action: RowAction,
) {
    let at = nimbra
        .read_with(cx, |n, _| n.row_actions.iter().position(|a| *a == action))
        .expect("the row menu offers it");
    keys(menu, cx, &format!("{}enter", "down ".repeat(at + 1)));
}

/// The window the open menu takes keys in: its own, or the one it is drawn in
/// (`menu_inline`, `NOTICES_IN_WINDOW`).
fn shown(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) -> gpui::AnyWindowHandle {
    nimbra
        .read_with(cx, |nimbra, _| {
            (nimbra.menu_window.map(Into::into)).or(nimbra.menu_inline.as_ref().map(|m| m.2))
        })
        .expect("the menu opens")
}

/// Keys pressed in the menu's window.
fn keys(menu: gpui::AnyWindowHandle, cx: &mut VisualTestContext, keys: &str) {
    cx.cx.simulate_keystrokes(menu, keys);
    cx.run_until_parked();
}

/// A reading toolbar's menu (⋯, Labels, Move to), as a click on its button opens it
/// (`app.rs`).
fn toolbar(
    nimbra: &Entity<Nimbra>,
    cx: &mut VisualTestContext,
    menu: Menu,
) -> gpui::AnyWindowHandle {
    cx.update(|window, cx| nimbra.update(cx, |nimbra, cx| nimbra.toggle_menu(menu, window, cx)));
    cx.run_until_parked();
    shown(nimbra, cx)
}

fn menu_open(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) -> bool {
    nimbra.read_with(cx, |nimbra, _| nimbra.menu_open())
}

#[test]
fn a_rows_menu_stars_it_with_the_arrow_keys_and_return() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    let menu = right_click(&nimbra, cx, 0);
    // Mark as unread, then Star.
    keys(menu, cx, "down down enter");
    assert!(!menu_open(&nimbra, cx));
    assert_eq!(asked_of(&work, "w1"), ["Star"]);
    assert_eq!(rows(&nimbra, cx), ["w1+"]);
}

#[test]
fn escape_closes_a_menu_and_nothing_is_done() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    let menu = right_click(&nimbra, cx, 0);
    keys(menu, cx, "down escape");
    assert!(!menu_open(&nimbra, cx));
    assert!(asked_of(&work, "w1").is_empty());
}

#[test]
fn a_rows_menu_finds_the_mail_with_its_subject() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[server_with("me@work.example", "w1")]);
    let menu = right_click(&nimbra, cx, 0);
    choose_row(
        &nimbra,
        cx,
        menu,
        RowAction::Find(crate::app::finder::Related::Subject),
    );
    let (mailbox, query) = nimbra.read_with(cx, |n, _| (n.mailbox.base(), n.query.clone()));
    assert!(mailbox == View::Search);
    assert_eq!(query, "subject:Subject subject:w1");
}

/// The item of an open menu at the place `find` gives, chosen (as a click on it does).
fn choose(
    nimbra: &Entity<Nimbra>,
    cx: &mut VisualTestContext,
    menu: Menu,
    find: impl Fn(&Nimbra) -> Option<usize>,
) {
    let index = nimbra
        .read_with(cx, |n, _| find(n))
        .expect("the menu offers it");
    nimbra.update(cx, |n, cx| n.menu_choice(menu, index, cx));
    cx.run_until_parked();
}

#[test]
fn a_messages_own_menu_marks_it_unread_and_goes_back_to_the_list() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    toolbar(&nimbra, cx, Menu::Message(0));
    choose(&nimbra, cx, Menu::Message(0), |n| {
        let wanted = MessageAction::MarkUnreadFromHere;
        n.message_actions.iter().position(|a| *a == wanted)
    });
    // A conversation of one message: the thread itself, as Mark as unread.
    assert_eq!(asked_of(&work, "w1"), ["MarkUnread"]);
    assert_eq!(rows(&nimbra, cx), ["w1*"]);
}

#[test]
fn a_lone_messages_delete_trashes_its_conversation() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    toolbar(&nimbra, cx, Menu::Message(0));
    // Last in the menu, after Block.
    let last = nimbra.read_with(cx, |n, _| n.message_actions.last().copied());
    assert!(last == Some(MessageAction::Delete));
    choose(&nimbra, cx, Menu::Message(0), |n| {
        n.message_actions
            .iter()
            .position(|a| *a == MessageAction::Delete)
    });
    assert_eq!(asked_of(&work, "w1"), ["Trash"]);
}

#[test]
fn a_mailboxs_menu_hides_it_from_the_sidebar() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[server_with("me@work.example", "w1")]);
    let hidden = |cx: &mut VisualTestContext| {
        nimbra.read_with(cx, |n, _| n.sidebar_now().is_hidden(View::Starred))
    };
    assert!(!hidden(cx));
    // Right-click on Starred in the sidebar (`sidebar.rs`), then Hide from sidebar.
    cx.update(|window, cx| {
        nimbra.update(cx, |nimbra, cx| {
            nimbra.toggle_menu(Menu::Mailbox(View::Starred), window, cx)
        })
    });
    cx.run_until_parked();
    let menu = shown(&nimbra, cx);
    keys(menu, cx, "down enter");
    assert!(hidden(cx));
}

/// Rows picked, as their checkboxes pick them (`toggle_pick`).
fn pick(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext, picked: &[usize]) {
    nimbra.update(cx, |nimbra, cx| {
        for &row in picked {
            nimbra.toggle_pick(row, cx);
        }
    });
    cx.run_until_parked();
}

#[test]
fn a_picked_rows_menu_trashes_every_picked_thread() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    let menu = right_click(&nimbra, cx, 2);
    // The last item.
    keys(menu, cx, "up enter");
    assert_eq!(asked_of(&fake, "t1"), ["Trash"]);
    assert_eq!(asked_of(&fake, "t3"), ["Trash"]);
    // Nothing was open, so the one left is neither opened nor read.
    assert!(asked_of(&fake, "t2").is_empty());
    assert_eq!(rows(&nimbra, cx), ["t2*"]);
}

#[test]
fn the_more_menu_reports_every_picked_thread_as_spam() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    toolbar(&nimbra, cx, Menu::More);
    choose(&nimbra, cx, Menu::More, |n| {
        n.more_actions.iter().position(|a| *a == MoreAction::Spam)
    });
    assert_eq!(asked_of(&fake, "t1"), ["Spam"]);
    assert_eq!(asked_of(&fake, "t3"), ["Spam"]);
    assert_eq!(fake.labels_of("t3"), ["SPAM"]);
    // Nothing was open, so t2 is left unread.
    assert_eq!(rows(&nimbra, cx), ["t2*"]);
}

#[test]
fn the_labels_menu_labels_every_picked_thread_and_leaves_them_where_they_are() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    let menu = toolbar(&nimbra, cx, Menu::Labels);
    // Work, the account's one label.
    keys(menu, cx, "down enter");
    let labelled = ["relabel +[\"Label_9\"] -[]"];
    assert_eq!(asked_of(&fake, "t1"), labelled);
    assert_eq!(asked_of(&fake, "t3"), labelled);
    assert!(asked_of(&fake, "t2").is_empty());
    assert_eq!(fake.labels_of("t3"), ["INBOX", "Label_9"]);
    assert_eq!(rows(&nimbra, cx), ["t1", "t2*", "t3"]);
}

#[test]
fn move_to_a_label_takes_every_picked_thread_there_and_out_of_the_inbox() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    let menu = toolbar(&nimbra, cx, Menu::MoveTo);
    // Work, then Spam and New label.
    keys(menu, cx, "down enter");
    // In the label before it leaves the inbox, so none is archived unlabelled.
    let moved = ["relabel +[\"Label_9\"] -[]", "Archive"];
    assert_eq!(asked_of(&fake, "t1"), moved);
    assert_eq!(asked_of(&fake, "t3"), moved);
    assert_eq!(fake.labels_of("t1"), ["Label_9"]);
    // Nothing was open, so t2 is left unread.
    assert_eq!(rows(&nimbra, cx), ["t2*"]);
}

#[test]
fn undo_of_a_move_to_a_label_takes_it_out_of_the_labels_mailbox_too() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::MoveTo);
    let picker = shown(&nimbra, cx);
    // Work.
    keys(picker, cx, "down enter");
    cx.simulate_keystrokes("z");
    cx.run_until_parked();
    assert_eq!(fake.labels_of("t3"), ["INBOX"]);
    let work = nimbra
        .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == "Label_9"))
        .expect("Work in the sidebar");
    nimbra.update(cx, |n, cx| n.select_mailbox(View::Label(work), cx));
    cx.run_until_parked();
    assert!(rows(&nimbra, cx).is_empty());
}

#[test]
fn move_to_a_label_says_moved_there_not_done() {
    let fake = Fake::new("me@example.com");
    fake.add(Fake::thread("t1", &["INBOX"], 2_000));
    fake.add(Fake::thread("t2", &["INBOX"], 1_000));
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::new("Label_9", "Work"));
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    let menu = toolbar(&nimbra, cx, Menu::MoveTo);
    keys(menu, cx, "down enter");
    let pill = nimbra.update(cx, |n, cx| {
        n.undo_window
            .as_ref()
            .and_then(|pill| pill.update(cx, |pill, _| pill.label.clone()))
    });
    assert_eq!(pill, Some(t!("labels-moved", name = "Work")));
    // The pill says it once: no "Labelled" notice beside it.
    assert_eq!(nimbra.read_with(cx, |n, _| n.notice.clone()), None);
}

#[test]
fn a_rows_menu_moves_that_thread_to_a_label() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::MoveTo);
    let picker = shown(&nimbra, cx);
    assert_eq!(move_labels(&nimbra, cx), ["Label_9"]);
    // Work.
    keys(picker, cx, "down enter");
    assert_eq!(
        asked_of(&fake, "t3"),
        ["relabel +[\"Label_9\"] -[]", "Archive"]
    );
    assert!(asked_of(&fake, "t1").is_empty());
    assert_eq!(rows(&nimbra, cx), ["t1", "t2*"]);
}

#[test]
fn a_rows_menu_labels_that_thread() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::Label);
    let picker = shown(&nimbra, cx);
    keys(picker, cx, "down enter");
    assert_eq!(asked_of(&fake, "t3"), ["relabel +[\"Label_9\"] -[]"]);
    assert!(asked_of(&fake, "t1").is_empty());
    assert_eq!(rows(&nimbra, cx), ["t1", "t2*", "t3"]);
}

#[test]
fn a_rows_menu_moves_another_thread_and_leaves_the_open_one_open() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::MoveTo);
    let picker = shown(&nimbra, cx);
    keys(picker, cx, "down enter");
    assert_eq!(
        asked_of(&fake, "t3"),
        ["relabel +[\"Label_9\"] -[]", "Archive"]
    );
    // As the menu's other actions: t1 stays open, and t2, which nobody opened, unread.
    let open = nimbra.read_with(cx, |n, _| n.mails[n.selected].id.clone());
    assert_eq!(open.as_deref(), Some("t1"));
    assert!(asked_of(&fake, "t2").is_empty());
    assert_eq!(rows(&nimbra, cx), ["t1", "t2*"]);
}

#[test]
fn a_rows_menu_labels_a_thread_not_picked_and_keeps_the_picked_ones() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 1]);
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::Label);
    let picker = shown(&nimbra, cx);
    keys(picker, cx, "down enter");
    assert_eq!(asked_of(&fake, "t3"), ["relabel +[\"Label_9\"] -[]"]);
    assert!(asked_of(&fake, "t1").is_empty());
    assert!(asked_of(&fake, "t2").is_empty());
    let picked = nimbra.read_with(cx, |n, _| {
        let mut picked: Vec<usize> = n.picked.iter().copied().collect();
        picked.sort_unstable();
        picked
    });
    assert_eq!(picked, [0, 1]);
}

#[test]
fn a_picked_rows_menu_moves_every_picked_thread() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    let menu = right_click(&nimbra, cx, 2);
    choose_row(&nimbra, cx, menu, RowAction::MoveTo);
    let picker = shown(&nimbra, cx);
    keys(picker, cx, "down enter");
    let moved = ["relabel +[\"Label_9\"] -[]", "Archive"];
    assert_eq!(asked_of(&fake, "t1"), moved);
    assert_eq!(asked_of(&fake, "t3"), moved);
    // Nothing was open, so t2 is left unread.
    assert!(asked_of(&fake, "t2").is_empty());
    assert_eq!(rows(&nimbra, cx), ["t2*"]);
}

#[test]
fn a_rows_menu_offers_move_to_but_no_label_on_an_account_of_folders() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    right_click(&nimbra, cx, 0);
    let actions = nimbra.read_with(cx, |n, _| n.row_actions.clone());
    assert!(actions.contains(&RowAction::MoveTo));
    assert!(!actions.contains(&RowAction::Label));
}

#[test]
fn move_to_inbox_out_of_a_label_takes_the_label_off_and_undo_puts_it_back() {
    let fake = Fake::new("me@example.com");
    fake.add(Fake::thread("t1", &["Label_9"], 1_000));
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::new("Label_9", "Work"));
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    let work = nimbra
        .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == "Label_9"))
        .expect("Work in the sidebar");
    nimbra.update(cx, |n, cx| n.select_mailbox(View::Label(work), cx));
    cx.run_until_parked();
    open_the_top(cx);
    assert_eq!(rows(&nimbra, cx), ["t1"]);
    let menu = toolbar(&nimbra, cx, Menu::MoveTo);
    // Work, then Inbox.
    keys(menu, cx, "down down enter");
    assert!(rows(&nimbra, cx).is_empty());
    // One change: kept in Work, it would be in the inbox and in the label at once.
    assert_eq!(
        asked_of(&fake, "t1"),
        ["relabel +[\"INBOX\"] -[\"Label_9\"]"]
    );
    assert_eq!(fake.labels_of("t1"), ["INBOX"]);
    cx.simulate_keystrokes("z");
    cx.run_until_parked();
    assert_eq!(rows(&nimbra, cx), ["t1"]);
    assert_eq!(
        asked_of(&fake, "t1")[1..],
        ["relabel +[\"Label_9\"] -[\"INBOX\"]"]
    );
    assert_eq!(fake.labels_of("t1"), ["Label_9"]);
}

/// Two accounts, `w1` at work and `h1` at home, both in All inboxes and both picked.
fn both_inboxes_picked(
    app: &mut gpui::TestAppContext,
) -> (
    crate::app::app_tests::OneApp,
    [Arc<Fake>; 2],
    Entity<Nimbra>,
    &mut VisualTestContext,
) {
    let servers = [
        server_with("me@work.example", "w1"),
        server_with("me@home.example", "h1"),
    ];
    let (one, _, nimbra, cx) = launched_after(app, &servers, |ids| left_on_all_inboxes(&ids[0]));
    assert_eq!(nimbra.read_with(cx, |n, _| n.mailbox), View::ALL_INBOXES);
    pick(&nimbra, cx, &[0, 1]);
    (one, servers, nimbra, cx)
}

#[test]
fn in_all_inboxes_each_picked_thread_is_changed_on_its_own_accounts_server() {
    let mut app = gpui::TestAppContext::single();
    let (_one, [work, home], nimbra, cx) = both_inboxes_picked(&mut app);
    let menu = right_click(&nimbra, cx, 0);
    // Mark as unread, Star, then Done.
    keys(menu, cx, "down down down enter");
    assert_eq!(work.asked(), [("w1".to_string(), "Archive".to_string())]);
    assert_eq!(home.asked(), [("h1".to_string(), "Archive".to_string())]);
    assert!(rows(&nimbra, cx).is_empty());
}

#[test]
fn threads_of_two_accounts_get_no_label_from_the_labels_menu() {
    let mut app = gpui::TestAppContext::single();
    let (_one, [work, home], nimbra, cx) = both_inboxes_picked(&mut app);
    let menu = toolbar(&nimbra, cx, Menu::Labels);
    // Its one row only says to pick threads of one account.
    keys(menu, cx, "down enter");
    assert!(work.asked().is_empty());
    assert!(home.asked().is_empty());
    let sheet = nimbra.read_with(cx, |n, _| n.new_label.is_some());
    assert!(!sheet, "no new label sheet for no account");
}

#[test]
fn h_with_several_picked_snoozes_each_of_them() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    pick(&nimbra, cx, &[0, 2]);
    cx.simulate_keystrokes("h");
    let menu = nimbra
        .read_with(cx, |nimbra, _| nimbra.snooze_window)
        .expect("the snooze menu opens");
    // Its first time.
    cx.cx.simulate_keystrokes(menu.into(), "enter");
    cx.run_until_parked();
    let mut snoozed: Vec<String> = nimbra.read_with(cx, |nimbra, _| {
        nimbra.snoozed.iter().map(|s| s.thread_id.clone()).collect()
    });
    snoozed.sort();
    assert_eq!(snoozed, ["t1", "t3"]);
    // Nothing was open, so t2 is left unread.
    assert_eq!(rows(&nimbra, cx), ["t2*"]);
}

#[test]
fn typing_a_smart_snooze_time_selects_the_guess_first_and_snoozes_on_enter() {
    crate::i18n::set(crate::i18n::Language::English);
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    cx.simulate_keystrokes("h");
    let menu = nimbra
        .read_with(cx, |nimbra, _| nimbra.snooze_window)
        .expect("the snooze menu opens");

    // Type `7d`: the guessed option appears first and is selected.
    let before = chrono::Local::now().date_naive();
    cx.cx.simulate_keystrokes(menu.into(), "7 d");
    cx.run_until_parked();
    let after = chrono::Local::now().date_naive();
    let (sel, guess_label, guess_ms) = menu
        .read_with(cx, |view, _| {
            (
                view.sel,
                view.guess.as_ref().map(|g| g.choice.label.clone()),
                view.guess.as_ref().map(|g| g.choice.until_ms),
            )
        })
        .expect("snooze menu still open");
    assert_eq!(sel, Some(0));
    assert_eq!(guess_label.as_deref(), Some("In 7 days"));
    let expected_ms = guess_ms.expect("guessed timestamp");
    // A week from today, at 9:00 (today read before and after typing, in case midnight
    // came between).
    let guessed = chrono::DateTime::from_timestamp_millis(expected_ms)
        .unwrap()
        .with_timezone(&chrono::Local);
    let week_on = |day: chrono::NaiveDate| day + chrono::Days::new(7);
    assert!(
        [week_on(before), week_on(after)].contains(&guessed.date_naive()),
        "{guessed}"
    );
    assert_eq!(guessed.format("%H:%M").to_string(), "09:00");

    // Enter confirms the guessed time.
    cx.cx.simulate_keystrokes(menu.into(), "enter");
    cx.run_until_parked();
    assert!(nimbra.read_with(cx, |n, _| n.snooze_window.is_none()));
    let snoozed: Vec<(String, i64)> = nimbra.read_with(cx, |n, _| {
        n.snoozed
            .iter()
            .map(|s| (s.thread_id.clone(), s.until_ms))
            .collect()
    });
    assert_eq!(snoozed, vec![("t1".to_string(), expected_ms)]);
}

#[test]
fn typing_unrecognized_snooze_text_does_not_pick_a_quick_time_on_enter() {
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    cx.simulate_keystrokes("h");
    let menu = nimbra
        .read_with(cx, |nimbra, _| nimbra.snooze_window)
        .expect("the snooze menu opens");

    cx.cx.simulate_keystrokes(menu.into(), "z z z enter");
    cx.run_until_parked();
    // Menu stays open and nothing is snoozed.
    assert!(nimbra.read_with(cx, |n, _| n.snooze_window.is_some()));
    assert!(nimbra.read_with(cx, |n, _| n.snoozed.is_empty()));

    // Escape still closes the menu from the input field.
    cx.cx.simulate_keystrokes(menu.into(), "escape");
    cx.run_until_parked();
    assert!(nimbra.read_with(cx, |n, _| n.snooze_window.is_none()));
    assert!(nimbra.read_with(cx, |n, _| n.snoozed.is_empty()));
}

#[test]
fn typing_10m_is_minutes_10mo_months_and_down_passes_the_guess() {
    crate::i18n::set(crate::i18n::Language::English);
    let fake = inbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    cx.simulate_keystrokes("h");
    let menu = nimbra
        .read_with(cx, |nimbra, _| nimbra.snooze_window)
        .expect("the snooze menu opens");

    // 10m = 10 minutes
    cx.cx.simulate_keystrokes(menu.into(), "1 0 m");
    cx.run_until_parked();
    let label_10m = menu
        .read_with(cx, |v, _| v.guess.as_ref().map(|g| g.choice.label.clone()))
        .unwrap();
    assert_eq!(label_10m.as_deref(), Some("In 10 minutes"));

    // Continuing to 10mo switches to 10 months and stays selected at index 0.
    cx.cx.simulate_keystrokes(menu.into(), "o");
    cx.run_until_parked();
    let (sel, label_10mo, first_quick_ms) = menu
        .read_with(cx, |v, _| {
            (
                v.sel,
                v.guess.as_ref().map(|g| g.choice.label.clone()),
                v.choices[0].until_ms,
            )
        })
        .unwrap();
    assert_eq!(sel, Some(0));
    assert_eq!(label_10mo.as_deref(), Some("In 10 months"));

    // Pressing Down moves past the guessed row to the first quick time, and Enter picks it.
    cx.cx.simulate_keystrokes(menu.into(), "down enter");
    cx.run_until_parked();
    let snoozed: Vec<(String, i64)> = nimbra.read_with(cx, |n, _| {
        n.snoozed
            .iter()
            .map(|s| (s.thread_id.clone(), s.until_ms))
            .collect()
    });
    assert_eq!(snoozed, vec![("t1".to_string(), first_quick_ms)]);
}

#[test]
fn a_labels_x_in_the_reader_takes_it_off_the_thread_and_on_the_server() {
    let fake = Fake::new("me@example.com");
    fake.add(Fake::thread("t1", &["INBOX", "Label_9"], 1_000));
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::new("Label_9", "Work"));
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in(&mut app, fake.clone());
    open_the_top(cx);
    // What a click on the × of Work's chip in the open thread does (`reading.rs`).
    nimbra.update(cx, |nimbra, cx| {
        nimbra.remove_label(0, "Label_9".into(), cx)
    });
    cx.run_until_parked();
    let shown = nimbra.read_with(cx, |n, _| n.mails[0].labels.clone());
    assert_eq!(shown, ["INBOX"]);
    assert_eq!(asked_of(&fake, "t1"), ["relabel +[] -[\"Label_9\"]"]);
    assert_eq!(fake.labels_of("t1"), ["INBOX"]);
    assert_eq!(rows(&nimbra, cx), ["t1"]);
}

/// An account on its own servers that can open a team's shared mailbox: its Inbox (`S1`,
/// holding `s1`), Projects (`S2`, holding `s2`) and Spam (`S3`), beside the account's own
/// Work (`L9`).
fn with_a_shared_mailbox() -> Arc<Fake> {
    let fake = server_with("me@work.example", "w1");
    let team = |id: &str, name: &str, role| mail::Label {
        shared: Some(mail::Shared {
            group: "shared/team".into(),
            name: "Team".into(),
            role,
        }),
        ..mail::Label::new(id, name)
    };
    fake.labels.lock().unwrap().extend([
        mail::Label::new("L9", "Work"),
        team("S1", "Inbox", Some(mail::Role::Inbox)),
        team("S2", "Projects", None),
        team("S3", "Spam", Some(mail::Role::Spam)),
    ]);
    fake.add(Fake::thread("s1", &[mail::SHARED, "S1"], 2_000));
    fake.add(Fake::thread("s2", &[mail::SHARED, "S2"], 2_000));
    fake
}

/// Opens the shared mailbox's Inbox (`with_a_shared_mailbox`) from the sidebar.
fn open_shared_inbox(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) {
    let at = nimbra
        .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == "S1"))
        .expect("the shared Inbox in the sidebar");
    nimbra.update(cx, |n, cx| n.select_mailbox(View::Label(at), cx));
    cx.run_until_parked();
}

/// The labels the open Move to menu offers, by id.
fn move_labels(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) -> Vec<String> {
    nimbra.read_with(cx, |n, _| {
        n.move_targets
            .iter()
            .filter_map(|target| match target {
                MoveTarget::Label(id) => Some(id.clone()),
                _ => None,
            })
            .collect()
    })
}

#[test]
fn e_in_a_shared_inbox_archives_within_that_mailbox() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    // Never in the account's own inbox.
    assert_eq!(rows(&nimbra, cx), ["w1"]);
    open_shared_inbox(&nimbra, cx);
    assert_eq!(rows(&nimbra, cx), ["s1"]);
    open_the_top(cx);
    cx.simulate_keystrokes("e");
    cx.run_until_parked();
    assert!(rows(&nimbra, cx).is_empty());
    assert_eq!(asked_of(&fake, "s1"), ["Archive"]);
    // Nor in the account's own Done meanwhile: it is in that mailbox's archive.
    nimbra.update(cx, |n, cx| n.select_mailbox(View::Done, cx));
    cx.run_until_parked();
    assert!(!rows(&nimbra, cx).contains(&"s1".to_string()));
}

#[test]
fn move_to_offers_only_the_folders_of_the_mailbox_the_mail_is_in() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    // The account's own mail: its own folders.
    open_the_top(cx);
    toolbar(&nimbra, cx, Menu::MoveTo);
    assert_eq!(move_labels(&nimbra, cx), ["L9"]);
    nimbra.update(cx, |n, cx| n.close_menu_window(cx));
    // A shared mailbox's: that mailbox's.
    open_shared_inbox(&nimbra, cx);
    open_the_top(cx);
    toolbar(&nimbra, cx, Menu::MoveTo);
    // Its Inbox and Spam are Move to's own (`move_to_in_a_shared_mailbox_...`).
    assert_eq!(move_labels(&nimbra, cx), ["S2"]);
    // Nor a new label, in Labels or Move to: it would be the account's own.
    assert!(!nimbra.read_with(cx, |n, _| offers_new_label(&n.target_labels(&n.account_id))));
}

#[test]
fn a_new_label_nests_only_under_the_accounts_own() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    nimbra.update(cx, |n, cx| {
        n.open_label_sheet(LabelSheet::New { apply: false }, cx)
    });
    cx.run_until_parked();
    let nest: Vec<String> = nimbra.read_with(cx, |n, _| {
        n.nest_labels().into_iter().map(|l| l.id).collect()
    });
    assert_eq!(nest, ["L9"]);
}

#[test]
fn dragged_mail_drops_only_on_the_folders_of_its_own_mailbox() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    let label = |id: &str| {
        nimbra
            .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == id))
            .map(View::Label)
            .expect("in the sidebar")
    };
    let (work, inbox, projects) = (label("L9"), label("S1"), label("S2"));
    // Drags as the sidebar takes them: by the mailbox each label is a folder of.
    let drop = |nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext, onto: View| {
        cx.update(|window, cx| {
            nimbra.update(cx, |n, cx| {
                let dragged = n.dragged_threads(0, false).expect("a row to drag");
                n.drop_threads(&dragged, onto, None, window, cx)
            })
        });
        cx.run_until_parked();
    };
    let dragged = |nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext| {
        nimbra.read_with(cx, |n, _| {
            n.dragged_threads(0, false).and_then(|d| d.shared)
        })
    };
    // The account's own mail: its own folders, none of the shared mailbox's.
    let own = dragged(&nimbra, cx);
    assert_eq!(own, None);
    assert!(crate::app::drag_threads::accepts(
        work,
        None,
        own.as_deref()
    ));
    assert!(!crate::app::drag_threads::accepts(
        projects,
        Some("shared/team"),
        own.as_deref()
    ));
    drop(&nimbra, cx, projects);
    assert!(asked_of(&fake, "w1").is_empty());
    // The shared mailbox's: its own folders alone.
    nimbra.update(cx, |n, cx| n.select_mailbox(inbox, cx));
    cx.run_until_parked();
    let team = dragged(&nimbra, cx);
    assert_eq!(team.as_deref(), Some("shared/team"));
    assert!(!crate::app::drag_threads::accepts(
        work,
        None,
        team.as_deref()
    ));
    assert!(crate::app::drag_threads::accepts(
        projects,
        Some("shared/team"),
        team.as_deref()
    ));
    drop(&nimbra, cx, work);
    assert!(asked_of(&fake, "s1").is_empty());
    drop(&nimbra, cx, projects);
    // Out of its Inbox, as out of the account's own.
    assert_eq!(asked_of(&fake, "s1"), ["relabel +[\"S2\"] -[]", "Archive"]);
    assert!(rows(&nimbra, cx).is_empty());
}

#[test]
fn move_to_in_a_shared_mailbox_offers_its_inbox_and_spam_once() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    let targets = |nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext| {
        nimbra.read_with(cx, |n, _| n.move_targets.clone())
    };
    let projects = MoveTarget::Label("S2".into());
    // In its Inbox: its folders, and Spam once, as the built-in one that acts within it.
    open_shared_inbox(&nimbra, cx);
    open_the_top(cx);
    toolbar(&nimbra, cx, Menu::MoveTo);
    assert_eq!(targets(&nimbra, cx), [projects.clone(), MoveTarget::Spam]);
    nimbra.update(cx, |n, cx| n.close_menu_window(cx));
    // In another of its folders: Inbox and Spam once each.
    let at = nimbra
        .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == "S2"))
        .expect("Projects in the sidebar");
    nimbra.update(cx, |n, cx| n.select_mailbox(View::Label(at), cx));
    cx.run_until_parked();
    open_the_top(cx);
    toolbar(&nimbra, cx, Menu::MoveTo);
    assert_eq!(
        targets(&nimbra, cx),
        [projects, MoveTarget::Inbox, MoveTarget::Spam]
    );
}

#[test]
fn v_in_a_shared_mailbox_lists_its_inbox_and_spam_once_under_its_name() {
    let fake = with_a_shared_mailbox();
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    open_shared_inbox(&nimbra, cx);
    open_the_top(cx);
    cx.simulate_keystrokes("v");
    cx.run_until_parked();
    let (runs, tag) = nimbra.read_with(cx, |n, _| {
        let runs: Vec<super::palette::PaletteRun> =
            n.palette_rows.iter().map(|r| r.run.clone()).collect();
        (runs, n.palette_rows.first().map(|r| r.hint.clone()))
    });
    assert_eq!(
        runs,
        [
            super::palette::PaletteRun::Move(MoveTarget::Label("S2".into())),
            super::palette::PaletteRun::Move(MoveTarget::Spam),
        ]
    );
    // Tagged with the shared mailbox's name, not the account's address.
    assert_eq!(tag.as_deref(), Some("Team"));
}

#[test]
fn each_shared_folder_clicked_lists_its_own_mail() {
    let fake = with_a_shared_mailbox();
    let bob = |id: &str, name: &str, role| mail::Label {
        shared: Some(mail::Shared {
            group: "Other Users/bob".into(),
            name: "Bob".into(),
            role,
        }),
        ..mail::Label::new(id, name)
    };
    fake.labels.lock().unwrap().extend([
        bob("B1", "INBOX", Some(mail::Role::Inbox)),
        bob("B2", "Archive", Some(mail::Role::Archive)),
    ]);
    fake.add(Fake::thread("b1", &[mail::SHARED, "B1"], 3_000));
    fake.add(Fake::thread("b2", &[mail::SHARED, "B2"], 3_000));
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    let open = |nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext, id: &str| {
        let at = nimbra
            .read_with(cx, |n, _| n.labels.iter().position(|l| l.id == id))
            .expect("in the sidebar");
        nimbra.update(cx, |n, cx| n.select_mailbox(View::Label(at), cx));
        cx.run_until_parked();
        let open = nimbra.read_with(cx, |n, _| match n.mailbox {
            View::Label(i) => n.labels.get(i).map(|l| l.id.clone()),
            _ => None,
        });
        assert_eq!(
            open.as_deref(),
            Some(id),
            "the folder clicked is the one open"
        );
        rows(nimbra, cx)
    };
    for _ in 0..2 {
        assert_eq!(open(&nimbra, cx, "B2"), ["b2"]);
        assert_eq!(open(&nimbra, cx, "S1"), ["s1"]);
        assert_eq!(open(&nimbra, cx, "B1"), ["b1"]);
        assert_eq!(open(&nimbra, cx, "S2"), ["s2"]);
        assert!(open(&nimbra, cx, "S3").is_empty());
        assert_eq!(open(&nimbra, cx, "L9"), Vec::<String>::new());
    }
}

#[test]
fn a_folder_the_server_keeps_offers_no_rename_or_delete() {
    let fake = server_with("me@163.example", "w1");
    fake.labels.lock().unwrap().extend([
        mail::Label::new("L9", "Work"),
        mail::Label {
            fixed: true,
            ..mail::Label::new("L8", "订阅邮件")
        },
    ]);
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    nimbra.read_with(cx, |n, _| {
        let at = |id: &str| n.labels.iter().position(|l| l.id == id).unwrap();
        assert!(n.label_row_fixed(true, at("L8")));
        assert!(!n.label_row_fixed(true, at("L9")));
    });
}

#[test]
fn a_rows_menu_copies_the_link_to_its_latest_email() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[server_with("me@work.example", "w1")]);
    // Its Message-ID not known: nothing to link to.
    let menu = right_click(&nimbra, cx, 0);
    assert!(nimbra.read_with(cx, |n, _| !n.row_actions.contains(&RowAction::CopyLink)));
    keys(menu, cx, "escape");
    nimbra.update(cx, |n, _| {
        n.mails[0].latest_message_id = Some("<w1+x@work.example>".into());
    });
    right_click(&nimbra, cx, 0);
    choose(&nimbra, cx, Menu::Row(0), |n| {
        n.row_actions.iter().position(|a| *a == RowAction::CopyLink)
    });
    assert_eq!(
        cx.read_from_clipboard()
            .and_then(|item| item.text())
            .as_deref(),
        Some("nimbra://message/%3Cw1%2Bx@work.example%3E")
    );
}

struct RawFake {
    inner: Arc<Fake>,
    raw: Vec<u8>,
    downloads: std::sync::Mutex<Vec<(String, String)>>,
}

impl mail::Provider for RawFake {
    fn profile(&self) -> anyhow::Result<(String, String)> {
        self.inner.profile()
    }
    fn writes(&self) -> u64 {
        self.inner.writes()
    }
    fn forget_rows(&self) {
        self.inner.forget_rows()
    }
    fn keep_rows_in(&self, store: &Arc<crate::store::Store>) {
        self.inner.keep_rows_in(store)
    }
    fn history(&self, start: &str) -> anyhow::Result<mail::Changes> {
        self.inner.history(start)
    }
    fn wait_for_change(&self, timeout: Duration) -> bool {
        self.inner.wait_for_change(timeout)
    }
    fn attachment_flags(
        &self,
        view: View,
        label_id: Option<&str>,
        ids: &[String],
        newest_ms: i64,
    ) -> anyhow::Result<Vec<mail::Attached>> {
        self.inner.attachment_flags(view, label_id, ids, newest_ms)
    }
    fn search_count(&self, query: &str) -> anyhow::Result<Option<mail::SearchCount>> {
        self.inner.search_count(query)
    }
    fn threads_page(
        &self,
        view: View,
        label_id: Option<&str>,
        limit: usize,
        page: Option<&str>,
    ) -> anyhow::Result<(Vec<mail::Summary>, Option<String>)> {
        self.inner.threads_page(view, label_id, limit, page)
    }
    fn lists_messages(&self) -> bool {
        self.inner.lists_messages()
    }
    fn lists_messages_cheaply(&self) -> bool {
        self.inner.lists_messages_cheaply()
    }
    fn fill_page(&self) -> usize {
        self.inner.fill_page()
    }
    fn messages_page(
        &self,
        view: View,
        label_id: Option<&str>,
        limit: usize,
        page: Option<&str>,
    ) -> anyhow::Result<(Vec<mail::Summary>, Option<String>)> {
        self.inner.messages_page(view, label_id, limit, page)
    }
    fn message_rows(
        &self,
        threads: &[String],
        recipient: bool,
    ) -> anyhow::Result<Vec<Option<Vec<mail::Summary>>>> {
        self.inner.message_rows(threads, recipient)
    }
    fn message(&self, id: &str) -> anyhow::Result<mail::Message> {
        self.inner.message(id)
    }
    fn page_after(
        &self,
        view: View,
        label_id: Option<&str>,
        count: usize,
    ) -> anyhow::Result<Option<String>> {
        self.inner.page_after(view, label_id, count)
    }
    fn summary(&self, id: &str, recipient: bool) -> anyhow::Result<mail::Summary> {
        self.inner.summary(id, recipient)
    }
    fn thread(&self, id: &str) -> anyhow::Result<Vec<mail::Message>> {
        self.inner.thread(id)
    }
    fn download(&self, message_id: &str, attachment_id: &str) -> anyhow::Result<Vec<u8>> {
        self.downloads
            .lock()
            .unwrap()
            .push((message_id.to_string(), attachment_id.to_string()));
        if attachment_id == mail::ORIGINAL {
            Ok(self.raw.clone())
        } else {
            self.inner.download(message_id, attachment_id)
        }
    }
    fn change(&self, id: &str, change: mail::Change) -> anyhow::Result<()> {
        self.inner.change(id, change)
    }
    fn draft_for_thread(&self, thread_id: &str) -> anyhow::Result<mail::Draft> {
        self.inner.draft_for_thread(thread_id)
    }
    fn draft(&self, id: &str) -> anyhow::Result<mail::Draft> {
        self.inner.draft(id)
    }
    fn save_draft(
        &self,
        id: Option<&str>,
        outgoing: &mail::Outgoing,
    ) -> anyhow::Result<mail::SavedDraft> {
        self.inner.save_draft(id, outgoing)
    }
    fn send_draft(&self, id: &str, outgoing: &mail::Outgoing) -> anyhow::Result<()> {
        self.inner.send_draft(id, outgoing)
    }
    fn keep_as_draft(
        &self,
        id: Option<&str>,
        outgoing: &mail::Outgoing,
    ) -> anyhow::Result<mail::SavedDraft> {
        self.inner.keep_as_draft(id, outgoing)
    }
    fn send_saved_draft(&self, id: &str) -> anyhow::Result<()> {
        self.inner.send_saved_draft(id)
    }
    fn delete_draft(&self, id: &str) -> anyhow::Result<()> {
        self.inner.delete_draft(id)
    }
    fn send_message(&self, outgoing: &mail::Outgoing) -> anyhow::Result<()> {
        self.inner.send_message(outgoing)
    }
    fn delete_thread(&self, id: &str) -> anyhow::Result<()> {
        self.inner.delete_thread(id)
    }
    fn labels(&self) -> anyhow::Result<Vec<mail::Label>> {
        self.inner.labels()
    }
    fn create_label(&self, name: &str) -> anyhow::Result<mail::Label> {
        self.inner.create_label(name)
    }
    fn rename_label(&self, id: &str, name: &str) -> anyhow::Result<()> {
        self.inner.rename_label(id, name)
    }
    fn delete_label(&self, id: &str) -> anyhow::Result<()> {
        self.inner.delete_label(id)
    }
    fn add_label(&self, id: &str, label_id: &str) -> anyhow::Result<()> {
        self.inner.add_label(id, label_id)
    }
    fn remove_label(&self, id: &str, label_id: &str) -> anyhow::Result<()> {
        self.inner.remove_label(id, label_id)
    }
    fn relabel(&self, id: &str, add: &[&str], remove: &[&str]) -> anyhow::Result<()> {
        self.inner.relabel(id, add, remove)
    }
    fn counts(&self, label_ids: &[String]) -> HashMap<String, (u32, u32)> {
        self.inner.counts(label_ids)
    }
    fn count_clock(&self) -> Option<&nimbra_core::listing::CountClock> {
        self.inner.count_clock()
    }
    fn unread_elsewhere(&self) -> anyhow::Result<u32> {
        self.inner.unread_elsewhere()
    }
}

#[test]
fn view_source_sits_with_the_seldom_used_and_hides_when_unavailable() {
    let work = server_with("me@work.example", "w1");
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&work));
    open_the_top(cx);
    let actions = nimbra.read_with(cx, |n, _| {
        assert!(n.menu_state().source);
        n.message_menu(0)
            .into_iter()
            .map(|(a, _, _)| a)
            .collect::<Vec<_>>()
    });
    let print = actions
        .iter()
        .position(|a| *a == MessageAction::Print)
        .expect("Print is offered");
    let src = actions
        .iter()
        .position(|a| *a == MessageAction::ViewSource)
        .expect("View source is offered");
    // After Print, in the group of what is seldom wanted, before what removes it.
    assert!(src > print);
    assert!(
        actions[src + 1..]
            .iter()
            .all(|a| matches!(a, MessageAction::Block | MessageAction::Delete))
    );

    // Without a key, View source is hidden.
    nimbra.update(cx, |n, _| {
        n.mails[0].header.key.clear();
    });
    let no_key = nimbra.read_with(cx, |n, _| {
        assert!(!n.menu_state().source);
        n.message_menu(0)
            .into_iter()
            .any(|(a, _, _)| a == MessageAction::ViewSource)
    });
    assert!(!no_key);

    // In Drafts, View source is hidden even with a key.
    nimbra.update(cx, |n, _| {
        n.mails[0].header.key = "w1-1".into();
        n.mailbox = View::Drafts;
    });
    let in_drafts = nimbra.read_with(cx, |n, _| {
        assert!(!n.menu_state().source);
        n.message_menu(0)
            .into_iter()
            .any(|(a, _, _)| a == MessageAction::ViewSource)
    });
    assert!(!in_drafts);
}

#[test]
fn view_source_downloads_original_toggles_headers_and_copies() {
    let fake = server_with("me@work.example", "w1");
    let raw_eml = concat!(
        "Received: from mx.example.com by mail.work.example; Sat, 19 Dec 2026 11:00:00 +0000\r\n",
        "Authentication-Results: mail.work.example; spf=pass; dkim=pass; dmarc=pass\r\n",
        "From: Alice <alice@example.com>\r\n",
        "To: me@work.example\r\n",
        "Subject: Subject w1\r\n",
        "Message-ID: <w1@example.com>\r\n",
        "\r\n",
        "Hello raw body line\r\n"
    );
    let expected_headers = raw_eml.split_once("\r\n\r\n").unwrap().0;
    let client = Arc::new(RawFake {
        inner: fake,
        raw: raw_eml.as_bytes().to_vec(),
        downloads: std::sync::Mutex::new(Vec::new()),
    });
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = signed_in_to(&mut app, "me@work.example", client.clone());
    open_the_top(cx);

    // The command palette lists both View source and Copy source while a message with a key is open.
    nimbra.update(cx, |n, cx| {
        n.open_palette(palette::PaletteMode::Commands, cx)
    });
    cx.run_until_parked();
    nimbra.read_with(cx, |n, _| {
        assert!(
            n.palette_rows
                .iter()
                .any(|r| r.run == palette::PaletteRun::ViewSource)
        );
        assert!(
            n.palette_rows
                .iter()
                .any(|r| r.run == palette::PaletteRun::CopySource)
        );
    });
    nimbra.update(cx, |n, cx| n.close_palette(cx));
    cx.run_until_parked();

    toolbar(&nimbra, cx, Menu::Message(0));
    choose(&nimbra, cx, Menu::Message(0), |n| {
        n.message_actions
            .iter()
            .position(|a| *a == MessageAction::ViewSource)
    });
    cx.run_until_parked();

    assert_eq!(
        *client.downloads.lock().unwrap(),
        vec![("w1-1".to_string(), mail::ORIGINAL.to_string())]
    );
    nimbra.read_with(cx, |n, _| {
        assert!(n.modal_open());
        let source = n.raw_source.as_ref().expect("raw source modal open");
        assert_eq!(source.tab, raw_source::SourceTab::Full);
        let raw_source::SourceState::Ready(raw) = &source.state else {
            panic!("expected ready raw source state");
        };
        assert_eq!(
            raw.preview_for(raw_source::SourceTab::Full).0.as_str(),
            raw_eml
        );
        assert_eq!(
            raw.preview_for(raw_source::SourceTab::Headers).0.as_str(),
            expected_headers
        );
    });

    nimbra.update(cx, |n, cx| {
        n.set_raw_source_tab(raw_source::SourceTab::Headers, cx);
        n.copy_raw_source(raw_source::SourceTab::Headers, cx);
    });
    assert_eq!(
        cx.read_from_clipboard()
            .and_then(|item| item.text())
            .as_deref(),
        Some(expected_headers)
    );

    nimbra.update(cx, |n, cx| {
        n.copy_raw_source(raw_source::SourceTab::Full, cx);
    });
    assert_eq!(
        cx.read_from_clipboard()
            .and_then(|item| item.text())
            .as_deref(),
        Some(raw_eml)
    );

    // Escape closes the modal cleanly.
    cx.simulate_keystrokes("escape");
    cx.run_until_parked();
    nimbra.read_with(cx, |n, _| {
        assert!(n.raw_source.is_none());
        assert!(!n.modal_open());
    });
}

#[test]
fn demo_mode_hides_view_source_in_message_menu() {
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = crate::app::app_tests::open(&mut app);
    assert!(nimbra.read_with(cx, |n, _| n.is_demo()));
    let has_view_source = nimbra.read_with(cx, |n, _| {
        n.message_menu(0)
            .into_iter()
            .any(|(a, _, _)| a == MessageAction::ViewSource)
    });
    assert!(!has_view_source);
}

#[test]
fn on_an_imap_account_with_tags_label_lists_its_tags_and_move_to_its_folders() {
    let fake = server_with("me@imap.example", "w1");
    fake.add(Fake::thread("w2", &["INBOX"], 500));
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::new("f576f726b", "Work"));
    let mut app = gpui::TestAppContext::single();
    let (_one, ids, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    // Folders alone: a label would only move the mail, as Move to does.
    assert!(nimbra.read_with(cx, |n, _| n.only_folders(&ids[0])));
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::tag("k74726176656c", "Travel"));
    nimbra.update(cx, |n, cx| n.refresh_labels(true, cx));
    cx.run_until_parked();
    assert!(!nimbra.read_with(cx, |n, _| n.only_folders(&ids[0])));
    let names = |nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext| {
        nimbra.read_with(cx, |n, _| {
            n.menu_labels
                .iter()
                .map(|l| l.name.clone())
                .collect::<Vec<_>>()
        })
    };
    pick(&nimbra, cx, &[0, 1]);
    let menu = toolbar(&nimbra, cx, Menu::Labels);
    assert_eq!(names(&nimbra, cx), ["Travel"]);
    keys(menu, cx, "down enter");
    let tagged = ["relabel +[\"k74726176656c\"] -[]"];
    assert_eq!(asked_of(&fake, "w1"), tagged);
    assert_eq!(asked_of(&fake, "w2"), tagged);
    // Tagged, they stay in the inbox.
    assert_eq!(rows(&nimbra, cx), ["w1", "w2"]);
    // Move to lists the folder.
    toolbar(&nimbra, cx, Menu::MoveTo);
    let targets = nimbra.read_with(cx, |n, _| n.move_targets.clone());
    assert!(targets.contains(&MoveTarget::Label("f576f726b".into())));
}

/// Types `name` in the open label sheet and presses Return.
fn create_in_sheet(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext, name: &str) {
    let input = nimbra
        .read_with(cx, |n, _| n.new_label.clone())
        .expect("the label sheet is open");
    cx.update(|_, cx| input.update(cx, |input, cx| input.set(name.into(), usize::MAX, cx)));
    cx.run_until_parked();
    cx.simulate_keystrokes("enter");
    cx.run_until_parked();
}

#[test]
fn the_tags_sections_new_tag_is_made_as_a_tag_on_the_server() {
    let fake = server_with("me@imap.example", "w1");
    fake.keeps_tags
        .store(true, std::sync::atomic::Ordering::SeqCst);
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    nimbra.update(cx, |n, cx| n.open_new_tag(cx));
    cx.run_until_parked();
    assert!(nimbra.read_with(cx, |n, _| n.sheet_tag()));
    create_in_sheet(&nimbra, cx, "Urgent");
    assert_eq!(*fake.tags_asked.lock().unwrap(), ["Urgent"]);
    let listed = nimbra.read_with(cx, |n, _| {
        n.labels
            .iter()
            .any(|l| l.id == "k757267656e74" && l.name == "Urgent" && l.is_tag())
    });
    assert!(listed, "the new tag is in the account's list");
}

#[test]
fn a_new_label_from_label_on_a_tag_account_is_a_tag_put_on_the_thread() {
    let fake = server_with("me@imap.example", "w1");
    fake.keeps_tags
        .store(true, std::sync::atomic::Ordering::SeqCst);
    fake.labels
        .lock()
        .unwrap()
        .push(mail::Label::new("f576f726b", "Work"));
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    pick(&nimbra, cx, &[0]);
    let menu = toolbar(&nimbra, cx, Menu::Labels);
    // No tags yet: Create new is its one row.
    assert!(nimbra.read_with(cx, |n, _| n.menu_labels.is_empty()));
    keys(menu, cx, "down enter");
    assert!(nimbra.read_with(cx, |n, _| n.sheet_tag()));
    // A folder of that name is not the tag.
    create_in_sheet(&nimbra, cx, "Work");
    assert_eq!(*fake.tags_asked.lock().unwrap(), ["Work"]);
    assert_eq!(asked_of(&fake, "w1"), ["relabel +[\"k776f726b\"] -[]"]);
    assert_eq!(rows(&nimbra, cx), ["w1"]);
}

#[test]
fn picked_rows_share_what_they_drag_and_another_row_drags_itself() {
    let fake = Fake::new("me@example.com");
    let now = chrono::Utc::now().timestamp_millis();
    for n in 0..4 {
        fake.add(Fake::thread(&format!("t{n}"), &["INBOX"], now - n * 60_000));
    }
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, std::slice::from_ref(&fake));
    nimbra.update(cx, |n, _| {
        n.picked = [0, 1, 2].into_iter().collect();
        let picked = n.picked_threads();
        assert_eq!(picked.len(), 3);
        let first = n.dragged_threads_with(0, false, Some(&picked)).unwrap();
        let second = n.dragged_threads_with(2, false, Some(&picked)).unwrap();
        assert!(
            std::rc::Rc::ptr_eq(&first.threads, &second.threads),
            "one list for all"
        );
        assert_eq!(first.threads, n.dragged_threads(0, false).unwrap().threads);
        // A row not picked drags only itself.
        let other = n.dragged_threads_with(3, false, Some(&picked)).unwrap();
        assert_eq!(other.threads.len(), 1);
        assert_eq!(other.threads[0], n.thread_key(&n.mails[3]));
    });
}
