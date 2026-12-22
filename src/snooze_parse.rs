//! Smart natural-language and shortcut parsing for typing a snooze (or send-later) time
//! directly in the Snooze menu.
//!
//! Understands common shorthands and combinations, such as:
//! - Weekdays: `mon`, `fri`, `next mon`, `next fri`, `mon 4pm`
//! - Day shortcuts: `t` / `tmrw` / `tomorrow`, `tod` / `today`, `we` / `weekend`,
//!   `nw` / `next week`, `nm` / `next month`, `ny` / `next year`
//! - Clock times & parts of day: `4pm` (today if ahead, else tomorrow), `16:30`, `noon`,
//!   `tonight`, `evening`, `eod`, `eow`, `eom`
//! - Relative durations: `10min` (minutes), `1h` / `1.5h` / `1h30m` (hours), `7d` (days),
//!   `2w` (weeks), `10m` / `10mo` / `10 months` (months), `1y` (years), with optional `in `
//!   prefix and optional time of day (`7d 4pm`)
//! - Calendar dates: `jan 5`, `5 jan`, `dec 25 2027`, `12/25`, `2027-01-15`, `15th`

use chrono::{DateTime, Datelike, Duration, Local, Months, NaiveDate, TimeZone, Timelike, Weekday};
use nimbra_core::snooze::parse_time;

/// Default morning hour when a day/date is specified without a clock time (matches
/// `nimbra_core::snooze::quick_times` and `Nimbra::snooze_time`).
const DEFAULT_TIME: (u32, u32) = (9, 0);
const MORNING_TIME: (u32, u32) = (9, 0);
const NOON_TIME: (u32, u32) = (12, 0);
const AFTERNOON_TIME: (u32, u32) = (13, 0);
const EOD_TIME: (u32, u32) = (17, 0);
const EVENING_TIME: (u32, u32) = (18, 0);
const NIGHT_TIME: (u32, u32) = (20, 0);

/// A snooze time understood from what the user typed.
#[derive(Clone, Debug, PartialEq, Eq)]
pub(super) struct ParsedSnooze {
    /// Human-readable description of what was understood (e.g. "Next Monday", "In 10 months",
    /// "Today at 4:00 PM").
    pub label: String,
    /// The resolved local date and time, strictly after `now`.
    pub when: DateTime<Local>,
}

/// Exact resolved date & time used for the Undo pill and screen-reader description.
pub(super) fn guess_hint(when: DateTime<Local>, now: DateTime<Local>) -> String {
    if when.date_naive() == now.date_naive() {
        t!(
            "snooze-menu-today",
            time = crate::when::local(when, crate::when::TIME)
        )
        .to_string()
    } else if when.year() == now.year() {
        crate::when::local(when, crate::when::WEEKDAY_DAY_TIME)
    } else {
        crate::when::local(when, crate::when::LONG)
    }
}

/// Exact calendar date and time shown on the second line of the guessed option row
/// (e.g. "Tue, Dec 22, 4:00 PM", "Mon, Dec 28, 9:00 AM", "Fri, Oct 22, 2027 at 9:00 AM").
pub(super) fn guess_subtitle(when: DateTime<Local>, now: DateTime<Local>) -> String {
    if when.year() == now.year() {
        crate::when::local(when, crate::when::WEEKDAY_DAY_TIME)
    } else {
        crate::when::local(when, crate::when::LONG)
    }
}

/// Parses a user-typed snooze expression relative to `now`. Returns `None` when empty,
/// unrecognized, or in the past.
pub(super) fn parse(input: &str, now: DateTime<Local>) -> Option<ParsedSnooze> {
    let cleaned = normalize(input);
    if cleaned.is_empty() {
        return None;
    }
    let tokens: Vec<&str> = cleaned.split_whitespace().collect();
    if tokens.is_empty() {
        return None;
    }

    // 1. Relative durations (`7d`, `1h`, `10m`, `10mo`, `10 months`, `10min`, `in 2 weeks`,
    //    `1h30min`, `half an hour`, `7d 4pm`, etc.).
    if let Some(parsed) = parse_relative(&tokens, now) {
        return Some(parsed);
    }

    // 2. Named time-of-day & end-of-period shortcuts (`later`, `tonight`, `evening`, `eod`,
    //    `eow`, `eom`, `morning`, `afternoon`, `noon`, `midnight`).
    if let Some(parsed) = parse_standalone_period(&tokens, now) {
        return Some(parsed);
    }

    // 3. Standalone clock time (`4pm`, `4:30 pm`, `16:00`, `4`, `at 4pm`, `@4pm`).
    if let Some(parsed) = parse_standalone_clock(&tokens, now) {
        return Some(parsed);
    }

    // 4. Pure date / day expression with default time (`mon`, `t`, `nw`, `next week`, `we`,
    //    `weekend`, `jan 5`, `dec 25 2027`, `12/25`, `2027-01-15`, `15th`).
    //    Checked before splitting off a trailing time so `jan 4` is January 4, not Jan at 4pm.
    if let Some(parsed) = parse_date_with_time(&tokens, None, now) {
        return Some(parsed);
    }

    // 5. Date/day + time in either order (`mon 4pm`, `mon at 4:30 pm`, `t evening`,
    //    `4pm tomorrow`, `10am next week`, `jan 5 at 2pm`, `mon 4`).
    if let Some((date_tokens, tod)) = split_time(&tokens)
        && let Some(parsed) = parse_date_with_time(date_tokens, Some(tod), now)
    {
        return Some(parsed);
    }

    None
}

/// Lowercases and replaces commas with spaces so `"mon, 4pm"` and `"jan 5, 2027"` tokenize cleanly.
fn normalize(input: &str) -> String {
    input
        .trim()
        .to_lowercase()
        .chars()
        .map(|c| if c == ',' { ' ' } else { c })
        .collect()
}

/// Converts a local `(date, (hour, minute))` to a `DateTime<Local>`, falling back to the
/// earliest valid mapping across DST transitions.
fn local_at(date: NaiveDate, (hour, minute): (u32, u32)) -> Option<DateTime<Local>> {
    let dt = date.and_hms_opt(hour, minute, 0)?;
    let mapped = Local.from_local_datetime(&dt);
    mapped.single().or_else(|| mapped.earliest())
}

/// Converts a local `(date, time)` to a `DateTime<Local>` only if it is strictly after `now`.
fn future_at(date: NaiveDate, time: (u32, u32), now: DateTime<Local>) -> Option<DateTime<Local>> {
    let when = local_at(date, time)?;
    (when > now).then_some(when)
}

/// Next occurrence of `time`: today if still strictly ahead of `now`, otherwise tomorrow.
fn today_or_tomorrow(time: (u32, u32), now: DateTime<Local>) -> Option<(DateTime<Local>, bool)> {
    let today = now.date_naive();
    if let Some(when) = future_at(today, time, now) {
        Some((when, true))
    } else {
        let when = future_at(today + Duration::days(1), time, now)?;
        Some((when, false))
    }
}

/// Formats a time of day using Nimbra's locale-aware clock formatter.
fn clock_text((h, m): (u32, u32)) -> String {
    crate::when::clock(h, m, crate::when::TIME)
}

// ------------------------------------------------------------------ relative durations

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum Unit {
    Minute,
    Hour,
    Day,
    Week,
    Month,
    Year,
}

#[derive(Clone, Copy, Debug)]
struct Component {
    amount: u32,
    /// Extra minutes from a fractional hour (e.g. `1.5h` -> `amount = 1, extra_mins = 30`).
    extra_mins: u32,
    unit: Unit,
}

/// Classifies a duration unit token. `after_hour` disambiguates `m` in compound expressions
/// like `1h30m` (minutes) versus standalone `10m` (months).
fn parse_unit(word: &str, after_hour: bool) -> Option<Unit> {
    match word {
        "min" | "mins" | "minute" | "minutes" | "mi" => Some(Unit::Minute),
        "m" if after_hour => Some(Unit::Minute),
        "m" | "mo" | "mos" | "mon" | "month" | "months" => Some(Unit::Month),
        "h" | "hr" | "hrs" | "hour" | "hours" => Some(Unit::Hour),
        "d" | "day" | "days" => Some(Unit::Day),
        "w" | "wk" | "wks" | "week" | "weeks" => Some(Unit::Week),
        "y" | "yr" | "yrs" | "year" | "years" => Some(Unit::Year),
        _ => None,
    }
}

fn word_number(word: &str) -> Option<u32> {
    match word {
        "a" | "an" | "one" => Some(1),
        "two" | "couple" => Some(2),
        "three" | "few" => Some(3),
        "four" => Some(4),
        "five" => Some(5),
        "six" => Some(6),
        "seven" => Some(7),
        "eight" => Some(8),
        "nine" => Some(9),
        "ten" => Some(10),
        "eleven" => Some(11),
        "twelve" => Some(12),
        _ => None,
    }
}

fn parse_amount(word: &str) -> Option<(u32, Option<f64>)> {
    if let Some(n) = word_number(word) {
        return Some((n, None));
    }
    if word.contains('.') {
        let v: f64 = word.parse().ok()?;
        if v.is_finite() && v > 0.0 && v <= 8_760.0 {
            return Some((0, Some(v)));
        }
        return None;
    }
    let n: u32 = word.parse().ok()?;
    (n > 0).then_some((n, None))
}

fn unit_in_range(unit: Unit, amount: u32) -> bool {
    match unit {
        Unit::Minute => (1..=525_600).contains(&amount),
        Unit::Hour => (1..=87_600).contains(&amount),
        Unit::Day => (1..=36_500).contains(&amount),
        Unit::Week => (1..=5_200).contains(&amount),
        Unit::Month => (1..=1_200).contains(&amount),
        Unit::Year => (1..=100).contains(&amount),
    }
}

/// Splits a glued compound duration token like `"1h30min"`, `"1h30m"`, `"10mo"`, `"1.5h"`
/// into one or more `Component`s.
fn parse_glued_components(token: &str, after_hour: bool) -> Option<Vec<Component>> {
    let bytes = token.as_bytes();
    if bytes.is_empty() || !bytes[0].is_ascii_digit() {
        return None;
    }
    let mut i = 0;
    let mut parts = Vec::new();
    let mut seen_hour = after_hour;
    while i < bytes.len() {
        let num_start = i;
        let mut saw_dot = false;
        while i < bytes.len() {
            let b = bytes[i];
            if b.is_ascii_digit() {
                i += 1;
            } else if b == b'.' && !saw_dot && i > num_start {
                saw_dot = true;
                i += 1;
            } else {
                break;
            }
        }
        if i == num_start {
            return None;
        }
        let num_str = &token[num_start..i];
        let unit_start = i;
        while i < bytes.len() && bytes[i].is_ascii_alphabetic() {
            i += 1;
        }
        if i == unit_start {
            return None;
        }
        let unit_str = &token[unit_start..i];
        let unit = parse_unit(unit_str, seen_hour)?;
        let component = build_component(num_str, unit)?;
        if unit == Unit::Hour {
            seen_hour = true;
        }
        parts.push(component);
    }
    (!parts.is_empty()).then_some(parts)
}

fn build_component(num_str: &str, unit: Unit) -> Option<Component> {
    let (int_val, frac_val) = parse_amount(num_str)?;
    if let Some(f) = frac_val {
        if unit != Unit::Hour {
            return None;
        }
        let total_mins = (f * 60.0).round() as u32;
        if total_mins == 0 || total_mins > 525_600 {
            return None;
        }
        return Some(Component {
            amount: total_mins / 60,
            extra_mins: total_mins % 60,
            unit: Unit::Hour,
        });
    }
    if !unit_in_range(unit, int_val) {
        return None;
    }
    Some(Component {
        amount: int_val,
        extra_mins: 0,
        unit,
    })
}

fn parse_relative(tokens: &[&str], now: DateTime<Local>) -> Option<ParsedSnooze> {
    let mut rest = tokens;
    let had_in = rest.first() == Some(&"in");
    if had_in {
        rest = &rest[1..];
    }
    if rest.is_empty() {
        return None;
    }

    // Special phrases: "half an hour", "half hour", "half hr".
    if rest == ["half", "an", "hour"]
        || rest == ["half", "hour"]
        || rest == ["half", "hr"]
        || rest == ["half", "a", "hour"]
    {
        let when = now + Duration::minutes(30);
        return Some(ParsedSnooze {
            label: t!("snooze-guess-in-minutes", n = 30).to_string(),
            when,
        });
    }

    // Parse leading duration components, leaving any trailing time-of-day (`7d 4pm`,
    // `in 2 days at 3pm`, `1w morning`).
    let mut parts: Vec<Component> = Vec::new();
    let mut idx = 0;
    let mut seen_hour = false;

    while idx < rest.len() {
        let tok = rest[idx];
        // Allow connector between duration components ("1 hour and 30 minutes", "1h + 30min").
        if !parts.is_empty() && matches!(tok, "and" | "&" | "+") {
            idx += 1;
            continue;
        }
        // Glued token like `7d`, `10min`, `10m`, `1h30min`.
        if let Some(glued) = parse_glued_components(tok, seen_hour) {
            if glued.iter().any(|c| c.unit == Unit::Hour) {
                seen_hour = true;
            }
            parts.extend(glued);
            idx += 1;
            continue;
        }
        // Two-token `<amount> <unit>` like `10 months`, `2 weeks`, `a week`, `an hour`.
        if idx + 1 < rest.len()
            && let Some(unit) = parse_unit(rest[idx + 1], seen_hour)
            && let Some(component) = build_component(tok, unit)
        {
            if unit == Unit::Hour {
                seen_hour = true;
            }
            parts.push(component);
            idx += 2;
            continue;
        }
        break;
    }

    if parts.is_empty() {
        return None;
    }

    let trailing = &rest[idx..];
    let explicit_time = if trailing.is_empty() {
        None
    } else {
        Some(parse_trailing_time(trailing)?)
    };

    let has_subday = parts
        .iter()
        .any(|c| matches!(c.unit, Unit::Minute | Unit::Hour));
    let has_date = parts
        .iter()
        .any(|c| matches!(c.unit, Unit::Day | Unit::Week | Unit::Month | Unit::Year));

    // A trailing clock time only makes sense with date-level units (`7d 4pm`), not `10min 4pm`.
    if explicit_time.is_some() && has_subday && !has_date {
        return None;
    }

    let when = if has_subday && !has_date {
        let mut total_mins: i64 = 0;
        for c in &parts {
            match c.unit {
                Unit::Minute => total_mins = total_mins.checked_add(c.amount as i64)?,
                Unit::Hour => {
                    total_mins =
                        total_mins.checked_add((c.amount as i64) * 60 + c.extra_mins as i64)?
                }
                _ => unreachable!(),
            }
        }
        now + Duration::minutes(total_mins)
    } else if has_date && !has_subday {
        let mut date = now.date_naive();
        for c in &parts {
            date = match c.unit {
                Unit::Day => date + Duration::days(c.amount as i64),
                Unit::Week => date + Duration::days(c.amount as i64 * 7),
                Unit::Month => date.checked_add_months(Months::new(c.amount))?,
                Unit::Year => date.checked_add_months(Months::new(c.amount.checked_mul(12)?))?,
                _ => unreachable!(),
            };
        }
        let time = explicit_time.map_or(DEFAULT_TIME, |t| t.clock);
        future_at(date, time, now)?
    } else {
        // Mixed date + sub-day duration (e.g. `1d 2h`): advance date then add sub-day offset.
        let mut date = now.date_naive();
        let mut extra_mins: i64 = 0;
        for c in &parts {
            match c.unit {
                Unit::Day => date += Duration::days(c.amount as i64),
                Unit::Week => date += Duration::days(c.amount as i64 * 7),
                Unit::Month => date = date.checked_add_months(Months::new(c.amount))?,
                Unit::Year => {
                    date = date.checked_add_months(Months::new(c.amount.checked_mul(12)?))?
                }
                Unit::Hour => {
                    extra_mins =
                        extra_mins.checked_add((c.amount as i64) * 60 + c.extra_mins as i64)?
                }
                Unit::Minute => extra_mins = extra_mins.checked_add(c.amount as i64)?,
            }
        }
        let base = local_at(date, (now.hour(), now.minute()))?;
        base + Duration::minutes(extra_mins)
    };

    let label = relative_label(&parts, when, now);
    Some(ParsedSnooze { label, when })
}

fn relative_label(parts: &[Component], when: DateTime<Local>, now: DateTime<Local>) -> String {
    // Pure sub-day total (handles `1h`, `10min`, `1.5h`, `1h30m`, `1h 30min`).
    if parts
        .iter()
        .all(|c| matches!(c.unit, Unit::Minute | Unit::Hour))
    {
        let total_mins: u32 = parts
            .iter()
            .map(|c| match c.unit {
                Unit::Minute => c.amount,
                Unit::Hour => c.amount * 60 + c.extra_mins,
                _ => 0,
            })
            .sum();
        if total_mins < 60 {
            return t!("snooze-guess-in-minutes", n = total_mins).to_string();
        }
        let h = total_mins / 60;
        let m = total_mins % 60;
        return if m == 0 {
            t!("snooze-guess-in-hours", n = h).to_string()
        } else {
            t!("snooze-guess-in-hours-minutes", h = h, m = m).to_string()
        };
    }

    // Single date-level component (`7d`, `2w`, `10m`, `1y`).
    if parts.len() == 1 {
        let c = parts[0];
        return match c.unit {
            Unit::Day => t!("snooze-guess-in-days", n = c.amount).to_string(),
            Unit::Week => t!("snooze-guess-in-weeks", n = c.amount).to_string(),
            Unit::Month => t!("snooze-guess-in-months", n = c.amount).to_string(),
            Unit::Year => t!("snooze-guess-in-years", n = c.amount).to_string(),
            Unit::Minute | Unit::Hour => unreachable!(),
        };
    }

    // Compound date duration (e.g. `1w 2d`, `1d 2h`): show the resolved day cleanly.
    let days = (when.date_naive() - now.date_naive()).num_days();
    if days > 0 {
        t!("snooze-guess-in-days", n = days).to_string()
    } else {
        t!("snooze-menu-later-today").to_string()
    }
}

// ------------------------------------------------------------------ time of day & clock

#[derive(Clone, Copy, Debug)]
struct TimeOfDay {
    clock: (u32, u32),
    kind: TimeKind,
}

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
enum TimeKind {
    Clock,
    Morning,
    Afternoon,
    Evening,
    Night,
    Noon,
    Midnight,
}

fn parse_named_tod(tokens: &[&str]) -> Option<TimeOfDay> {
    match tokens {
        ["morning" | "morn"] => Some(TimeOfDay {
            clock: MORNING_TIME,
            kind: TimeKind::Morning,
        }),
        ["noon" | "midday"] => Some(TimeOfDay {
            clock: NOON_TIME,
            kind: TimeKind::Noon,
        }),
        ["afternoon" | "aft"] => Some(TimeOfDay {
            clock: AFTERNOON_TIME,
            kind: TimeKind::Afternoon,
        }),
        ["evening" | "eve"] | ["this", "evening"] => Some(TimeOfDay {
            clock: EVENING_TIME,
            kind: TimeKind::Evening,
        }),
        ["night" | "tonight"] => Some(TimeOfDay {
            clock: NIGHT_TIME,
            kind: TimeKind::Night,
        }),
        ["midnight"] => Some(TimeOfDay {
            clock: (0, 0),
            kind: TimeKind::Midnight,
        }),
        _ => None,
    }
}

/// Parses a clock time token or two-token pair like `"4pm"`, `"4", "pm"`, `"16:30"`, `"4"`.
/// Rejects bare 4-digit year-like numbers (`2026`, `2027`) without `:` or `am`/`pm`.
fn parse_clock_tokens(tokens: &[&str], allow_bare_hour: bool) -> Option<(u32, u32)> {
    let joined = match tokens {
        [one] => one.strip_prefix('@').unwrap_or(one).to_string(),
        [num, half @ ("am" | "pm" | "a" | "p" | "a.m." | "p.m.")] => {
            format!("{}{}", num.strip_prefix('@').unwrap_or(num), half)
        }
        _ => return None,
    };
    let s = joined.trim();
    if s.is_empty() {
        return None;
    }
    // Don't treat "noon"/"midnight" here; `parse_named_tod` handles them so their kind is known.
    if matches!(s, "noon" | "midnight") {
        return None;
    }
    let has_marker = s.contains(':')
        || s.ends_with('a')
        || s.ends_with('p')
        || s.ends_with("am")
        || s.ends_with("pm")
        || s.ends_with("a.m.")
        || s.ends_with("p.m.");
    if !has_marker {
        if !allow_bare_hour {
            return None;
        }
        // Only bare 1-2 digit hours (`4`, `14`, `08`), not 3-4 digit numbers like `2026`.
        if s.len() > 2 || !s.chars().all(|c| c.is_ascii_digit()) {
            return None;
        }
    }
    parse_time(s)
}

fn parse_tod_tokens(tokens: &[&str], allow_bare_hour: bool) -> Option<TimeOfDay> {
    if let Some(named) = parse_named_tod(tokens) {
        return Some(named);
    }
    let clock = parse_clock_tokens(tokens, allow_bare_hour)?;
    Some(TimeOfDay {
        clock,
        kind: TimeKind::Clock,
    })
}

fn parse_trailing_time(tokens: &[&str]) -> Option<TimeOfDay> {
    let rest = match tokens.first() {
        Some(&"at") => &tokens[1..],
        _ => tokens,
    };
    if rest.is_empty() {
        return None;
    }
    parse_tod_tokens(rest, true)
}

fn parse_standalone_clock(tokens: &[&str], now: DateTime<Local>) -> Option<ParsedSnooze> {
    let rest = match tokens.first() {
        Some(&"at") => &tokens[1..],
        _ => tokens,
    };
    let clock = parse_clock_tokens(rest, true)?;
    let (when, is_today) = today_or_tomorrow(clock, now)?;
    let time = clock_text(clock);
    let label = if is_today {
        t!("snooze-guess-today-at", time = time).to_string()
    } else {
        t!("snooze-guess-tomorrow-at", time = time).to_string()
    };
    Some(ParsedSnooze { label, when })
}

fn parse_standalone_period(tokens: &[&str], now: DateTime<Local>) -> Option<ParsedSnooze> {
    let today = now.date_naive();
    match tokens {
        ["later" | "lt"] | ["later", "today"] => {
            if now.hour() < 17 {
                let when = future_at(today, EVENING_TIME, now)?;
                Some(ParsedSnooze {
                    label: t!("snooze-menu-later-today").to_string(),
                    when,
                })
            } else {
                let when = now + Duration::hours(3);
                Some(ParsedSnooze {
                    label: t!("snooze-menu-in-three-hours").to_string(),
                    when,
                })
            }
        }
        ["morning" | "morn"] => {
            let (when, is_today) = today_or_tomorrow(MORNING_TIME, now)?;
            let label = if is_today {
                t!("snooze-guess-today-at", time = clock_text(MORNING_TIME)).to_string()
            } else {
                t!("snooze-menu-tomorrow").to_string()
            };
            Some(ParsedSnooze { label, when })
        }
        ["noon" | "midday"] => {
            let (when, is_today) = today_or_tomorrow(NOON_TIME, now)?;
            let time = clock_text(NOON_TIME);
            let label = if is_today {
                t!("snooze-guess-today-at", time = time).to_string()
            } else {
                t!("snooze-guess-tomorrow-at", time = time).to_string()
            };
            Some(ParsedSnooze { label, when })
        }
        ["midnight"] => {
            let when = future_at(today + Duration::days(1), (0, 0), now)?;
            Some(ParsedSnooze {
                label: t!("snooze-guess-tomorrow-at", time = clock_text((0, 0))).to_string(),
                when,
            })
        }
        ["afternoon" | "aft"] | ["this", "afternoon"] => {
            let (when, is_today) = today_or_tomorrow(AFTERNOON_TIME, now)?;
            let label = if is_today {
                t!("snooze-guess-this-afternoon").to_string()
            } else {
                t!(
                    "snooze-guess-tomorrow-at",
                    time = clock_text(AFTERNOON_TIME)
                )
                .to_string()
            };
            Some(ParsedSnooze { label, when })
        }
        ["evening" | "eve" | "te"] | ["this", "evening"] => {
            let (when, is_today) = today_or_tomorrow(EVENING_TIME, now)?;
            let label = if is_today {
                t!("snooze-guess-this-evening").to_string()
            } else {
                t!("snooze-menu-tomorrow-evening").to_string()
            };
            Some(ParsedSnooze { label, when })
        }
        ["tonight" | "night"] => {
            let (when, is_today) = today_or_tomorrow(NIGHT_TIME, now)?;
            let label = if is_today {
                t!("snooze-guess-tonight").to_string()
            } else {
                t!("snooze-guess-tomorrow-at", time = clock_text(NIGHT_TIME)).to_string()
            };
            Some(ParsedSnooze { label, when })
        }
        ["eod"] | ["end", "of", "day"] => {
            let (when, _) = today_or_tomorrow(EOD_TIME, now)?;
            Some(ParsedSnooze {
                label: t!("snooze-guess-end-of-day").to_string(),
                when,
            })
        }
        ["eow"] | ["end", "of", "week"] => {
            let when = if today.weekday() == Weekday::Fri {
                future_at(today, EOD_TIME, now)
                    .or_else(|| future_at(today + Duration::days(7), EOD_TIME, now))?
            } else {
                let fri = coming_weekday(today, Weekday::Fri);
                future_at(fri, EOD_TIME, now)?
            };
            Some(ParsedSnooze {
                label: t!("snooze-guess-end-of-week").to_string(),
                when,
            })
        }
        ["eom"] | ["end", "of", "month"] => {
            let this_end = end_of_month(today);
            let when = future_at(this_end, DEFAULT_TIME, now).or_else(|| {
                let next_first = today.with_day(1)?.checked_add_months(Months::new(1))?;
                future_at(end_of_month(next_first), DEFAULT_TIME, now)
            })?;
            Some(ParsedSnooze {
                label: t!("snooze-guess-end-of-month").to_string(),
                when,
            })
        }
        _ => None,
    }
}

fn end_of_month(date: NaiveDate) -> NaiveDate {
    let first = date.with_day(1).unwrap_or(date);
    first
        .checked_add_months(Months::new(1))
        .map(|next| next - Duration::days(1))
        .unwrap_or(date)
}

// ------------------------------------------------------------------ date / day expressions

/// Splits a trailing or leading time-of-day from a date+time phrase:
/// - `mon 4pm` / `mon at 4:30 pm` / `tomorrow evening` / `jan 5 2pm`
/// - `4pm mon` / `4:30 pm tomorrow` / `10am on fri`
fn split_time<'a>(tokens: &'a [&'a str]) -> Option<(&'a [&'a str], TimeOfDay)> {
    let n = tokens.len();
    if n < 2 {
        return None;
    }

    // Try peeling from the end (2 tokens like `4 pm` or `this evening`, then 1 token like `4pm`).
    for take in [2usize, 1] {
        if n <= take {
            continue;
        }
        let tail = &tokens[n - take..];
        let mut head = &tokens[..n - take];
        let had_at = head.last() == Some(&"at");
        if had_at {
            head = &head[..head.len() - 1];
        }
        if head.is_empty() {
            continue;
        }
        // Only allow bare single-digit hour at the end (`mon 4`, `t at 4`) when it isn't
        // preceded by a month name (`jan 4` was already handled as a pure date).
        if let Some(tod) = parse_tod_tokens(tail, true) {
            return Some((head, tod));
        }
    }

    // Try peeling from the start (`4pm mon`, `4 pm tomorrow`, `10am on fri`).
    for take in [2usize, 1] {
        if n <= take {
            continue;
        }
        let head = &tokens[..take];
        let mut tail = &tokens[take..];
        if tail.first() == Some(&"on") {
            tail = &tail[1..];
        }
        if tail.is_empty() {
            continue;
        }
        // Leading time needs a marker or named period (so `5 jan` isn't misread as `5pm jan`).
        if let Some(tod) = parse_tod_tokens(head, false) {
            return Some((tail, tod));
        }
    }

    None
}

fn parse_weekday(word: &str) -> Option<Weekday> {
    match word {
        "mon" | "monday" | "mo" => Some(Weekday::Mon),
        "tue" | "tues" | "tuesday" | "tu" => Some(Weekday::Tue),
        // Note: `we` is reserved for weekend (Saturday), never Wednesday.
        "wed" | "weds" | "wednesday" => Some(Weekday::Wed),
        "thu" | "thur" | "thurs" | "thursday" | "th" => Some(Weekday::Thu),
        "fri" | "friday" | "fr" => Some(Weekday::Fri),
        "sat" | "saturday" | "sa" => Some(Weekday::Sat),
        "sun" | "sunday" | "su" => Some(Weekday::Sun),
        _ => None,
    }
}

/// Strictly after `today`: 1..=7 days ahead.
fn coming_weekday(today: NaiveDate, target: Weekday) -> NaiveDate {
    let from = today.weekday().num_days_from_monday() as i64;
    let to = target.num_days_from_monday() as i64;
    let delta = (to - from).rem_euclid(7);
    today + Duration::days(if delta == 0 { 7 } else { delta })
}

/// `target` inside the next Monday-Sunday calendar week after `today`.
fn next_week_weekday(today: NaiveDate, target: Weekday) -> NaiveDate {
    let days_to_next_mon = 7 - today.weekday().num_days_from_monday() as i64;
    let next_mon = today + Duration::days(days_to_next_mon);
    next_mon + Duration::days(target.num_days_from_monday() as i64)
}

fn parse_month(word: &str) -> Option<u32> {
    match word {
        "jan" | "january" => Some(1),
        "feb" | "february" => Some(2),
        "mar" | "march" => Some(3),
        "apr" | "april" => Some(4),
        "may" => Some(5),
        "jun" | "june" => Some(6),
        "jul" | "july" => Some(7),
        "aug" | "august" => Some(8),
        "sep" | "sept" | "september" => Some(9),
        "oct" | "october" => Some(10),
        "nov" | "november" => Some(11),
        "dec" | "december" => Some(12),
        _ => None,
    }
}

/// Parses a day number with optional English ordinal suffix (`5`, `5th`, `1st`, `2nd`, `3rd`).
fn parse_day_num(word: &str, require_ordinal: bool) -> Option<u32> {
    let (digits, has_suffix) = if let Some(d) = word
        .strip_suffix("st")
        .or_else(|| word.strip_suffix("nd"))
        .or_else(|| word.strip_suffix("rd"))
        .or_else(|| word.strip_suffix("th"))
    {
        (d, true)
    } else {
        (word, false)
    };
    if require_ordinal && !has_suffix {
        return None;
    }
    if digits.is_empty() || !digits.chars().all(|c| c.is_ascii_digit()) {
        return None;
    }
    let day: u32 = digits.parse().ok()?;
    (1..=31).contains(&day).then_some(day)
}

fn parse_year_num(word: &str) -> Option<i32> {
    if word.len() == 4 && word.chars().all(|c| c.is_ascii_digit()) {
        let year: i32 = word.parse().ok()?;
        (2000..=2199).contains(&year).then_some(year)
    } else {
        None
    }
}

fn parse_date_with_time(
    tokens: &[&str],
    tod: Option<TimeOfDay>,
    now: DateTime<Local>,
) -> Option<ParsedSnooze> {
    let tokens = match tokens.first() {
        Some(&"on") if tokens.len() >= 2 => &tokens[1..],
        _ => tokens,
    };
    let today = now.date_naive();
    let clock = tod.map_or(DEFAULT_TIME, |t| t.clock);

    match tokens {
        // Today
        ["tod" | "today"] => {
            if let Some(tod) = tod {
                let when = future_at(today, tod.clock, now)?;
                let label = match tod.kind {
                    TimeKind::Afternoon => t!("snooze-guess-this-afternoon").to_string(),
                    TimeKind::Evening => t!("snooze-guess-this-evening").to_string(),
                    TimeKind::Night => t!("snooze-guess-tonight").to_string(),
                    _ => t!("snooze-guess-today-at", time = clock_text(tod.clock)).to_string(),
                };
                return Some(ParsedSnooze { label, when });
            }
            return parse_standalone_period(&["later"], now);
        }

        // Tomorrow: `t`, `tm`, `tmr`, `tmrw`, `tom`, `tomo`, `tomorrow`
        ["t" | "tm" | "tmr" | "tmrw" | "tom" | "tomo" | "tomorrow"] => {
            let date = today + Duration::days(1);
            let when = future_at(date, clock, now)?;
            let label = match tod {
                None => t!("snooze-menu-tomorrow").to_string(),
                Some(TimeOfDay {
                    kind: TimeKind::Evening,
                    ..
                }) => t!("snooze-menu-tomorrow-evening").to_string(),
                Some(TimeOfDay {
                    kind: TimeKind::Morning,
                    ..
                }) => t!("snooze-menu-tomorrow").to_string(),
                Some(t_of_day) => t!(
                    "snooze-guess-tomorrow-at",
                    time = clock_text(t_of_day.clock)
                )
                .to_string(),
            };
            return Some(ParsedSnooze { label, when });
        }

        // Day after tomorrow
        ["day", "after", "tomorrow"] | ["dat"] => {
            let date = today + Duration::days(2);
            let when = future_at(date, clock, now)?;
            return Some(ParsedSnooze {
                label: t!("snooze-guess-in-days", n = 2).to_string(),
                when,
            });
        }

        // Weekend: `we`, `wknd`, `wkend`, `weekend`, `this weekend` -> Saturday
        ["we" | "wknd" | "wkend" | "weekend"] | ["this", "weekend"] => {
            let (date, is_this) = if today.weekday() == Weekday::Sat {
                if tod.is_some() && future_at(today, clock, now).is_some() {
                    (today, true)
                } else {
                    (today + Duration::days(7), false)
                }
            } else if today.weekday() == Weekday::Sun {
                (coming_weekday(today, Weekday::Sat), false)
            } else {
                (coming_weekday(today, Weekday::Sat), true)
            };
            let when = future_at(date, clock, now)?;
            let label = if is_this {
                t!("snooze-menu-this-weekend").to_string()
            } else {
                t!("snooze-guess-next-weekend").to_string()
            };
            return Some(ParsedSnooze { label, when });
        }

        // Next weekend: `nwe`, `next weekend`
        ["nwe"] | ["next", "weekend"] => {
            let date = if matches!(today.weekday(), Weekday::Sat | Weekday::Sun) {
                coming_weekday(today, Weekday::Sat)
            } else {
                coming_weekday(today, Weekday::Sat) + Duration::days(7)
            };
            let when = future_at(date, clock, now)?;
            return Some(ParsedSnooze {
                label: t!("snooze-guess-next-weekend").to_string(),
                when,
            });
        }

        // Next week: `nw`, `next week`, `next wk`, `next w`, `nextweek` -> next Monday
        ["nw" | "nextweek"] | ["next", "week" | "wk" | "w"] => {
            let date = coming_weekday(today, Weekday::Mon);
            let when = future_at(date, clock, now)?;
            return Some(ParsedSnooze {
                label: t!("snooze-menu-next-week").to_string(),
                when,
            });
        }

        // Next month: `nm`, `next month`, `next mo`, `nextmonth` -> 1st of next month
        ["nm" | "nextmonth"] | ["next", "month" | "mo"] => {
            let date = today.with_day(1)?.checked_add_months(Months::new(1))?;
            let when = future_at(date, clock, now)?;
            return Some(ParsedSnooze {
                label: t!("snooze-guess-next-month").to_string(),
                when,
            });
        }

        // Next year: `ny`, `next year`, `next yr`, `nextyear` -> Jan 1 of next year
        ["ny" | "nextyear"] | ["next", "year" | "yr"] => {
            let date = NaiveDate::from_ymd_opt(today.year() + 1, 1, 1)?;
            let when = future_at(date, clock, now)?;
            return Some(ParsedSnooze {
                label: t!("snooze-guess-next-year").to_string(),
                when,
            });
        }

        // Next <weekday>: `next mon`, `next fri`
        ["next", day] => {
            let target = parse_weekday(day)?;
            let date = next_week_weekday(today, target);
            let when = future_at(date, clock, now)?;
            let weekday_name = crate::when::day(date, crate::when::FULL_WEEKDAY);
            return Some(ParsedSnooze {
                label: t!("snooze-guess-next-day", day = weekday_name).to_string(),
                when,
            });
        }

        // Bare or `this` <weekday>: `mon`, `fri`, `this fri`
        [day] | ["this", day] => {
            if let Some(target) = parse_weekday(day) {
                let date = if today.weekday() == target
                    && tod.is_some()
                    && future_at(today, clock, now).is_some()
                {
                    today
                } else {
                    coming_weekday(today, target)
                };
                let when = future_at(date, clock, now)?;
                let weekday_name = crate::when::day(date, crate::when::FULL_WEEKDAY);
                let next_mon = coming_weekday(today, Weekday::Mon);
                let label = if date == today {
                    t!("snooze-guess-today-at", time = clock_text(clock)).to_string()
                } else if date >= next_mon {
                    t!("snooze-guess-next-day", day = weekday_name).to_string()
                } else {
                    weekday_name
                };
                return Some(ParsedSnooze { label, when });
            }
        }
        _ => {}
    }

    // Specific calendar dates (`jan 5`, `5 jan`, `dec 25 2027`, `12/25`, `2027-01-15`, `15th`).
    let date = parse_calendar_date(tokens, clock, now)?;
    let when = future_at(date, clock, now)?;
    let label = if date.year() == today.year() {
        crate::when::day(date, crate::when::FULL_DAY)
    } else {
        crate::when::day(date, crate::when::DAY_MONTH_YEAR)
    };
    Some(ParsedSnooze { label, when })
}

fn parse_calendar_date(
    tokens: &[&str],
    clock: (u32, u32),
    now: DateTime<Local>,
) -> Option<NaiveDate> {
    let today = now.date_naive();

    match tokens {
        // Single token: ISO `YYYY-MM-DD`, slash `M/D` / `M/D/YYYY`, or ordinal `15th`.
        [one] => {
            // ISO YYYY-MM-DD
            if let Some(date) = parse_iso_date(one) {
                return future_at(date, clock, now).map(|_| date);
            }
            // Slash M/D or M/D/YYYY
            if let Some(date) = parse_slash_date(one, clock, now) {
                return Some(date);
            }
            // Ordinal day of month (`1st`, `15th`, `31st`)
            if let Some(day) = parse_day_num(one, true) {
                return next_day_of_month(day, clock, now);
            }
            None
        }
        // `jan 5`, `january 5th`, `5 jan`, `5th jan`
        [a, b] => {
            if let (Some(month), Some(day)) = (parse_month(a), parse_day_num(b, false)) {
                return next_month_day(month, day, clock, now);
            }
            if let (Some(day), Some(month)) = (parse_day_num(a, false), parse_month(b)) {
                return next_month_day(month, day, clock, now);
            }
            None
        }
        // `jan 5 2027`, `5 jan 2027`
        [a, b, c] => {
            let year = parse_year_num(c)?;
            let (month, day) = if let (Some(m), Some(d)) = (parse_month(a), parse_day_num(b, false))
            {
                (m, d)
            } else if let (Some(d), Some(m)) = (parse_day_num(a, false), parse_month(b)) {
                (m, d)
            } else {
                return None;
            };
            let date = NaiveDate::from_ymd_opt(year, month, day)?;
            future_at(date, clock, now).map(|_| date)
        }
        _ => {
            let _ = today;
            None
        }
    }
}

fn parse_iso_date(s: &str) -> Option<NaiveDate> {
    let mut parts = s.split('-');
    let y: i32 = parts.next()?.parse().ok()?;
    let m: u32 = parts.next()?.parse().ok()?;
    let d: u32 = parts.next()?.parse().ok()?;
    if parts.next().is_some() || !(2000..=2199).contains(&y) {
        return None;
    }
    NaiveDate::from_ymd_opt(y, m, d)
}

fn parse_slash_date(s: &str, clock: (u32, u32), now: DateTime<Local>) -> Option<NaiveDate> {
    let parts: Vec<&str> = s.split('/').collect();
    if !(2..=3).contains(&parts.len()) {
        return None;
    }
    let a: u32 = parts[0].parse().ok()?;
    let b: u32 = parts[1].parse().ok()?;
    let day_first = crate::i18n::language() != crate::i18n::Language::English;
    let (month, day) = if a > 12 && (1..=12).contains(&b) {
        (b, a)
    } else if b > 12 && (1..=12).contains(&a) {
        (a, b)
    } else if day_first {
        (b, a)
    } else {
        (a, b)
    };
    if !(1..=12).contains(&month) || !(1..=31).contains(&day) {
        return None;
    }
    if let Some(year_str) = parts.get(2) {
        let raw: i32 = year_str.parse().ok()?;
        let year = if year_str.len() == 2 { 2000 + raw } else { raw };
        if !(2000..=2199).contains(&year) {
            return None;
        }
        let date = NaiveDate::from_ymd_opt(year, month, day)?;
        future_at(date, clock, now).map(|_| date)
    } else {
        next_month_day(month, day, clock, now)
    }
}

/// Earliest future occurrence of `(month, day)` at `clock` (checking up to 4 years ahead
/// so Feb 29 lands on the next leap year).
fn next_month_day(
    month: u32,
    day: u32,
    clock: (u32, u32),
    now: DateTime<Local>,
) -> Option<NaiveDate> {
    let year = now.date_naive().year();
    for offset in 0..=4 {
        if let Some(date) = NaiveDate::from_ymd_opt(year + offset, month, day)
            && future_at(date, clock, now).is_some()
        {
            return Some(date);
        }
    }
    None
}

/// Earliest future date whose day-of-month is `day` (skipping shorter months like Feb for `31st`).
fn next_day_of_month(day: u32, clock: (u32, u32), now: DateTime<Local>) -> Option<NaiveDate> {
    let first = now.date_naive().with_day(1)?;
    for offset in 0..=12 {
        let month_start = first.checked_add_months(Months::new(offset))?;
        if let Some(date) = month_start.with_day(day)
            && future_at(date, clock, now).is_some()
        {
            return Some(date);
        }
    }
    None
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Tuesday, Dec 22, 2026 at 14:54:00 local time.
    fn now_tue_1454() -> DateTime<Local> {
        Local
            .with_ymd_and_hms(2026, 12, 22, 14, 54, 0)
            .single()
            .unwrap()
    }

    fn ymdhm(dt: DateTime<Local>) -> (i32, u32, u32, u32, u32) {
        (dt.year(), dt.month(), dt.day(), dt.hour(), dt.minute())
    }

    #[test]
    fn user_requested_examples_parse_as_expected() {
        let now = now_tue_1454();

        // mon = next monday (Dec 28, 9:00)
        let mon = parse("mon", now).expect("mon");
        assert_eq!(ymdhm(mon.when), (2026, 12, 28, 9, 0));
        assert_eq!(mon.label, "Next Monday");

        // t = tomorrow (Dec 23, 9:00)
        let t = parse("t", now).expect("t");
        assert_eq!(ymdhm(t.when), (2026, 12, 23, 9, 0));
        assert_eq!(t.label, "Tomorrow");

        // 4pm before 4pm = today 4pm
        let four_pm = parse("4pm", now).expect("4pm");
        assert_eq!(ymdhm(four_pm.when), (2026, 12, 22, 16, 0));
        assert!(four_pm.label.starts_with("Today at "), "{}", four_pm.label);

        // 4pm after 4pm = tomorrow 4pm
        let after_four = Local
            .with_ymd_and_hms(2026, 12, 22, 16, 15, 0)
            .single()
            .unwrap();
        let next_four = parse("4pm", after_four).expect("4pm after 4pm");
        assert_eq!(ymdhm(next_four.when), (2026, 12, 23, 16, 0));
        assert!(
            next_four.label.starts_with("Tomorrow at "),
            "{}",
            next_four.label
        );

        // 4pm at exact 4:00pm = tomorrow 4pm
        let at_four = Local
            .with_ymd_and_hms(2026, 12, 22, 16, 0, 0)
            .single()
            .unwrap();
        assert_eq!(
            ymdhm(parse("4pm", at_four).unwrap().when),
            (2026, 12, 23, 16, 0)
        );

        // nw, next week = next week (monday)
        for input in ["nw", "next week", "NEXT WEEK", "next wk"] {
            let p = parse(input, now).unwrap_or_else(|| panic!("{input}"));
            assert_eq!(ymdhm(p.when), (2026, 12, 28, 9, 0), "{input}");
            assert_eq!(p.label, "Next week", "{input}");
        }

        // 7d = 7 days from now
        let seven_d = parse("7d", now).expect("7d");
        assert_eq!(ymdhm(seven_d.when), (2026, 12, 29, 9, 0));
        assert_eq!(seven_d.label, "In 7 days");

        // 1h = 1 hour from now
        let one_h = parse("1h", now).expect("1h");
        assert_eq!(ymdhm(one_h.when), (2026, 12, 22, 15, 54));
        assert_eq!(one_h.label, "In 1 hour");

        // 10m, 10mo, 10 months = 10 months from now
        for input in [
            "10m",
            "10mo",
            "10 months",
            "10 mo",
            "in 10m",
            "in 10 months",
        ] {
            let p = parse(input, now).unwrap_or_else(|| panic!("{input}"));
            assert_eq!(ymdhm(p.when), (2027, 10, 22, 9, 0), "{input}");
            assert_eq!(p.label, "In 10 months", "{input}");
        }

        // 10min = 10 minutes from now
        for input in ["10min", "10 min", "10mins", "10 minutes", "in 10min"] {
            let p = parse(input, now).unwrap_or_else(|| panic!("{input}"));
            assert_eq!(ymdhm(p.when), (2026, 12, 22, 15, 4), "{input}");
            assert_eq!(p.label, "In 10 minutes", "{input}");
        }

        // we, weekend = saturday
        for input in ["we", "weekend", "this weekend", "wknd"] {
            let p = parse(input, now).unwrap_or_else(|| panic!("{input}"));
            assert_eq!(ymdhm(p.when), (2026, 12, 26, 9, 0), "{input}");
            assert_eq!(p.label, "This weekend", "{input}");
        }
    }

    #[test]
    fn weekdays_and_next_weekdays_resolve_accurately() {
        let now = now_tue_1454(); // Tue Dec 22, 2026

        // Later this week: coming occurrence
        assert_eq!(ymdhm(parse("wed", now).unwrap().when), (2026, 12, 23, 9, 0));
        assert_eq!(ymdhm(parse("thu", now).unwrap().when), (2026, 12, 24, 9, 0));
        let fri = parse("fri", now).unwrap();
        assert_eq!(ymdhm(fri.when), (2026, 12, 25, 9, 0));
        assert_eq!(fri.label, "Friday");

        // Same weekday without time -> next week
        let tue = parse("tue", now).unwrap();
        assert_eq!(ymdhm(tue.when), (2026, 12, 29, 9, 0));
        assert_eq!(tue.label, "Next Tuesday");

        // Same weekday with future time -> today
        let tue_4pm = parse("tue 4pm", now).unwrap();
        assert_eq!(ymdhm(tue_4pm.when), (2026, 12, 22, 16, 0));

        // Explicit `next <weekday>` -> next calendar week
        let next_fri = parse("next fri", now).unwrap();
        assert_eq!(ymdhm(next_fri.when), (2027, 1, 1, 9, 0));
        assert_eq!(next_fri.label, "Next Friday");

        // `mon` on a Monday -> next Monday (7 days)
        let mon_now = Local
            .with_ymd_and_hms(2026, 12, 21, 10, 0, 0)
            .single()
            .unwrap();
        assert_eq!(
            ymdhm(parse("mon", mon_now).unwrap().when),
            (2026, 12, 28, 9, 0)
        );
    }

    #[test]
    fn compound_and_word_durations_work() {
        let now = now_tue_1454();

        // Compound hours + minutes (`m` after `h` means minutes!)
        for input in [
            "1h30m",
            "1h30min",
            "1h 30m",
            "1 hour and 30 minutes",
            "1.5h",
        ] {
            let p = parse(input, now).unwrap_or_else(|| panic!("{input}"));
            assert_eq!(ymdhm(p.when), (2026, 12, 22, 16, 24), "{input}");
            assert_eq!(p.label, "In 1h 30min", "{input}");
        }

        // Half an hour
        let half = parse("half an hour", now).unwrap();
        assert_eq!(ymdhm(half.when), (2026, 12, 22, 15, 24));
        assert_eq!(half.label, "In 30 minutes");

        // Word numbers
        assert_eq!(
            ymdhm(parse("in a week", now).unwrap().when),
            (2026, 12, 29, 9, 0)
        );
        assert_eq!(
            ymdhm(parse("in an hour", now).unwrap().when),
            (2026, 12, 22, 15, 54)
        );
        assert_eq!(
            ymdhm(parse("two days", now).unwrap().when),
            (2026, 12, 24, 9, 0)
        );

        // Duration + time of day
        let d_time = parse("7d 4pm", now).unwrap();
        assert_eq!(ymdhm(d_time.when), (2026, 12, 29, 16, 0));
        assert_eq!(d_time.label, "In 7 days");

        let w_time = parse("in 2 weeks at 2:30pm", now).unwrap();
        assert_eq!(ymdhm(w_time.when), (2027, 1, 5, 14, 30));
        assert_eq!(w_time.label, "In 2 weeks");

        // Years
        let yr = parse("1y", now).unwrap();
        assert_eq!(ymdhm(yr.when), (2027, 12, 22, 9, 0));
        assert_eq!(yr.label, "In 1 year");
    }

    #[test]
    fn combinations_periods_and_calendar_dates_work() {
        let now = now_tue_1454();

        // Day + time in either order
        assert_eq!(
            ymdhm(parse("mon 4pm", now).unwrap().when),
            (2026, 12, 28, 16, 0)
        );
        assert_eq!(
            ymdhm(parse("mon at 4:30 pm", now).unwrap().when),
            (2026, 12, 28, 16, 30)
        );
        assert_eq!(
            ymdhm(parse("4pm mon", now).unwrap().when),
            (2026, 12, 28, 16, 0)
        );
        assert_eq!(
            ymdhm(parse("t 4pm", now).unwrap().when),
            (2026, 12, 23, 16, 0)
        );
        assert_eq!(
            ymdhm(parse("t evening", now).unwrap().when),
            (2026, 12, 23, 18, 0)
        );
        assert_eq!(
            ymdhm(parse("nw 10am", now).unwrap().when),
            (2026, 12, 28, 10, 0)
        );
        assert_eq!(
            ymdhm(parse("we 11am", now).unwrap().when),
            (2026, 12, 26, 11, 0)
        );

        // Periods
        assert_eq!(
            ymdhm(parse("tonight", now).unwrap().when),
            (2026, 12, 22, 20, 0)
        );
        assert_eq!(
            ymdhm(parse("evening", now).unwrap().when),
            (2026, 12, 22, 18, 0)
        );
        assert_eq!(
            ymdhm(parse("eod", now).unwrap().when),
            (2026, 12, 22, 17, 0)
        );
        assert_eq!(
            ymdhm(parse("eow", now).unwrap().when),
            (2026, 12, 25, 17, 0)
        );
        assert_eq!(ymdhm(parse("eom", now).unwrap().when), (2026, 12, 31, 9, 0));
        assert_eq!(ymdhm(parse("nm", now).unwrap().when), (2027, 1, 1, 9, 0));
        assert_eq!(ymdhm(parse("ny", now).unwrap().when), (2027, 1, 1, 9, 0));

        // Calendar dates
        assert_eq!(
            ymdhm(parse("dec 25", now).unwrap().when),
            (2026, 12, 25, 9, 0)
        );
        assert_eq!(
            ymdhm(parse("25 dec", now).unwrap().when),
            (2026, 12, 25, 9, 0)
        );
        assert_eq!(ymdhm(parse("jan 5", now).unwrap().when), (2027, 1, 5, 9, 0));
        assert_eq!(
            ymdhm(parse("jan 5 4pm", now).unwrap().when),
            (2027, 1, 5, 16, 0)
        );
        assert_eq!(
            ymdhm(parse("12/25", now).unwrap().when),
            (2026, 12, 25, 9, 0)
        );
        assert_eq!(
            ymdhm(parse("2027-02-14", now).unwrap().when),
            (2027, 2, 14, 9, 0)
        );
        assert_eq!(
            ymdhm(parse("25th", now).unwrap().when),
            (2026, 12, 25, 9, 0)
        );
        assert_eq!(ymdhm(parse("15th", now).unwrap().when), (2027, 1, 15, 9, 0));
    }

    #[test]
    fn invalid_or_past_inputs_return_none() {
        let now = now_tue_1454();
        for bad in [
            "",
            "   ",
            "asdf",
            "0d",
            "0min",
            "0m",
            "2020-01-01",
            "today 1pm",
            "2026",
            "99:99",
            "10min 4pm",
            "feb 30",
        ] {
            assert!(parse(bad, now).is_none(), "expected None for {bad:?}");
        }
    }

    #[test]
    fn guess_hint_shows_year_only_for_other_years() {
        let now = now_tue_1454();
        let today = parse("1h", now).unwrap();
        assert!(guess_hint(today.when, now).starts_with("Today"));

        let same_year = parse("mon", now).unwrap();
        let hint = guess_hint(same_year.when, now);
        assert!(!hint.contains("2026"), "{hint}");

        let next_year = parse("10m", now).unwrap();
        let hint = guess_hint(next_year.when, now);
        assert!(hint.contains("2027"), "{hint}");
    }
}
