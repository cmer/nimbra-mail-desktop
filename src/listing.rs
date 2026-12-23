//! A mailbox's list is replaced on every refresh, so a position in it means nothing
//! afterwards. This works out where everything kept by position (the open thread, the picked
//! rows, the undo history) is in the new list.

use std::collections::{HashMap, HashSet};
use std::hash::Hash;

/// The new list, and where the old one's rows are in it.
pub struct Relisted<T> {
    pub list: Vec<T>,
    /// For each old row, its row now.
    pub moved: Vec<Option<usize>>,
    /// Positions in the history of cleared threads that are back: someone wrote since.
    pub back: Vec<usize>,
}

/// A thread cleared here (archived, trashed) is gone from Gmail's next listing. It stays in
/// the list, hidden, where it was, so that Undo still has it and undoes that one, not the
/// action before it. With a newer message it is not cleared any more.
/// `key` is a thread's id, and its account when that is not the one shown.
pub fn relist<T: Clone>(
    old: &[T],
    fresh: Vec<T>,
    history: &[usize],
    key: impl for<'a> Fn(&'a T) -> (&'a str, Option<&'a str>),
    at: impl Fn(&T) -> i64,
) -> Relisted<T> {
    let mut back = Vec::new();
    let mut absent = Vec::new();
    if !history.is_empty() {
        let mut listed = HashMap::with_capacity(fresh.len());
        for thread in &fresh {
            listed.entry(key(thread)).or_insert_with(|| at(thread));
        }
        for (position, &row) in history.iter().enumerate() {
            let Some(thread) = old.get(row) else { continue };
            match listed.get(&key(thread)) {
                Some(&newest) if newest > at(thread) => back.push(position),
                Some(_) => {}
                None => absent.push(row),
            }
        }
    }
    absent.sort_unstable();
    absent.dedup();
    let list = put_back(old, fresh, &absent);
    let mut rows = HashMap::with_capacity(list.len());
    for (row, thread) in list.iter().enumerate() {
        rows.entry(key(thread)).or_insert(row);
    }
    let moved = old.iter().map(|t| rows.get(&key(t)).copied()).collect();
    Relisted { list, moved, back }
}

/// `fresh` with the `absent` rows of `old` (ascending) each at the position it had, or at
/// the end when the list is shorter now. In one pass: a list of thousands of rows would
/// move once for each row put back, at every check.
fn put_back<T: Clone>(old: &[T], fresh: Vec<T>, absent: &[usize]) -> Vec<T> {
    if absent.is_empty() {
        return fresh;
    }
    let mut list = Vec::with_capacity(fresh.len() + absent.len());
    let mut fresh = fresh.into_iter();
    for &row in absent {
        list.extend(fresh.by_ref().take(row.saturating_sub(list.len())));
        list.push(old[row].clone());
    }
    list.extend(fresh);
    list
}

/// Puts rows that came late (an account that answered a search after the others) into
/// `list`, newest first, each just after the last row as new as it (so a row kept at the top
/// out of date order stays there). Rows already listed (by `key`) are left out, and the
/// rows there keep their order.
pub fn insert_by_date<T, K: Hash + Eq>(
    list: &mut Vec<T>,
    late: Vec<T>,
    key: impl Fn(&T) -> K,
    at: impl Fn(&T) -> i64,
) {
    let mut listed: HashSet<K> = list.iter().map(&key).collect();
    for row in late {
        if !listed.insert(key(&row)) {
            continue;
        }
        let when = at(&row);
        let place = list
            .iter()
            .rposition(|r| at(r) >= when)
            .map_or(0, |k| k + 1);
        list.insert(place, row);
    }
}

/// Takes one entry out of the undo history, and out of the batch it was cleared in.
/// `groups` are the batches' sizes, the last one ending where the history does.
pub fn forget(history: &mut Vec<usize>, groups: &mut Vec<usize>, position: usize) {
    if position >= history.len() {
        return;
    }
    let mut end = history.len();
    for group in (0..groups.len()).rev() {
        let start = end.saturating_sub(groups[group]);
        if position >= start {
            groups[group] = groups[group].saturating_sub(1);
            if groups[group] == 0 {
                groups.remove(group);
            }
            break;
        }
        end = start;
    }
    history.remove(position);
}

/// An account's answer that came late (`insert_by_date`), in place of its rows from before
/// (`replaced`): those are taken out first, so what it answers now is what shows, a thread
/// gone since included.
pub fn replace_late<T, K: Hash + Eq>(
    list: &mut Vec<T>,
    late: Vec<T>,
    replaced: impl Fn(&T) -> bool,
    key: impl Fn(&T) -> K,
    at: impl Fn(&T) -> i64,
) {
    list.retain(|row| !replaced(row));
    insert_by_date(list, late, key, at);
}

/// A search's answer from the servers (`answer`), with what the kept mail on this computer
/// found for it (`here`) put in at its dates, never in its place: the kept mail matches any
/// case and accent, and words by their start, where Gmail matches whole words only, so it
/// finds what a server may not. A thread both found is listed once, as the server has it.
/// While an account's answer goes on (`more`, a next page), only its kept hits as new as
/// its oldest row there go in, so the next page neither repeats one nor leaves a gap.
pub fn with_found_here<T, K: Hash + Eq, A: Hash + Eq>(
    answer: &mut Vec<T>,
    here: Vec<T>,
    account: impl Fn(&T) -> A,
    more: impl Fn(&A) -> bool,
    key: impl Fn(&T) -> K,
    at: impl Fn(&T) -> i64,
) {
    let mut oldest: HashMap<A, i64> = HashMap::new();
    for row in answer.iter() {
        let when = at(row);
        oldest
            .entry(account(row))
            .and_modify(|old| *old = (*old).min(when))
            .or_insert(when);
    }
    let here: Vec<T> = here
        .into_iter()
        .filter(|row| {
            let of = account(row);
            // An account with more to come and nothing on this page: its next page has them.
            !more(&of) || oldest.get(&of).is_some_and(|&floor| at(row) >= floor)
        })
        .collect();
    insert_by_date(answer, here, key, at);
}

/// Every account's mailbox going on screen with the answers in so far (`fetch_every`):
/// whether an account's rows already on screen stay there. Outside a search they are the
/// mailbox as it was listed before, kept while the account is still to answer (`answered`)
/// and the listing is not over (`done`), and for good when it could not be checked
/// (`failed`: an error, or out of time), as mail apps keep the last list they had rather
/// than show an empty one. In a search they are the hits the mail on this Mac found for it
/// (`search_kept_first`): they stay until the account's server has answered with its own
/// (`heard`), also once it failed or ran out of time, so a slow server never takes away
/// what is already found; once it has, they go in with its answer (`with_found_here`).
pub fn earlier_rows_stay(
    search: bool,
    done: bool,
    answered: bool,
    heard: bool,
    failed: bool,
) -> bool {
    if search {
        !heard
    } else {
        failed || (!done && !answered)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    type Row = (&'static str, i64);

    fn relisted(old: &[Row], fresh: &[Row], history: &[usize]) -> Relisted<Row> {
        relist(old, fresh.to_vec(), history, |r| (r.0, None), |r| r.1)
    }

    const OLD: [Row; 4] = [("a", 4), ("b", 3), ("c", 2), ("d", 1)];

    #[test]
    fn new_mail_moves_every_row_down_one() {
        let now = relisted(
            &OLD,
            &[("n", 9), ("a", 4), ("b", 3), ("c", 2), ("d", 1)],
            &[],
        );
        assert_eq!(now.moved, [Some(1), Some(2), Some(3), Some(4)]);
    }

    #[test]
    fn a_thread_that_is_gone_is_nowhere_not_its_neighbour() {
        let now = relisted(&OLD, &[("a", 4), ("c", 2), ("d", 1)], &[]);
        assert_eq!(now.moved, [Some(0), None, Some(1), Some(2)]);
    }

    #[test]
    fn cleared_threads_stay_for_undo_in_their_order() {
        // c was cleared, then a; neither is listed any more.
        let now = relisted(&OLD, &[("b", 3), ("d", 1)], &[2, 0]);
        assert_eq!(now.list, OLD);
        assert_eq!(now.moved, [Some(0), Some(1), Some(2), Some(3)]);
        assert!(now.back.is_empty());
    }

    #[test]
    fn rows_put_back_land_where_inserting_them_one_by_one_put_them() {
        let old: Vec<usize> = (0..12).collect();
        for picked in 0..1usize << old.len() {
            let absent: Vec<usize> = (0..old.len()).filter(|i| picked >> i & 1 == 1).collect();
            for listed in [0, 3, 12] {
                let fresh: Vec<usize> = (100..100 + listed).collect();
                let mut one_by_one = fresh.clone();
                for &row in &absent {
                    one_by_one.insert(row.min(one_by_one.len()), old[row]);
                }
                assert_eq!(put_back(&old, fresh, &absent), one_by_one, "{absent:?}");
            }
        }
    }

    #[test]
    fn a_newer_message_brings_a_cleared_thread_back() {
        let now = relisted(&OLD, &[("c", 9), ("a", 4), ("b", 3), ("d", 1)], &[0, 2]);
        assert_eq!(now.back, [1]);
        assert_eq!(now.moved[2], Some(0));
    }

    fn inserted(list: &[Row], late: &[Row]) -> Vec<Row> {
        let mut list = list.to_vec();
        insert_by_date(&mut list, late.to_vec(), |r| r.0, |r| r.1);
        list
    }

    /// Rows of one account, `(thread, date)`; the server's answer has `more` or not.
    fn with_here(answer: &[Row], here: &[Row], more: bool) -> Vec<Row> {
        let mut list = answer.to_vec();
        with_found_here(&mut list, here.to_vec(), |_| (), |_| more, |r| r.0, |r| r.1);
        list
    }

    #[test]
    fn what_this_computer_found_stays_beside_the_servers_answer() {
        // The server found none: the kept mail's hits stay.
        assert_eq!(
            with_here(&[], &[("w", 5), ("v", 2)], false),
            [("w", 5), ("v", 2)]
        );
        // A thread both found is listed once, as the server has it; the others at their dates.
        assert_eq!(
            with_here(
                &[("a", 6), ("b", 3)],
                &[("b", 1), ("w", 5), ("v", 2)],
                false
            ),
            [("a", 6), ("w", 5), ("b", 3), ("v", 2)]
        );
    }

    #[test]
    fn with_a_next_page_only_hits_as_new_as_its_last_row_go_in() {
        assert_eq!(
            with_here(&[("a", 6), ("b", 3)], &[("w", 5), ("e", 3), ("v", 2)], true),
            [("a", 6), ("w", 5), ("b", 3), ("e", 3)]
        );
        // Nothing on this page: the next has them.
        assert!(with_here(&[], &[("w", 5)], true).is_empty());
    }

    #[test]
    fn each_accounts_next_page_cuts_only_its_own_hits() {
        // (thread, date) of account 1 or 2; only account 1 has a next page.
        type Of = (&'static str, i64, u8);
        let mut list: Vec<Of> = vec![("a", 6, 1), ("b", 4, 2), ("c", 3, 1)];
        let here: Vec<Of> = vec![("w", 5, 1), ("v", 2, 1), ("u", 1, 2), ("a", 6, 2)];
        with_found_here(
            &mut list,
            here,
            |r| r.2,
            |a| *a == 1,
            |r| (r.0, r.2),
            |r| r.1,
        );
        // Account 1's `v` is older than its last row (`c`); account 2 has all its hits.
        assert_eq!(
            list,
            [
                ("a", 6, 1),
                ("a", 6, 2),
                ("w", 5, 1),
                ("b", 4, 2),
                ("c", 3, 1),
                ("u", 1, 2)
            ]
        );
    }

    #[test]
    fn late_rows_go_in_at_their_dates() {
        let late = [("n", 9), ("m", 3), ("z", 0)];
        assert_eq!(
            inserted(&OLD, &late),
            [
                ("n", 9),
                ("a", 4),
                ("b", 3),
                ("m", 3),
                ("c", 2),
                ("d", 1),
                ("z", 0)
            ]
        );
        assert_eq!(inserted(&[], &[("b", 3), ("a", 4)]), [("a", 4), ("b", 3)]);
    }

    #[test]
    fn a_late_row_already_listed_is_left_out_and_the_list_keeps_its_order() {
        // Kept at the top though older (a result opened from the search panel).
        let list = [("x", 1), ("a", 4), ("b", 3)];
        assert_eq!(
            inserted(&list, &[("x", 1), ("a", 5), ("c", 2), ("c", 2)]),
            [("x", 1), ("a", 4), ("b", 3), ("c", 2)]
        );
    }

    #[test]
    fn forgetting_keeps_the_batches_in_step() {
        let (mut history, mut groups) = (vec![5, 6, 7, 8], vec![1, 3]);
        forget(&mut history, &mut groups, 2);
        assert_eq!((&history[..], &groups[..]), (&[5, 6, 8][..], &[1, 2][..]));
        forget(&mut history, &mut groups, 0);
        assert_eq!((&history[..], &groups[..]), (&[6, 8][..], &[2][..]));
    }

    /// (thread, date, account)
    type Kept = (&'static str, i64, &'static str);

    fn late(list: &[Kept], late: &[Kept], replaced: &[&str]) -> Vec<Kept> {
        let mut list = list.to_vec();
        replace_late(
            &mut list,
            late.to_vec(),
            |r| replaced.contains(&r.2),
            |r| (r.0, r.2),
            |r| r.1,
        );
        list
    }

    #[test]
    fn a_late_account_replaces_its_rows_from_before() {
        // "slow" had a and c on screen; it answers with c (read since) and a new e.
        let shown = [("a", 5, "slow"), ("b", 4, "fast"), ("c", 2, "slow")];
        let now = late(&shown, &[("e", 6, "slow"), ("c", 2, "slow")], &["slow"]);
        assert_eq!(now, [("e", 6, "slow"), ("b", 4, "fast"), ("c", 2, "slow")]);
    }

    #[test]
    fn rows_of_accounts_not_replaced_stay() {
        let shown = [("a", 5, "slow"), ("b", 4, "fast")];
        let now = late(&shown, &[("s", 3, "search")], &[]);
        assert_eq!(
            now,
            [("a", 5, "slow"), ("b", 4, "fast"), ("s", 3, "search")]
        );
    }

    #[test]
    fn which_earlier_rows_stay_as_every_account_answers() {
        // (search, done, answered, heard, failed) => stays
        let cases = [
            // Another mailbox: the rows from before wait for their account.
            ((false, false, false, false, false), true),
            ((false, false, true, false, false), false),
            ((false, true, false, false, false), false),
            ((false, true, true, false, false), false),
            // It could not be checked: its rows stay, whenever it failed and once all
            // have answered, so a busy computer never shows an empty inbox.
            ((false, false, true, false, true), true),
            ((false, true, true, false, true), true),
            ((false, true, false, false, true), true),
            // A search: the kept mail's hits wait for their account's server.
            ((true, false, false, false, false), true),
            ((true, false, true, true, false), false),
            // It failed or ran out of time: what this Mac found stays.
            ((true, false, true, false, true), true),
            ((true, true, true, false, true), true),
            ((true, true, true, true, false), false),
        ];
        for ((search, done, answered, heard, failed), stays) in cases {
            assert_eq!(
                earlier_rows_stay(search, done, answered, heard, failed),
                stays,
                "search {search}, done {done}, answered {answered}, heard {heard}, failed {failed}"
            );
        }
    }
}
