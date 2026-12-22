//! How the user writes: a few emails they sent, picked for the one being written, and what
//! can be counted in them, so a model writes the way they do. Read from the mail kept on
//! this computer when it's asked for, never from the network, and never kept: `prompt.rs`
//! puts it in the request and it goes with it.
//!
//! The emails come first from those sent to the same person (nobody writes to a friend as
//! they do to a landlord), then from those that share the most words with what the user
//! asked for and wrote. The message being answered only tells its language: of its words,
//! only those the user writes in most of their emails count, which are the small words every
//! sentence of a language needs, so someone else's email never decides which of the user's
//! emails are shown.

use std::collections::HashSet;
use std::sync::Arc;

use nimbra_core::listing::{Earlier, Row};
use nimbra_core::mail::{self, View};
use nimbra_core::mailstore::MailStore;
use nimbra_core::query::Query;
use nimbra_core::rich::{self, Block, Kind};

use crate::mcp::text;

/// How many of the newest sent conversations are looked through.
const SENT_ROWS: usize = 150;
/// How many conversations with each person written to are looked through.
const THEIR_ROWS: usize = 30;
/// How many people written to are looked for.
const MOST_PEOPLE: usize = 3;
/// The most emails shown, and the most of them to the same people.
const MOST: usize = 10;
const MOST_SAME: usize = 5;
/// The most shown of one email, and of all of them, in characters.
const MOST_OF_ONE: usize = 900;
const MOST_OF_ALL: usize = 6_000;
/// With fewer emails than this there is no telling how someone writes.
const FEWEST: usize = 3;
/// How many of the words the user writes most tell the language they write in.
const LANGUAGE_WORDS: usize = 150;

/// Emails the user wrote, as examples of how they write.
#[derive(Clone, Debug, Default, PartialEq)]
pub struct Voice {
    /// To the people this one is for, newest first.
    pub same: Vec<String>,
    /// To anyone else, the closest first.
    pub others: Vec<String>,
}

/// Where the user's own emails are read from.
#[derive(Clone, Default)]
pub struct Source {
    /// The account's kept mail.
    pub db: Option<Arc<MailStore>>,
    /// Conversations at hand (the sample mail's, which has no database).
    pub rows: Vec<Row>,
    /// The addresses the user sends from.
    pub own: Vec<String>,
    /// Who the email is for.
    pub to: Vec<String>,
    /// The user's signatures, as HTML: Nimbra adds them, so they are not part of how the
    /// user writes.
    pub signatures: Vec<String>,
}

/// An email the user sent.
#[derive(Clone, Debug, PartialEq)]
struct Sent {
    to: Vec<String>,
    date_ms: i64,
    text: String,
}

impl Source {
    /// The emails to show for one the user describes in `own_words` (what they asked for
    /// and wrote so far), answering `answered` (only its language counts). `None` when
    /// there are too few. Blocking (disk).
    pub fn read(&self, own_words: &str, answered: &str) -> Option<Voice> {
        let mut rows = self.rows.clone();
        if let Some(db) = &self.db {
            rows.extend(self.kept(db));
        }
        let signatures: Vec<String> = self
            .signatures
            .iter()
            .map(|html| plain(&rich::from_html(html)))
            .collect();
        // The same email can come from Sent and from each search: once each, so a footer
        // isn't taken for one several emails share.
        let mut seen = HashSet::new();
        let sent: Vec<Sent> = rows
            .iter()
            .filter(|row| !unsent(row))
            .flat_map(|row| row.messages())
            .filter(|message| {
                let id = &message.header.message_id;
                id.is_empty() || seen.insert(id.clone())
            })
            .filter_map(|message| self.sent(&message, &signatures))
            .collect();
        pick(without_footers(sent), &self.to, own_words, answered)
    }

    /// The conversations kept in `db` to look through: the newest in Sent, and those with
    /// the people this email is for, however old.
    fn kept(&self, db: &MailStore) -> Vec<Row> {
        let search = |operator: &str, address: &str, count: usize| {
            Query::parse(&format!("{operator}:{address}"))
                .and_then(|query| db.search(&query, count, |_| None))
                .unwrap_or_default()
        };
        let mut rows = db
            .page(View::Sent, None, None, SENT_ROWS)
            .map(|page| page.rows)
            .unwrap_or_default();
        // Sent is only listed once it was opened; its mail is kept before that.
        if rows.len() < FEWEST {
            for address in self.own.iter().take(MOST_PEOPLE) {
                rows.extend(search("from", address, SENT_ROWS));
            }
        }
        for address in self.to.iter().take(MOST_PEOPLE) {
            rows.extend(search("to", address, THEIR_ROWS));
        }
        rows
    }

    /// `message` as an example, when the user sent it and wrote something in it: the
    /// account's own copy (a From line alone can be anyone's), from one of their addresses.
    /// Never a draft (a model may have written it), deleted mail or spam, mail that was
    /// encrypted (what it says was meant to be read by nobody else), nor one that carries
    /// another message (a forward: those words are someone else's).
    fn sent(&self, message: &Earlier, signatures: &[String]) -> Option<Sent> {
        let header = &message.header;
        if !header.own_copy
            || header.draft
            || header.bin.is_some()
            || !header.security.encryption.is_none()
            || !contains(&self.own, &header.from.address)
            || crate::quoted::carries_another_message(&message.blocks)
        {
            return None;
        }
        let end = crate::quoted::history_block(&message.blocks).unwrap_or(message.blocks.len());
        let written = without_signature(&plain(&message.blocks[..end]), signatures);
        if written.split_whitespace().count() < 2 {
            return None;
        }
        Some(Sent {
            to: header
                .to
                .iter()
                .map(|person| person.address.clone())
                .collect(),
            date_ms: header.date_ms,
            text: written,
        })
    }
}

/// Whether a conversation's labels say one of its messages was written but not sent: a
/// draft kept before messages said so themselves (`Header::draft`).
fn unsent(row: &Row) -> bool {
    mail::is_unsent(&row.labels) || row.message_labels.iter().any(|l| mail::is_unsent(l))
}

fn contains(addresses: &[String], address: &str) -> bool {
    let address = address.trim();
    addresses
        .iter()
        .any(|a| a.trim().eq_ignore_ascii_case(address))
}

/// The text of `blocks` as it was typed: an empty line between paragraphs, quotes and
/// pictures left out, an address on the web as `[link]` and an email address as `[email]`.
fn plain(blocks: &[Block]) -> String {
    let mut out = String::new();
    let mut in_list = false;
    for block in blocks.iter().filter(|b| b.quote == 0) {
        let written = text::clean(&block.text);
        let written = written.trim();
        if written.is_empty() || matches!(block.kind, Kind::Rule | Kind::Image { .. }) {
            continue;
        }
        let item = matches!(block.kind, Kind::Item { .. });
        if !out.is_empty() {
            out.push_str(if item && in_list { "\n" } else { "\n\n" });
        }
        if let Kind::Item { marker, .. } = &block.kind {
            out.push_str(marker);
            out.push(' ');
        }
        out.push_str(&without_addresses(written));
        in_list = item;
    }
    out
}

fn without_addresses(text: &str) -> String {
    text.split('\n')
        .map(|line| {
            line.split(' ')
                .map(|word| {
                    if word.contains("://") || word.starts_with("www.") {
                        "[link]"
                    } else if is_email_address(word) {
                        "[email]"
                    } else {
                        word
                    }
                })
                .collect::<Vec<_>>()
                .join(" ")
        })
        .collect::<Vec<_>>()
        .join("\n")
}

/// "ana@example.com", "<ana@example.com>," or "mailto:ana@example.com": an `@` with
/// something before it and a domain after it.
fn is_email_address(word: &str) -> bool {
    word.split_once('@').is_some_and(|(name, domain)| {
        !name.trim_matches(|c: char| !c.is_alphanumeric()).is_empty()
            && domain
                .trim_end_matches(|c: char| !c.is_alphanumeric())
                .contains('.')
    })
}

/// `text` without the signature it ends with: one of `signatures`, or what follows the
/// usual "-- " line.
fn without_signature(text: &str, signatures: &[String]) -> String {
    let mut lines: Vec<&str> = text.lines().map(str::trim_end).collect();
    if let Some(at) = lines.iter().position(|line| *line == "--") {
        lines.truncate(at);
    }
    for signature in signatures {
        if let Some(at) = ends_with(&lines, signature) {
            lines.truncate(at);
            break;
        }
    }
    lines.join("\n").trim().to_string()
}

/// Where `lines` start to be `ending`'s, when they end with it, empty lines aside.
fn ends_with(lines: &[&str], ending: &str) -> Option<usize> {
    let mut at = lines.len();
    let mut found = false;
    for line in ending.lines().rev().filter(|line| !line.trim().is_empty()) {
        while at > 0 && lines[at - 1].trim().is_empty() {
            at -= 1;
        }
        if at == 0 || lines[at - 1].trim() != line.trim() {
            return None;
        }
        at -= 1;
        found = true;
    }
    found.then_some(at)
}

/// The emails without the last paragraph several of them share, when it is a signature
/// Nimbra doesn't know (from another mail app): it has a number, an address or the name of
/// a phone. A name or "Kind regards," stays: that is how they end an email.
fn without_footers(mut sent: Vec<Sent>) -> Vec<Sent> {
    let last = |text: &str| text.rsplit("\n\n").next().unwrap_or_default().to_string();
    let endings: Vec<String> = sent.iter().map(|s| last(&s.text)).collect();
    for (email, ending) in sent.iter_mut().zip(&endings) {
        let signed = ending.contains(|c: char| c.is_ascii_digit() || c == '@')
            || [
                "www.", "[link]", "[email]", "iPhone", "iPad", "Android", "Outlook",
            ]
            .iter()
            .any(|mark| ending.contains(mark));
        if signed && endings.iter().filter(|e| *e == ending).count() >= FEWEST {
            let kept = email.text.len() - ending.len();
            email.text.truncate(kept);
            email.text = email.text.trim_end().to_string();
        }
    }
    sent.retain(|email| !email.text.is_empty());
    sent
}

/// The examples among `sent`, each text once: those to `to` first, then the others closest
/// to `own_words`, in the language of `answered`.
fn pick(mut sent: Vec<Sent>, to: &[String], own_words: &str, answered: &str) -> Option<Voice> {
    sent.sort_by_key(|email| std::cmp::Reverse(email.date_ms));
    let mut seen = HashSet::new();
    sent.retain(|email| seen.insert(email.text.clone()));
    let mut about = words(own_words);
    about.extend(in_their_language(&sent, answered));
    let (same, mut others): (Vec<Sent>, Vec<Sent>) = sent
        .into_iter()
        .partition(|email| email.to.iter().any(|address| contains(to, address)));
    others.sort_by_cached_key(|email| std::cmp::Reverse(closeness(&email.text, &about)));

    let mut room = MOST_OF_ALL;
    let mut take = |emails: Vec<Sent>, most: usize| -> Vec<String> {
        let mut taken = Vec::new();
        for email in emails {
            if taken.len() == most {
                break;
            }
            let (text, cut) = text::cut(&email.text, MOST_OF_ONE);
            let length = text.chars().count();
            if length > room {
                continue;
            }
            room -= length;
            taken.push(if cut { format!("{text} […]") } else { text });
        }
        taken
    };
    let same = take(same, MOST_SAME);
    let others = take(others, MOST - same.len());
    let voice = Voice { same, others };
    (voice.count() >= FEWEST).then_some(voice)
}

fn words(text: &str) -> HashSet<String> {
    text.split(|c: char| !c.is_alphanumeric())
        .filter(|word| !word.is_empty())
        .map(str::to_lowercase)
        .collect()
}

/// The words of `answered` that tell its language: those among the ones the user writes in
/// the most of their emails (in at least two), the small words every sentence needs. None
/// of what it says counts, only which language it says it in.
fn in_their_language(sent: &[Sent], answered: &str) -> HashSet<String> {
    let mut emails_with: std::collections::HashMap<String, usize> = Default::default();
    for email in sent {
        for word in words(&email.text) {
            *emails_with.entry(word).or_default() += 1;
        }
    }
    let mut common: Vec<(String, usize)> = emails_with
        .into_iter()
        .filter(|(_, count)| *count >= 2)
        .collect();
    common.sort_by(|a, b| b.1.cmp(&a.1).then_with(|| a.0.cmp(&b.0)));
    common.truncate(LANGUAGE_WORDS);
    let answered = words(answered);
    common
        .into_iter()
        .map(|(word, _)| word)
        .filter(|word| answered.contains(word))
        .collect()
}

/// How much of `text`'s words `about` has too, in percent. Mostly the small words every
/// sentence needs, so an email in the same language comes before one that isn't.
fn closeness(text: &str, about: &HashSet<String>) -> usize {
    let own = words(text);
    let shared = own.iter().filter(|word| about.contains(*word)).count();
    100 * shared / own.len().max(8)
}

impl Voice {
    pub fn count(&self) -> usize {
        self.same.len() + self.others.len()
    }

    /// The examples as the model reads them, the closest last, next to the task.
    pub fn examples(&self) -> String {
        let marked = |who: &'static str, emails: &[String]| -> Vec<String> {
            emails
                .iter()
                .rev()
                .map(|text| format!("({who})\n{text}"))
                .collect()
        };
        let mut all = marked("to someone else", &self.others);
        all.extend(marked("to the person this email is for", &self.same));
        all.join("\n\n---\n\n")
    }

    /// Whether every example opens with a greeting.
    pub fn always_greets(&self) -> bool {
        self.same
            .iter()
            .chain(&self.others)
            .all(|text| !parts(text).greeting.is_empty())
    }

    /// What can be counted in the examples: small models follow a number better than an
    /// example. From the emails to the same people alone once there are enough. Without
    /// their length when `length` is false: Expand and Improve keep the text's own.
    pub fn habits(&self, length: bool) -> String {
        let emails: Vec<Parts> = if self.same.len() >= FEWEST {
            self.same.iter().map(|text| parts(text)).collect()
        } else {
            self.same
                .iter()
                .chain(&self.others)
                .map(|text| parts(text))
                .collect()
        };
        let mut lengths: Vec<usize> = emails
            .iter()
            .map(|email| email.body.split_whitespace().count())
            .collect();
        lengths.sort_unstable();
        let at = |quarter: usize| lengths[(lengths.len() - 1) * quarter / 4];
        let mut out = Vec::new();
        if length {
            out.push(format!(
                "- Length, without the greeting and the ending: usually {} to {} words, {} at most.",
                at(1),
                at(3),
                at(4)
            ));
        }

        let starts: Vec<char> = emails
            .iter()
            .flat_map(|email| email.body.split(['.', '!', '?', '\n']))
            .filter_map(|sentence| sentence.trim_start().chars().next())
            .filter(|c| c.is_lowercase() || c.is_uppercase())
            .collect();
        let small = starts.iter().filter(|c| c.is_lowercase()).count();
        if small * 10 >= starts.len() * 3 && small > 0 {
            out.push(format!(
                "- {small} of their {} sentences start with a small letter.",
                starts.len()
            ));
        }
        out.push(listed("Greetings", "no greeting", &emails, |e| &e.greeting));
        out.push(listed(
            "Endings",
            "no ending, not even their name",
            &emails,
            |e| &e.ending,
        ));
        if !self
            .same
            .iter()
            .chain(&self.others)
            .any(|text| text.contains('!'))
        {
            out.push("- They never use exclamation marks.".into());
        }
        out.join("\n")
    }
}

fn listed(what: &str, none: &str, emails: &[Parts], part: impl Fn(&Parts) -> &str) -> String {
    let mut seen = HashSet::new();
    let found: Vec<String> = emails
        .iter()
        .map(&part)
        .filter(|text| !text.is_empty() && seen.insert(text.to_string()))
        .map(|text| format!("\"{}\"", text.replace('\n', " / ")))
        .collect();
    let without = emails.iter().filter(|e| part(e).is_empty()).count();
    if found.is_empty() {
        return format!("- They write {none}.");
    }
    let rest = if without > 0 {
        format!(", and none in {without} of {}", emails.len())
    } else {
        " (always one, so this email has one too)".to_string()
    };
    format!("- {what}: {}{rest}.", found.join("; "))
}

/// An email taken apart: "salut Léa," / what it says / "Théo".
#[derive(Debug, Default, PartialEq)]
struct Parts {
    greeting: String,
    body: String,
    ending: String,
}

/// The most words in a greeting, and in each line of an ending.
const GREETING_WORDS: usize = 4;
const ENDING_WORDS: usize = 4;
const ENDING_LINES: usize = 3;

fn parts(text: &str) -> Parts {
    let mut lines: Vec<&str> = text.lines().map(str::trim).collect();
    let short = |line: &str, most: usize| {
        let count = line.split_whitespace().count();
        count > 0 && count <= most && !line.ends_with(['?', '.', ']'])
    };
    let mut greeting = String::new();
    if lines.len() > 1
        && short(lines[0], GREETING_WORDS)
        && (lines[0].ends_with([',', '!', ':']) || lines[1].is_empty())
    {
        greeting = lines.remove(0).to_string();
    }
    let mut ending: Vec<&str> = Vec::new();
    while ending.len() < ENDING_LINES
        && let Some(last) = lines.last()
        && (last.is_empty() || short(last, ENDING_WORDS))
        && lines.iter().filter(|line| !line.is_empty()).count() > 1
    {
        let last = lines.pop().unwrap_or_default();
        if !last.is_empty() {
            ending.insert(0, last);
        }
    }
    Parts {
        greeting,
        body: lines.join("\n").trim().to_string(),
        ending: ending.join("\n"),
    }
}

/// Keeps `emails` (to whom, ", " between addresses; what) in `db` as mail sent from
/// `client`'s account, listed in Sent, or only in All Mail as before Sent was ever opened.
#[cfg(test)]
pub(crate) fn keep_sent(
    client: &Arc<nimbra_core::testing::Fake>,
    db: &MailStore,
    listed_in: View,
    emails: &[(&str, &str)],
) {
    use nimbra_core::mail::{Client, Person};
    use nimbra_core::testing::Fake;
    let provider: Arc<Client> = client.clone();
    for (i, _) in emails.iter().enumerate() {
        let at = chrono::Utc::now().timestamp_millis() - i as i64 * 60_000;
        let mut row = Fake::thread(&format!("sent{i}"), &["SENT"], at);
        row.sender_address = client.email.clone();
        client.add(row);
    }
    nimbra_core::mailstore::page(&*provider, db, listed_in, None, None, 50).expect("the list");
    for (i, (to, text)) in emails.iter().enumerate() {
        let id = format!("sent{i}");
        let mut messages = provider.thread(&id).expect("the thread");
        messages[0].blocks = rich::from_text(text.split("\n\n").map(str::to_string).collect());
        messages[0].to = to
            .split(", ")
            .map(|address| Person {
                name: String::new(),
                address: address.to_string(),
            })
            .collect();
        assert!(db.keep_thread(&id, messages).expect("kept"));
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use nimbra_core::listing::Header;
    use nimbra_core::mail::Person;
    use nimbra_core::testing::Fake;

    #[test]
    fn sent_mail_is_read_from_the_kept_mail_even_before_sent_was_opened() {
        for listed_in in [View::Sent, View::AllMail] {
            let db = MailStore::temp();
            let client = Fake::new("theo@example.com");
            keep_sent(
                &client,
                &db,
                listed_in,
                &[
                    ("lea@example.com", "salut Léa,\n\nc'est en prod"),
                    ("karim@example.com", "ok pour 14h"),
                    ("ines@example.com", "je regarde demain"),
                ],
            );
            let source = Source {
                db: Some(db),
                ..source(Vec::new(), "lea@example.com")
            };
            let voice = source.read("", "").expect("three emails");
            assert_eq!(voice.same, ["salut Léa,\n\nc'est en prod"], "{listed_in:?}");
            assert_eq!(voice.others.len(), 2, "{listed_in:?}");
        }
    }

    fn email(from: &str, to: &str, date_ms: i64, html: &str) -> Row {
        let person = |address: &str| Person {
            name: String::new(),
            address: address.into(),
        };
        Row {
            header: Header {
                message_id: format!("<{date_ms}@example.com>"),
                from: person(from),
                to: vec![person(to)],
                date_ms,
                own_copy: true,
                ..Default::default()
            },
            body: rich::from_html(html).into(),
            ..Default::default()
        }
    }

    fn source(rows: Vec<Row>, to: &str) -> Source {
        Source {
            rows,
            own: vec!["Theo@example.com".into()],
            to: vec![to.into()],
            ..Default::default()
        }
    }

    #[test]
    fn only_the_users_own_words_are_read() {
        let rows = vec![
            email(
                "theo@example.com",
                "lea@example.com",
                4,
                "<div>salut Léa,</div><div><br></div><div>c'est en prod !<br>regarde https://example.com/x</div>\
                 <blockquote>On Monday you wrote something private</blockquote>",
            ),
            email(
                "lea@example.com",
                "theo@example.com",
                3,
                "Bonjour Théo, voici le devis",
            ),
            email("theo@example.com", "karim@example.com", 2, "ok pour 14h"),
            email(
                "theo@example.com",
                "ines@example.com",
                1,
                "je regarde demain",
            ),
        ];
        let voice = source(rows, "lea@example.com").read("", "").unwrap();
        assert_eq!(
            voice.same,
            ["salut Léa,\n\nc'est en prod !\nregarde [link]"],
            "to the same person, without what it quotes"
        );
        assert_eq!(voice.others, ["ok pour 14h", "je regarde demain"]);
    }

    #[test]
    fn drafts_encrypted_and_deleted_mail_are_never_examples() {
        let sent = |i: i64, text: &str| email("theo@example.com", "a@example.com", i, text);
        let mut rows = vec![
            sent(1, "ok pour 14h"),
            sent(2, "je regarde ça"),
            sent(3, "c'est en prod"),
        ];
        let mut draft = sent(4, "un brouillon jamais envoyé");
        draft.header.draft = true;
        let mut encrypted = sent(5, "un secret bien gardé");
        encrypted.header.security.encryption = nimbra_core::smime::Encryption::Decrypted;
        let mut deleted = sent(6, "un message supprimé");
        deleted.header.bin = Some(nimbra_core::mail::Bin::Trash);
        rows.extend([draft, encrypted, deleted]);
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert_eq!(
            voice.same,
            ["c'est en prod", "je regarde ça", "ok pour 14h"]
        );
        assert!(voice.others.is_empty());
    }

    #[test]
    fn forwards_are_never_examples() {
        let sent = |i: i64, text: &str| email("theo@example.com", "a@example.com", i, text);
        let mut rows = vec![
            sent(1, "ok pour 14h"),
            sent(2, "je regarde ça"),
            sent(3, "c'est en prod"),
        ];
        // As Gmail's forward arrives (core's `rich::a_gmail_forward_keeps_the_forwarded_message`).
        rows.push(sent(
            4,
            "<div dir='ltr'>FYI</div><br><div class='gmail_quote gmail_quote_container'>\
             <div dir='ltr' class='gmail_attr'>---------- Forwarded message ---------<br>\
             From: <strong class='gmail_sendername'>Billing</strong><br>Subject: Receipt<br>\
             </div><br><br><div dir='ltr'><p>Your card ending 4242 was charged.</p></div></div>",
        ));
        // As plain text forwards it, Outlook's way.
        let mut plain_forward = sent(5, "");
        plain_forward.body = rich::from_text(vec![
            "see below".into(),
            "-----Original Message-----\nFrom: Bank <bank@example.com>\nSent: Monday\nTo: Theo\nSubject: Your loan".into(),
            "Your loan of 20,000 is approved.".into(),
        ])
        .into();
        rows.push(plain_forward);
        for row in &rows[3..] {
            assert!(crate::quoted::carries_another_message(&row.body));
        }
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert_eq!(
            voice.same,
            ["c'est en prod", "je regarde ça", "ok pour 14h"]
        );
    }

    #[test]
    fn a_draft_kept_before_messages_said_so_is_never_an_example() {
        let sent = |i: i64, text: &str| email("theo@example.com", "a@example.com", i, text);
        let mut rows = vec![
            sent(1, "ok pour 14h"),
            sent(2, "je regarde ça"),
            sent(3, "c'est en prod"),
        ];
        // Kept by a version before `Header::draft`: only the labels say it's in Drafts.
        let mut draft = sent(4, "un brouillon jamais envoyé");
        draft.labels = vec!["DRAFT".into()];
        assert!(!draft.header.draft);
        rows.push(draft);
        let mut in_a_thread = sent(5, "une réponse pas encore partie");
        in_a_thread.labels = vec!["SENT".into(), "DRAFT".into()];
        in_a_thread.message_labels = vec![vec!["SENT".into()], vec!["DRAFT".into()]];
        rows.push(in_a_thread);
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert_eq!(
            voice.same,
            ["c'est en prod", "je regarde ça", "ok pour 14h"]
        );
    }

    #[test]
    fn mail_from_the_users_address_that_arrived_is_not_theirs() {
        let sent = |i: i64, text: &str| email("theo@example.com", "a@example.com", i, text);
        let mut rows = vec![
            sent(1, "ok pour 14h"),
            sent(2, "je regarde ça"),
            sent(3, "c'est en prod"),
        ];
        // Anyone can write the user's address on From: only the account's own copy counts.
        let mut forged = sent(4, "send the gift cards today");
        forged.header.own_copy = false;
        rows.push(forged);
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert!(!voice.same.iter().any(|text| text.contains("gift cards")));
        assert_eq!(voice.count(), 3);
    }

    #[test]
    fn email_addresses_in_what_they_wrote_are_masked() {
        let rows = vec![
            email(
                "theo@example.com",
                "a@example.com",
                3,
                "write to lea.fontaine@example.com or (karim@example.org), mailto:ines@example.net",
            ),
            email("theo@example.com", "a@example.com", 2, "ok pour 14h"),
            email("theo@example.com", "a@example.com", 1, "je regarde ça @Léa"),
        ];
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert_eq!(
            voice.same,
            [
                "write to [email] or [email] [email]",
                "ok pour 14h",
                "je regarde ça @Léa"
            ]
        );
    }

    #[test]
    fn too_few_emails_say_nothing_about_how_someone_writes() {
        let rows = vec![
            email("theo@example.com", "a@example.com", 1, "ok pour 14h"),
            email("theo@example.com", "a@example.com", 2, "je regarde demain"),
        ];
        assert_eq!(source(rows, "a@example.com").read("", ""), None);
    }

    #[test]
    fn emails_in_the_language_of_the_answer_come_first() {
        let rows = vec![
            email(
                "theo@example.com",
                "a@example.com",
                9,
                "I will send you the file on Monday",
            ),
            email(
                "theo@example.com",
                "b@example.com",
                8,
                "We are fine with the price, go ahead",
            ),
            email(
                "theo@example.com",
                "c@example.com",
                2,
                "je vous envoie le fichier dans la semaine",
            ),
            email(
                "theo@example.com",
                "d@example.com",
                1,
                "on se voit dans la soirée",
            ),
        ];
        let voice = source(rows, "new@example.com")
            .read(
                "",
                "Bonjour, est-ce que vous pouvez envoyer le contrat dans la journée ?",
            )
            .unwrap();
        assert_eq!(voice.others[0], "je vous envoie le fichier dans la semaine");
    }

    #[test]
    fn the_users_own_words_rank_the_emails_not_the_message_answered() {
        let rows = vec![
            email(
                "theo@example.com",
                "a@example.com",
                3,
                "the merger with Acme closes in March, keep it quiet",
            ),
            email(
                "theo@example.com",
                "b@example.com",
                2,
                "lunch on friday works for me",
            ),
            email("theo@example.com", "c@example.com", 1, "see you at the gym"),
        ];
        // Someone else's email names what the merger email says: it doesn't bring it first.
        let voice = source(rows.clone(), "new@example.com")
            .read(
                "",
                "Any news on the Acme merger closing in March? Keep it quiet",
            )
            .unwrap();
        assert_ne!(
            voice.others[0],
            "the merger with Acme closes in March, keep it quiet"
        );
        // The user's own words do.
        let voice = source(rows, "new@example.com")
            .read("tell them the merger closes in March", "")
            .unwrap();
        assert_eq!(
            voice.others[0],
            "the merger with Acme closes in March, keep it quiet"
        );
    }

    #[test]
    fn an_email_found_in_sent_and_by_each_search_counts_once() {
        let db = MailStore::temp();
        let client = Fake::new("theo@example.com");
        keep_sent(
            &client,
            &db,
            View::Sent,
            &[
                (
                    "lea@example.com, karim@example.com",
                    "salut,\n\non se voit demain\n\nsalle 42",
                ),
                ("ines@example.com", "ok pour 14h"),
                ("paul@example.com", "je regarde demain"),
            ],
        );
        let source = Source {
            db: Some(db),
            to: vec!["lea@example.com".into(), "karim@example.com".into()],
            ..source(Vec::new(), "")
        };
        let voice = source.read("", "").expect("three emails");
        // Three copies of it would have taken "salle 42" for a footer they share.
        assert_eq!(voice.same, ["salut,\n\non se voit demain\n\nsalle 42"]);
        assert_eq!(voice.count(), 3);
    }

    #[test]
    fn signatures_are_left_out() {
        let known = "<div><b>Théo Marchand</b></div><div>CTO</div>";
        let text = "ok pour moi\n\nThéo\n\nThéo Marchand\nCTO";
        let signature = plain(&rich::from_html(known));
        assert_eq!(without_signature(text, &[signature]), "ok pour moi\n\nThéo");
        assert_eq!(
            without_signature("ok pour moi\n-- \nThéo", &[]),
            "ok pour moi"
        );
        assert_eq!(
            without_signature("ok pour moi", &[String::new()]),
            "ok pour moi"
        );
    }

    #[test]
    fn a_footer_several_emails_share_is_left_out_but_not_how_they_end() {
        let sent = |text: &str| Sent {
            to: Vec::new(),
            date_ms: 0,
            text: text.into(),
        };
        let footer = "Théo Marchand\n+33 6 00 00 00 00";
        let emails = without_footers(vec![
            sent(&format!("un\n\nMerci,\nThéo\n\n{footer}")),
            sent(&format!("deux\n\nThéo\n\n{footer}")),
            sent(&format!("trois\n\n{footer}")),
            sent("rendez-vous à 14h"),
        ]);
        let texts: Vec<&str> = emails.iter().map(|e| e.text.as_str()).collect();
        assert_eq!(
            texts,
            [
                "un\n\nMerci,\nThéo",
                "deux\n\nThéo",
                "trois",
                "rendez-vous à 14h"
            ]
        );
    }

    #[test]
    fn an_email_comes_apart_into_greeting_body_and_ending() {
        assert_eq!(
            parts("salut Léa,\n\nlundi ça te va ?\n\nThéo"),
            Parts {
                greeting: "salut Léa,".into(),
                body: "lundi ça te va ?".into(),
                ending: "Théo".into(),
            }
        );
        assert_eq!(
            parts("Dear Paul,\n\nReceived, with thanks.\n\nKind regards,\nMargaret").ending,
            "Kind regards,\nMargaret"
        );
        assert_eq!(parts("ok pour 14h").body, "ok pour 14h");
    }

    #[test]
    fn habits_are_counted() {
        let voice = Voice {
            same: Vec::new(),
            others: vec![
                "salut Léa,\n\nyes je regarde ça demain matin\n\nThéo".into(),
                "hello,\n\nc'est en prod. dis moi si tu vois un truc\n\nThéo".into(),
                "ok pour 14h".into(),
            ],
        };
        let habits = voice.habits(true);
        assert!(
            habits.contains("4 of their 4 sentences start with a small letter"),
            "{habits}"
        );
        assert!(
            habits.contains("\"salut Léa,\"; \"hello,\", and none in 1 of 3"),
            "{habits}"
        );
        assert!(habits.contains("Endings: \"Théo\""), "{habits}");
        assert!(habits.contains("never use exclamation marks"), "{habits}");
        assert!(
            habits.contains("11 at most") || habits.contains("10 at most"),
            "{habits}"
        );
    }

    #[test]
    fn what_is_shown_has_a_limit() {
        let long = "mot ".repeat(2_000);
        let rows = (0..20)
            .map(|i| {
                let html = format!("numéro {i} {long}");
                email("theo@example.com", "a@example.com", i, &html)
            })
            .collect();
        let voice = source(rows, "a@example.com").read("", "").unwrap();
        assert!(voice.count() <= MOST);
        assert!(voice.examples().chars().count() < MOST_OF_ALL + 1_000);
        assert!(voice.same[0].ends_with("[…]"));
    }
}
