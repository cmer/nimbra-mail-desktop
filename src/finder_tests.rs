//! Search, as a user does it in the app's window: `/`, words typed, the arrow keys and
//! Return in the search panel, Escape to leave the results.

use super::*;
use crate::app::app_tests::{launched_with, rows, wait};
use gpui::VisualTestContext;
use nimbra_core::testing::Fake;

/// An account whose inbox has `w1`, and whose older mail, out of the inbox, has `old`.
fn server() -> Arc<Fake> {
    let fake = Fake::new("me@work.example");
    fake.add(Fake::thread("w1", &["INBOX"], 2_000));
    fake.add(Fake::thread("old", &[], 1_000));
    fake
}

/// `/` and `words` typed, and long enough for the accounts' own search to answer.
fn search(cx: &mut VisualTestContext, words: &str) {
    cx.simulate_keystrokes("/");
    cx.simulate_input(words);
    wait(cx, Duration::from_secs(2));
}

/// The search panel's results, by thread.
fn hits(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) -> Vec<String> {
    nimbra.read_with(cx, |nimbra, _| {
        nimbra
            .finder_hits
            .iter()
            .filter_map(|hit| hit.mail.id.clone())
            .collect()
    })
}

/// The thread open in the reading pane, if any.
fn open_thread(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext) -> Option<String> {
    nimbra.read_with(cx, |nimbra, _| {
        nimbra.opened.as_ref()?;
        nimbra.mails.get(nimbra.selected)?.id.clone()
    })
}

#[test]
fn a_sender_listed_as_genuine_is_vouched_for_before_their_mail_is_read() {
    let fake = Fake::new("me@work.example");
    for (id, authenticity, at) in [
        ("w1", mail::Authenticity::Pass, 2_000),
        ("w2", mail::Authenticity::Unknown, 1_000),
    ] {
        let mut thread = Fake::thread(id, &["INBOX"], at);
        thread.authenticity = authenticity;
        fake.add(thread);
    }
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[fake]);
    nimbra.update(cx, |nimbra, _| {
        for mail in &mut nimbra.mails {
            mail.loaded = false;
            mail.header = Default::default();
        }
        nimbra.cache.clear();
        for (address, authenticity) in [
            ("W1@example.com", mail::Authenticity::Pass),
            ("w2@example.com", mail::Authenticity::Unknown),
        ] {
            assert_eq!(nimbra.vouched(address), authenticity, "{address}");
        }
    });
}

#[test]
fn the_panel_offers_mail_found_on_the_server_and_return_lists_all_of_it() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[server()]);
    search(cx, "Subject old");
    // Out of the inbox, so found by the account's search, not in the list.
    assert_eq!(hits(&nimbra, cx), ["old"]);
    assert_eq!(rows(&nimbra, cx), ["w1"]);
    // Return on the first row, "See all results": the results are the list.
    cx.simulate_keystrokes("enter");
    wait(cx, Duration::from_secs(1));
    let (open, mailbox) = nimbra.read_with(cx, |n, _| (n.finder_open, n.mailbox.base()));
    assert!(!open, "the panel closes");
    assert!(mailbox == View::Search);
    assert_eq!(rows(&nimbra, cx), ["old"]);
    let recent = nimbra.read_with(cx, |n, _| n.settings.recent_searches.clone());
    assert_eq!(recent, ["Subject old"]);
}

#[test]
fn a_result_picked_with_the_arrow_keys_opens_though_it_is_not_the_first() {
    let fake = server();
    fake.add(Fake::thread("older", &[], 500));
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[fake]);
    search(cx, "Subject old");
    assert_eq!(hits(&nimbra, cx), ["old", "older"]);
    // Past "See all results" and the first result, to the second.
    cx.simulate_keystrokes("down down enter");
    wait(cx, Duration::from_secs(1));
    assert_eq!(open_thread(&nimbra, cx).as_deref(), Some("older"));
}

#[test]
fn escape_leaves_the_results_for_the_inbox() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[server()]);
    search(cx, "Subject old");
    cx.simulate_keystrokes("enter");
    wait(cx, Duration::from_secs(1));
    assert_eq!(rows(&nimbra, cx), ["old"]);
    cx.simulate_keystrokes("escape");
    wait(cx, Duration::from_secs(1));
    let mailbox = nimbra.read_with(cx, |n, _| n.mailbox.base());
    assert!(mailbox == View::Inbox);
    assert_eq!(rows(&nimbra, cx), ["w1"]);
}

/// An account whose inbox has a conversation of two messages, `lunch` (`a`, then `b`),
/// from the last few seconds: inside the window of mail kept on this computer.
fn lunch() -> Arc<Fake> {
    let now = chrono::Utc::now().timestamp_millis();
    let fake = Fake::new("me@work.example");
    fake.add_message("lunch", "a", &["INBOX"], now - 2_000);
    fake.add_message("lunch", "b", &["INBOX"], now - 1_000);
    fake
}

/// The app launched on `lunch`, its conversation opened once (so the kept mail has it, and
/// finds it in a search), then conversations turned off.
fn lunch_as_messages(
    app: &mut gpui::TestAppContext,
    fake: Arc<Fake>,
) -> (
    crate::app::app_tests::OneApp,
    Entity<Nimbra>,
    &mut VisualTestContext,
) {
    let (one, _, nimbra, cx) = launched_with(app, &[fake]);
    assert_eq!(rows(&nimbra, cx), ["lunch"]);
    crate::app::app_tests::open_the_top(cx);
    let found = nimbra.read_with(cx, |n, _| {
        let db = n.db_of(&n.account_id).expect("the kept mail");
        db.flush(std::time::Instant::now() + Duration::from_secs(3));
        let query = read_query("lunch").expect("a query");
        db.search(&query, 10, |_| None).expect("searched").len()
    });
    assert_eq!(found, 1, "the kept mail finds the conversation");
    nimbra.update(cx, |nimbra, cx| nimbra.set_conversations(false, cx));
    cx.run_until_parked();
    (one, nimbra, cx)
}

#[test]
fn with_conversations_off_search_lists_messages_never_the_kept_conversations() {
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = lunch_as_messages(&mut app, lunch());
    let (b, a) = (
        nimbra_core::mail::message_row_id("lunch", "b"),
        nimbra_core::mail::message_row_id("lunch", "a"),
    );
    // Before the servers answer, nothing of the kept mail's.
    cx.simulate_keystrokes("/");
    cx.simulate_input("lunch");
    cx.run_until_parked();
    assert!(!hits(&nimbra, cx).contains(&"lunch".to_string()));
    wait(cx, Duration::from_secs(2));
    assert_eq!(hits(&nimbra, cx), [b.as_str(), &a]);
    cx.simulate_keystrokes("enter");
    cx.run_until_parked();
    assert!(!rows(&nimbra, cx).contains(&"lunch".to_string()));
    wait(cx, Duration::from_secs(1));
    assert_eq!(rows(&nimbra, cx), [b.as_str(), &a]);
}

#[test]
fn with_conversations_off_offline_search_falls_back_to_the_kept_conversations() {
    let fake = lunch();
    let mut app = gpui::TestAppContext::single();
    let (_one, nimbra, cx) = lunch_as_messages(&mut app, fake.clone());
    fake.offline
        .store(true, std::sync::atomic::Ordering::SeqCst);
    nimbra.update(cx, |nimbra, cx| nimbra.refresh(cx));
    wait(cx, Duration::from_secs(1));
    assert!(
        nimbra.read_with(cx, |n, _| n.offline),
        "the app knows it is offline"
    );
    search(cx, "lunch");
    assert_eq!(hits(&nimbra, cx), ["lunch"]);
    cx.simulate_keystrokes("enter");
    wait(cx, Duration::from_secs(1));
    assert_eq!(rows(&nimbra, cx), ["lunch"]);
}

#[test]
fn a_search_of_every_account_keeps_what_this_mac_found_while_a_server_fails() {
    // Both from the last few seconds: inside the window of mail kept on this computer.
    let now = chrono::Utc::now().timestamp_millis();
    let (work, home) = (Fake::new("me@work.example"), Fake::new("me@home.example"));
    work.add(Fake::thread("w1", &["INBOX"], now - 2_000));
    home.add(Fake::thread("h1", &["INBOX"], now - 1_000));
    let mut app = gpui::TestAppContext::single();
    let (_one, ids, nimbra, cx) =
        crate::app::app_tests::launched_after(&mut app, &[work, home.clone()], |ids| {
            crate::app::app_tests::left_on_all_inboxes(&ids[0])
        });
    let found = nimbra.read_with(cx, |n, _| {
        let db = n.db_of(&ids[1]).expect("the other account's kept mail");
        db.flush(std::time::Instant::now() + Duration::from_secs(3));
        let query = read_query("Subject").expect("a query");
        db.search(&query, 10, |_| None).expect("searched").len()
    });
    assert_eq!(found, 1, "the kept mail finds the other account's thread");
    // That account's server cannot search now (a slow IMAP server that runs out of time
    // fails the same way): the faster one answers alone.
    home.offline
        .store(true, std::sync::atomic::Ordering::SeqCst);
    search(cx, "Subject");
    cx.simulate_keystrokes("enter");
    wait(cx, Duration::from_secs(2));
    let mailbox = nimbra.read_with(cx, |n, _| n.mailbox);
    assert!(mailbox == View::every(View::Search));
    let mut listed = rows(&nimbra, cx);
    listed.sort();
    assert_eq!(listed, ["h1", "w1"], "what this Mac found stays listed");
}

#[test]
fn a_search_of_every_account_never_finds_another_spaces_kept_mail() {
    // From the last few seconds: inside the window of mail kept on this computer.
    let now = chrono::Utc::now().timestamp_millis();
    let (one, two, home) = (
        Fake::new("me@work.example"),
        Fake::new("team@work.example"),
        Fake::new("me@home.example"),
    );
    one.add(Fake::thread("w1", &["INBOX"], now - 3_000));
    two.add(Fake::thread("w2", &["INBOX"], now - 2_000));
    home.add(Fake::thread("h1", &["INBOX"], now - 1_000));
    let mut app = gpui::TestAppContext::single();
    let (_one, ids, nimbra, cx) =
        crate::app::app_tests::launched_after(&mut app, &[one, two, home.clone()], |ids| {
            crate::app::app_tests::left_on_all_inboxes(&ids[0])
        });
    nimbra.read_with(cx, |n, _| {
        let db = n.db_of(&ids[2]).expect("the home account's kept mail");
        db.flush(std::time::Instant::now() + Duration::from_secs(3));
    });
    // Without Spaces, every account's: the home account's thread too.
    search(cx, "Subject");
    let mut found = hits(&nimbra, cx);
    found.sort();
    assert_eq!(found, ["h1", "w1", "w2"]);
    cx.simulate_keystrokes("escape");
    cx.run_until_parked();
    // The two work accounts in a Space of their own, shown; the home one in Home.
    nimbra.update(cx, |n, cx| {
        let work = n.settings.add_space("Home", "Work", None, None);
        n.set_account_space(&ids[0], &work, cx);
        n.set_account_space(&ids[1], &work, cx);
        assert_eq!(n.settings.active_space_id(), work);
        n.select_mailbox(View::ALL_INBOXES, cx);
    });
    wait(cx, Duration::from_secs(1));
    // Only the kept mail could still find it: its server is out of reach.
    home.offline
        .store(true, std::sync::atomic::Ordering::SeqCst);
    search(cx, "Subject");
    let mut found = hits(&nimbra, cx);
    found.sort();
    assert_eq!(found, ["w1", "w2"], "never Home's thread");
}

#[test]
fn with_conversations_off_the_panel_finds_kept_messages_older_than_the_list() {
    let now = chrono::Utc::now().timestamp_millis();
    let fake = Fake::new("me@work.example");
    // Older than a page of the inbox, so not in the list or in memory: only the mail
    // kept on this Mac has it.
    fake.add_message("zoo", "zebra", &["INBOX"], now - 100_000);
    for n in 0..listing::PAGE + 5 {
        fake.add_message(
            &format!("t{n}"),
            &format!("m{n}"),
            &["INBOX"],
            now - n as i64 * 1_000,
        );
    }
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[fake]);
    nimbra.update(cx, |nimbra, cx| nimbra.set_conversations(false, cx));
    wait(cx, Duration::from_secs(2));
    let zebra = nimbra_core::mail::message_row_id("zoo", "zebra");
    let shown = nimbra.read_with(cx, |n, _| {
        n.mails.iter().any(|m| m.id.as_ref() == Some(&zebra))
    });
    assert!(!shown, "the message is past the first page");
    // A word only in its text: the servers' search (by subject) does not find it, as a slow
    // server has found nothing yet.
    search(cx, "zebra");
    assert_eq!(hits(&nimbra, cx), [zebra.as_str()]);
}

/// An account whose inbox has `w1`, from the last few seconds (kept on this computer), and
/// the search `sender`: the kept mail finds it (its sender is "Sender w1", and the kept
/// mail finds any case, and words starting so), the server's search (by subject, as
/// Gmail's whole words differ from the kept mail's prefixes) does not.
fn found_only_here() -> Arc<Fake> {
    let now = chrono::Utc::now().timestamp_millis();
    let fake = Fake::new("me@work.example");
    fake.add(Fake::thread("w1", &["INBOX"], now - 1_000));
    fake
}

fn kept_finds(nimbra: &Entity<Nimbra>, cx: &mut VisualTestContext, words: &str) -> usize {
    nimbra.read_with(cx, |n, _| {
        let db = n.db_of(&n.account_id).expect("the kept mail");
        db.flush(std::time::Instant::now() + Duration::from_secs(3));
        let query = read_query(words).expect("a query");
        db.search(&query, 10, |_| None).expect("searched").len()
    })
}

/// Issue 1187: a result opened from the panel, then "No results" a second later.
#[test]
fn a_result_found_on_this_mac_stays_listed_after_opening_it() {
    // Each seed orders the tasks its own way: the kept mail's answer before the server's
    // (as with Gmail, slower than this Mac) in some.
    for seed in 0..10 {
        opened_from_the_panel(seed);
    }
}

fn opened_from_the_panel(seed: u64) {
    eprintln!("seed {seed}");
    let mut app = gpui::TestAppContext::build(gpui::TestDispatcher::new(seed), None);
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[found_only_here()]);
    assert_eq!(kept_finds(&nimbra, cx, "sender"), 1);
    search(cx, "sender");
    assert_eq!(hits(&nimbra, cx), ["w1"]);
    // Past "See all results", the first result.
    cx.simulate_keystrokes("down enter");
    wait(cx, Duration::from_secs(2));
    assert_eq!(
        rows(&nimbra, cx),
        ["w1"],
        "the result opened is still listed"
    );
    assert_eq!(open_thread(&nimbra, cx).as_deref(), Some("w1"));
}

/// The same with "See all results": the kept mail's hits, then the server's empty answer.
#[test]
fn results_found_on_this_mac_stay_listed_when_the_server_finds_none() {
    let mut app = gpui::TestAppContext::single();
    let (_one, _, nimbra, cx) = launched_with(&mut app, &[found_only_here()]);
    assert_eq!(kept_finds(&nimbra, cx, "sender"), 1);
    search(cx, "sender");
    cx.simulate_keystrokes("enter");
    wait(cx, Duration::from_secs(2));
    assert_eq!(
        rows(&nimbra, cx),
        ["w1"],
        "what this Mac found stays listed"
    );
}
