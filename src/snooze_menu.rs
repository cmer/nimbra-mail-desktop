//! The Snooze menu: quick times with the date each comes back, a calendar to pick a day, and
//! a switch to come back only if nobody has replied. A small window of its own, like the
//! toolbar menus, so it floats above the email's web view. The composer's Send later is the
//! same menu, with its own times and no switch (`Purpose`).

use chrono::{Datelike, Duration as Days, Local, NaiveDate};

use super::*;

#[path = "snooze_parse.rs"]
mod parse;

const WIDTH: f32 = 288.;
const ROW: f32 = 32.;
const HEADER: f32 = 28.;
/// The smart time input field at the top of the list, plus the gap below it.
const QUERY_ROW: f32 = 34.;
const QUERY_GAP: f32 = 6.;
/// Under the field, always there so the menu never changes size as one types: the time
/// typed as it is understood, or what can be typed.
const GUESS_ROW: f32 = 46.;
const DIVIDER: f32 = 9.;
/// The card's padding and border, top and bottom together.
const CHROME: f32 = 2. * 6. + 2.;
const CELL: f32 = (WIDTH - 2. * 6. - 2.) / 7.;
const CAL_HEAD: f32 = 36.;
const CAL_DAYS: f32 = 22.;
/// The footer with Quick times and the Snooze button.
const CAL_FOOT: f32 = 44.;
/// How tall the fade is where the calendar scrolls past its top or bottom.
const FADE: f32 = 24.;
/// The height of the footer's two buttons.
const FOOT_BUTTON: f32 = 30.;
/// The field to type any time in, above the hours.
const FIELD: f32 = 38.;
/// The Time row under the calendar, and the hours it opens to.
const TIME_ROW: f32 = 34.;
const CHIP: f32 = 28.;
/// Between the hours, and around them: the same all round.
const CHIP_GAP: f32 = 4.;
const CHIP_INSET: f32 = 4.;
/// The hours offered: 6 AM to 9 PM, four to a row.
const HOURS: std::ops::RangeInclusive<u32> = 6..=21;
const TIME_GRID: f32 = 4. * CHIP + 5. * CHIP_GAP;

/// What a time picked in the menu is for.
#[derive(Clone, Copy, PartialEq, Debug)]
pub(super) enum Purpose {
    /// Snoozing the threads it was opened for.
    Snooze,
    /// The same, back only if nobody replied: Remind me if no reply, with no switch.
    Remind,
    /// Sending the open composer's message then (`Nimbra::schedule_send`).
    SendLater,
    /// A new time for the scheduled message open in Scheduled (`Nimbra::reschedule_picked`).
    Reschedule,
}

impl Purpose {
    /// The menu's title, over its times.
    fn title(self) -> SharedString {
        match self {
            Purpose::Snooze => t!("snooze-menu-title"),
            Purpose::Remind => t!("actions-menu-remind-if-no-reply"),
            Purpose::SendLater => t!("snooze-menu-title-send-later"),
            Purpose::Reschedule => t!("snooze-menu-title-reschedule"),
        }
    }

    /// The button under the calendar.
    fn confirm(self) -> SharedString {
        match self {
            Purpose::Snooze | Purpose::Remind => t!("snooze-menu-confirm"),
            Purpose::SendLater => t!("snooze-menu-confirm-send-later"),
            Purpose::Reschedule => t!("snooze-menu-confirm-reschedule"),
        }
    }

    /// Only a snooze can wait for a reply (a reminder always does).
    fn has_switch(self) -> bool {
        self == Purpose::Snooze
    }

    /// The times at the top of the list.
    fn times(self) -> Vec<SnoozeChoice> {
        match self {
            Purpose::Snooze | Purpose::Remind => quick_times(),
            Purpose::SendLater | Purpose::Reschedule => Nimbra::send_later_choices()
                .into_iter()
                .map(|(label, hint, at)| SnoozeChoice {
                    icon: "clock",
                    label,
                    hint,
                    until_ms: at,
                    no_reply: false,
                })
                .collect(),
        }
    }
}

#[derive(Clone, Copy, PartialEq)]
pub(super) enum Mode {
    List,
    /// A month (its first day) to pick a day from, with the hours open below it or not.
    Calendar(NaiveDate, bool),
}

impl Mode {
    /// How tall the menu is with `rows` times, and the reply switch under them or not. The
    /// list's height holds the field and the row under it whatever is typed: a pop-up is
    /// never resized once open (`popup::open`).
    fn height(self, rows: usize, switch: bool) -> f32 {
        match self {
            Mode::List => {
                CHROME
                    + HEADER
                    + QUERY_ROW
                    + QUERY_GAP
                    + GUESS_ROW
                    + DIVIDER
                    + rows as f32 * ROW
                    + DIVIDER
                    + ROW
                    + if switch { DIVIDER + ROW } else { 0. }
            }
            Mode::Calendar(_, hours) => {
                CHROME
                    + CAL_HEAD
                    + CAL_DAYS
                    + 6. * CELL
                    + DIVIDER
                    + TIME_ROW
                    + if hours {
                        FIELD + CHIP_GAP + TIME_GRID
                    } else {
                        0.
                    }
                    + CAL_FOOT
            }
        }
    }
}

/// How a time reads in the menu: the weekday and time within the week, the date after that,
/// with the year when it is not this one.
fn when_text(when: chrono::DateTime<Local>) -> String {
    let now = Local::now();
    let days = (when.date_naive() - now.date_naive()).num_days();
    match days {
        0 => t!(
            "snooze-menu-today",
            time = crate::when::local(when, crate::when::TIME)
        )
        .to_string(),
        1..=6 => crate::when::local(when, crate::when::WEEKDAY_TIME),
        _ if when.year() == now.year() => crate::when::local(when, crate::when::WEEKDAY_DAY_TIME),
        _ => crate::when::local(when, crate::when::LONG),
    }
}

fn choice(icon: &'static str, label: SharedString, when: chrono::DateTime<Local>) -> SnoozeChoice {
    SnoozeChoice {
        icon,
        label: label.to_string(),
        hint: when_text(when),
        until_ms: when.timestamp_millis(),
        no_reply: false,
    }
}

/// The quick times: later today, tomorrow morning and evening, the weekend, next week
/// (`snooze::quick_times`), as the menu shows them.
pub(super) fn quick_times() -> Vec<SnoozeChoice> {
    use nimbra_core::snooze::Quick;
    nimbra_core::snooze::quick_times(Local::now())
        .into_iter()
        .map(|(kind, when)| match kind {
            Quick::LaterToday => choice("clock", t!("snooze-menu-later-today"), when),
            Quick::InThreeHours => choice("clock", t!("snooze-menu-in-three-hours"), when),
            Quick::Tomorrow => choice("calendar", t!("snooze-menu-tomorrow"), when),
            Quick::TomorrowEvening => choice("calendar", t!("snooze-menu-tomorrow-evening"), when),
            Quick::ThisWeekend => choice("calendar", t!("snooze-menu-this-weekend"), when),
            Quick::NextWeek => choice("calendar", t!("snooze-menu-next-week"), when),
        })
        .collect()
}

/// When a day picked in the calendar comes back: at the time chosen under it. None for a
/// time already gone by.
fn day_time(date: NaiveDate, time: (u32, u32)) -> Option<chrono::DateTime<Local>> {
    nimbra_core::snooze::day_time(date, time, Local::now())
}

// A time typed in (the engine's: both apps read them the same way).
use nimbra_core::snooze::parse_time;

/// The day the calendar starts on: today if the time is still ahead today, else tomorrow.
fn first_open_day(time: (u32, u32)) -> NaiveDate {
    nimbra_core::snooze::first_open_day(time, Local::now())
}

/// "9:00 AM", or "09:00" on a 24-hour Mac.
fn time_text((hour, minute): (u32, u32)) -> String {
    crate::when::clock(hour, minute, crate::when::TIME)
}

/// A place in the calendar the keyboard stops on, in the order Tab goes through them.
#[derive(Clone, Copy, PartialEq, Debug)]
pub(super) enum Stop {
    /// The month before (only from this month on).
    Prev,
    /// The month after.
    Next,
    /// The days: one stop, the arrows move the picked day.
    Grid,
    /// The Time row, which opens and folds the hours.
    Time,
    /// The field to type any time in (while the hours are open).
    Typed,
    /// The hours: one stop, the arrows move between them.
    Hours,
    /// Quick times, back to the list.
    Quick,
    /// Snooze or Schedule.
    Confirm,
}

/// The calendar's stops as it shows them: Prev only while there is a month to go back to,
/// the field and the hours only while they are open, the button only once it can be pressed.
fn stops(can_go_back: bool, hours: bool, ready: bool) -> Vec<Stop> {
    let mut all = Vec::with_capacity(8);
    if can_go_back {
        all.push(Stop::Prev);
    }
    all.extend([Stop::Next, Stop::Grid, Stop::Time]);
    if hours {
        all.extend([Stop::Typed, Stop::Hours]);
    }
    all.push(Stop::Quick);
    if ready {
        all.push(Stop::Confirm);
    }
    all
}

/// The stop `by` (1 for Tab, -1 for Shift-Tab) after `from`, round the end. From a stop
/// that is not there (gone since), Tab starts at the days.
fn step_stop(all: &[Stop], from: Stop, by: i32) -> Stop {
    let Some(at) = all.iter().position(|s| *s == from) else {
        return Stop::Grid;
    };
    let n = all.len() as i32;
    all[(at as i32 + by).rem_euclid(n) as usize]
}

/// The day `by` days on from `day`, never before `today` (a day gone by can't be picked).
fn moved_day(day: NaiveDate, by: i64, today: NaiveDate) -> NaiveDate {
    (day + Days::days(by)).max(today)
}

/// The same day `by` months on (the month's last day when it is shorter), never before
/// `today`.
fn moved_month(day: NaiveDate, by: i32, today: NaiveDate) -> NaiveDate {
    let months = chrono::Months::new(by.unsigned_abs());
    let moved = if by >= 0 {
        day.checked_add_months(months)
    } else {
        day.checked_sub_months(months)
    };
    moved.unwrap_or(day).max(today)
}

/// The Monday (`end` false) or Sunday (`end` true) of `day`'s week, never before `today`.
fn week_edge(day: NaiveDate, end: bool, today: NaiveDate) -> NaiveDate {
    let from_monday = day.weekday().num_days_from_monday() as i64;
    let by = if end { 6 - from_monday } else { -from_monday };
    moved_day(day, by, today)
}

/// The first day of `day`'s month.
fn month_of(day: NaiveDate) -> NaiveDate {
    day.with_day(1).unwrap_or(day)
}

/// The hour `by` chips on from `hour` (← and → by one, ↑ and ↓ by a row of four), kept
/// within the hours offered.
fn moved_hour(hour: u32, by: i32) -> u32 {
    (hour as i32 + by).clamp(*HOURS.start() as i32, *HOURS.end() as i32) as u32
}

/// The quarter hour after (`by` 1) or before (-1) `time`, round midnight: ↑ and ↓ in the
/// time field.
fn stepped_time((hour, minute): (u32, u32), by: i32) -> (u32, u32) {
    let now = (hour * 60 + minute) as i32;
    let next = if by > 0 {
        (now / 15 + 1) * 15
    } else {
        (now + 14) / 15 * 15 - 15
    };
    let next = next.rem_euclid(24 * 60) as u32;
    (next / 60, next % 60)
}

/// A parsed snooze guess shown at the top of the list.
#[derive(Clone)]
pub(in crate::app) struct Guess {
    pub(in crate::app) choice: SnoozeChoice,
    /// Exact calendar date & time shown on the second line under `choice.label`.
    pub(in crate::app) subtitle: String,
}

impl Guess {
    /// What `text` (trimmed, not empty) reads as at `now`, if it is a time still ahead.
    fn of(text: &str, now: chrono::DateTime<Local>) -> Option<Guess> {
        let parsed = parse::parse(text, now)?;
        Some(Guess {
            choice: SnoozeChoice {
                icon: "clock",
                label: parsed.label,
                hint: parse::guess_hint(parsed.when, now),
                until_ms: parsed.when.timestamp_millis(),
                no_reply: false,
            },
            subtitle: parse::guess_subtitle(parsed.when, now),
        })
    }
}

pub(super) struct SnoozeMenu {
    owner: gpui::WeakEntity<Nimbra>,
    purpose: Purpose,
    mode: Mode,
    pub(in crate::app) choices: Vec<SnoozeChoice>,
    /// Smart time input at the top of `Mode::List` (e.g. `mon`, `t`, `4pm`, `7d`, `10min`).
    query: gpui::Entity<crate::input::TextInput>,
    /// Whether `query` is empty (trimmed).
    query_empty: bool,
    /// What `query` was understood as, shown first and selected when present.
    pub(in crate::app) guess: Option<Guess>,
    _query_typing: gpui::Subscription,
    /// Come back only if nobody replied (a reminder).
    alert: bool,
    /// The time a day picked in the calendar comes back at (hour, minute).
    time: (u32, u32),
    /// The day picked in the calendar; the Snooze button under it confirms.
    day: NaiveDate,
    /// Where any time can be typed (while the hours are open).
    typed: gpui::Entity<crate::input::TextInput>,
    /// What is typed there is not a time.
    typed_bad: bool,
    _typing: gpui::Subscription,
    /// The row lit for the keyboard: the guessed time (if any), the quick times, Pick a date,
    /// then the switch (Snooze). `None` when something unrecognized is typed and the user has
    /// not moved into the list.
    pub(in crate::app) sel: Option<usize>,
    /// Where the keyboard is in the calendar, and whether it shows (once a key moved it:
    /// a click hides it again).
    stop: Stop,
    ring: bool,
    /// The hour the keyboard is on while the hours are the stop.
    chip: u32,
    /// The calendar's month, time and hours, when they scroll (a short window).
    scroll: gpui::ScrollHandle,
    dark: bool,
    focus: gpui::FocusHandle,
    was_active: bool,
    opened: std::time::Instant,
    _activation: gpui::Subscription,
}

impl SnoozeMenu {
    fn guess_offset(&self) -> usize {
        usize::from(self.guess.is_some())
    }

    fn pick_date_index(&self) -> usize {
        self.guess_offset() + self.choices.len()
    }

    fn rows(&self) -> usize {
        self.guess_offset() + self.choices.len() + 1 + usize::from(self.purpose.has_switch())
    }

    fn query_changed(&mut self, cx: &mut Context<Self>) {
        let text = self.query.read(cx).text();
        let trimmed = text.trim();
        let was_empty = self.query_empty;
        self.query_empty = trimmed.is_empty();
        if self.query_empty {
            self.guess = None;
            // Emptied: back to the first time. Still empty (spaces): the lit row stays.
            if !was_empty {
                self.sel = Some(0);
            }
        } else {
            self.guess = Guess::of(trimmed, Local::now());
            // The guess is lit first; text that is not a time lights nothing, so Enter
            // doesn't pick Later today for it.
            self.sel = self.guess.is_some().then_some(0);
        }
        cx.notify();
    }

    /// The guess picked (Enter, a click): what is typed is read again now, and taken as it
    /// reads now. A guess whose time went by while the menu was open (4pm, typed at 3:59)
    /// is not taken: the row shows what the text means now instead, for another Enter.
    fn pick_guess(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let Some(shown) = self.guess.as_ref() else {
            return;
        };
        let now = Local::now();
        let still_ahead = shown.choice.until_ms > now.timestamp_millis();
        let text = self.query.read(cx).text();
        match Guess::of(text.trim(), now) {
            Some(fresh) if still_ahead => self.pick(fresh.choice, window, cx),
            _ => self.query_changed(cx),
        }
    }

    fn clear_query(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        self.query
            .update(cx, |input, cx| input.set(String::new(), 0, cx));
        self.query_empty = true;
        self.guess = None;
        self.sel = Some(0);
        window.focus(&self.query.focus_handle(cx), cx);
        cx.notify();
    }

    fn step_list(&mut self, delta: isize, cx: &mut Context<Self>) {
        crate::ui::set_keyboard_focus(true);
        let n = self.rows();
        if n == 0 {
            return;
        }
        self.sel = Some(match self.sel {
            Some(at) => (at as isize + delta).rem_euclid(n as isize) as usize,
            None if delta >= 0 => 0,
            None => n - 1,
        });
        cx.notify();
    }

    fn list_enter(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        if let Some(sel) = self.sel {
            self.ring = true;
            self.activate(sel, window, cx);
        }
    }

    fn pick(&mut self, choice: SnoozeChoice, window: &mut Window, cx: &mut Context<Self>) {
        let (alert, purpose) = (self.alert, self.purpose);
        window.remove_window();
        self.owner
            .update(cx, |owner, cx| match purpose {
                Purpose::Snooze => owner.snooze_picked(choice, alert, cx),
                Purpose::Remind => owner.snooze_picked(choice, true, cx),
                Purpose::SendLater => owner.send_later_picked(choice.until_ms, cx),
                Purpose::Reschedule => owner.reschedule_picked(choice.until_ms, cx),
            })
            .ok();
    }

    fn calendar(
        &mut self,
        month: NaiveDate,
        hours: bool,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        let (origin, purpose) = (window.bounds().origin, self.purpose);
        let display = crate::popup::display_of(window, cx);
        let keys = self.ring.then_some(self.stop);
        let old = window.window_handle().window_id();
        window.remove_window();
        self.owner
            .update(cx, |owner, cx| {
                owner.snooze_keys = keys;
                owner.reopen_snooze_window(
                    old,
                    origin,
                    display,
                    Mode::Calendar(month, hours),
                    purpose,
                    cx,
                )
            })
            .ok();
    }

    /// The moment the calendar's day and time make, if it is still ahead.
    fn chosen(&self) -> Option<chrono::DateTime<Local>> {
        day_time(self.day, self.time)
    }

    /// Snoozes (or schedules) for the day and time picked in the calendar; nothing while
    /// that time is already gone.
    fn confirm(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        // What is typed in the time field and isn't a time is not taken for one.
        if self.typed_bad {
            return;
        }
        let Some(when) = self.chosen() else {
            return;
        };
        let picked = SnoozeChoice {
            icon: "calendar",
            label: crate::when::day(self.day, crate::when::FULL_DAY),
            hint: when_text(when),
            until_ms: when.timestamp_millis(),
            no_reply: false,
        };
        self.pick(picked, window, cx);
    }

    /// A day clicked in the calendar: picked, not yet snoozed.
    fn set_day(&mut self, day: NaiveDate, cx: &mut Context<Self>) {
        self.day = day;
        self.owner
            .update(cx, |owner, _| owner.snooze_day = Some(day))
            .ok();
        cx.notify();
    }

    /// Something typed in the time field: the time follows it while it reads as one.
    fn typed_time(&mut self, cx: &mut Context<Self>) {
        let text = self.typed.read(cx).text();
        match parse_time(&text) {
            Some(time) => {
                self.time = time;
                self.typed_bad = false;
                self.owner
                    .update(cx, |owner, _| owner.snooze_time = time)
                    .ok();
            }
            None => self.typed_bad = !text.trim().is_empty(),
        }
        cx.notify();
    }

    /// A time picked under the calendar: kept for next time, and the hours fold away.
    fn set_time(
        &mut self,
        month: NaiveDate,
        time: (u32, u32),
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        self.owner
            .update(cx, |owner, _| owner.snooze_time = time)
            .ok();
        self.calendar(month, false, window, cx);
    }

    /// ↑ or ↓ in the time field: the quarter hour after or before, written in it.
    fn step_typed(&mut self, by: i32, cx: &mut Context<Self>) {
        let time = stepped_time(self.time, by);
        let text = time_text(time);
        let end = text.len();
        self.typed.update(cx, |field, cx| field.set(text, end, cx));
        self.time = time;
        self.typed_bad = false;
        self.owner
            .update(cx, |owner, _| owner.snooze_time = time)
            .ok();
        cx.notify();
    }

    /// From the calendar back to the quick times (on Pick a date, if the keyboard came).
    fn back(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        let (origin, purpose) = (window.bounds().origin, self.purpose);
        let display = crate::popup::display_of(window, cx);
        let keys = self.ring.then_some(Stop::Grid);
        let old = window.window_handle().window_id();
        window.remove_window();
        self.owner
            .update(cx, |owner, cx| {
                owner.snooze_keys = keys;
                owner.reopen_snooze_window(old, origin, display, Mode::List, purpose, cx)
            })
            .ok();
    }

    fn toggle_alert(&mut self, cx: &mut Context<Self>) {
        self.alert = !self.alert;
        let alert = self.alert;
        self.owner
            .update(cx, |owner, _| owner.snooze_alert = alert)
            .ok();
        cx.notify();
    }

    fn activate(&mut self, index: usize, window: &mut Window, cx: &mut Context<Self>) {
        let offset = self.guess_offset();
        if offset == 1 && index == 0 {
            self.pick_guess(window, cx);
        } else if let Some(choice) = index
            .checked_sub(offset)
            .and_then(|i| self.choices.get(i))
            .cloned()
        {
            self.pick(choice, window, cx);
        } else if index == self.pick_date_index() {
            let today = Local::now().date_naive();
            self.calendar(today.with_day(1).unwrap_or(today), false, window, cx);
        } else if self.purpose.has_switch() {
            self.toggle_alert(cx);
        }
    }

    fn dismiss(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        window.remove_window();
        self.owner
            .update(cx, |owner, _| owner.snooze_window = None)
            .ok();
    }

    /// The keyboard to `stop` (the time field takes the keys itself), its ring showing.
    fn focus_stop(&mut self, stop: Stop, window: &mut Window, cx: &mut Context<Self>) {
        self.stop = stop;
        self.ring = true;
        if stop == Stop::Typed {
            window.focus(&self.typed.focus_handle(cx), cx);
        } else {
            window.focus(&self.focus, cx);
        }
        cx.notify();
    }

    /// Tab (`by` 1) or Shift-Tab (-1) in the calendar.
    fn tab(&mut self, by: i32, window: &mut Window, cx: &mut Context<Self>) {
        let Mode::Calendar(first, hours) = self.mode else {
            return;
        };
        let all = stops(self.can_go_back(first), hours, self.chosen().is_some());
        let next = if self.ring {
            step_stop(&all, self.stop, by)
        } else {
            // The first Tab shows where the keyboard already is.
            self.stop
        };
        self.focus_stop(next, window, cx)
    }

    /// Whether the month before `first` can be shown: not before this month.
    fn can_go_back(&self, first: NaiveDate) -> bool {
        let today = Local::now().date_naive();
        first > month_of(today)
    }

    /// The day the keyboard is on in the month shown: the picked day, or the month's first
    /// open day while the picked one is in another month.
    fn cursor(&self, first: NaiveDate) -> NaiveDate {
        if month_of(self.day) == first {
            self.day
        } else {
            first.max(Local::now().date_naive())
        }
    }

    /// An arrow, Page Up or Down, Home or End on the days: the day picked moves, and the
    /// month shown follows it.
    fn move_day(
        &mut self,
        key: &str,
        first: NaiveDate,
        hours: bool,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        let today = Local::now().date_naive();
        let from = self.cursor(first);
        let day = match key {
            "left" => moved_day(from, -1, today),
            "right" => moved_day(from, 1, today),
            "up" => moved_day(from, -7, today),
            "down" => moved_day(from, 7, today),
            "pageup" => moved_month(from, -1, today),
            "pagedown" => moved_month(from, 1, today),
            "home" => week_edge(from, false, today),
            "end" => week_edge(from, true, today),
            _ => return,
        };
        self.ring = true;
        self.set_day(day, cx);
        if month_of(day) != first {
            self.calendar(month_of(day), hours, window, cx);
        }
    }

    /// Space on a stop: what a click on it does. Return on the hours too.
    fn press(
        &mut self,
        first: NaiveDate,
        hours: bool,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        match self.stop {
            Stop::Prev => {
                if let Some(prev) = first.checked_sub_months(chrono::Months::new(1)) {
                    self.calendar(prev, hours, window, cx)
                }
            }
            Stop::Next => {
                if let Some(next) = first.checked_add_months(chrono::Months::new(1)) {
                    self.calendar(next, hours, window, cx)
                }
            }
            Stop::Grid => {
                let day = self.cursor(first);
                self.set_day(day, cx)
            }
            Stop::Time => {
                // Opening them, the keyboard goes on to the field to type a time in.
                self.stop = if hours { Stop::Time } else { Stop::Typed };
                self.calendar(first, !hours, window, cx)
            }
            Stop::Typed => {}
            Stop::Hours => {
                self.stop = Stop::Time;
                let hour = self.chip;
                self.set_time(first, (hour, 0), window, cx)
            }
            Stop::Quick => self.back(window, cx),
            Stop::Confirm => self.confirm(window, cx),
        }
    }

    fn key(&mut self, event: &gpui::KeyDownEvent, window: &mut Window, cx: &mut Context<Self>) {
        let keystroke = &event.keystroke;
        let key = keystroke.key.as_str();
        let shift = keystroke.modifiers.shift;
        // The text fields take their own keys (Tab, the arrows and Return come back from them
        // as InputEvents); Esc still dismisses or goes back from there.
        let in_field = self.typed.focus_handle(cx).is_focused(window)
            || self.query.focus_handle(cx).is_focused(window);
        if in_field && key != "escape" {
            return;
        }
        if keystroke.modifiers.platform || keystroke.modifiers.control || keystroke.modifiers.alt {
            return;
        }
        match self.mode {
            Mode::List => match key {
                "escape" => self.dismiss(window, cx),
                "down" | "tab" if !(key == "tab" && shift) => self.step_list(1, cx),
                "up" | "tab" => self.step_list(-1, cx),
                "enter" | "space" => self.list_enter(window, cx),
                // → opens Pick a date, as a submenu opens.
                "right" if self.sel == Some(self.pick_date_index()) => self.list_enter(window, cx),
                _ => return,
            },
            Mode::Calendar(first, hours) => match key {
                // One step back: to the quick times.
                "escape" | "backspace" => {
                    self.ring = self.ring || key == "escape";
                    self.back(window, cx)
                }
                "tab" => self.tab(if shift { -1 } else { 1 }, window, cx),
                "enter" if self.stop == Stop::Hours => self.press(first, hours, window, cx),
                "enter" => {
                    if self.stop == Stop::Grid {
                        let day = self.cursor(first);
                        self.set_day(day, cx);
                    }
                    self.confirm(window, cx)
                }
                "space" => {
                    self.ring = true;
                    self.press(first, hours, window, cx)
                }
                "left" | "right" | "up" | "down" | "pageup" | "pagedown" | "home" | "end"
                    if self.stop == Stop::Grid =>
                {
                    self.move_day(key, first, hours, window, cx)
                }
                // The month shown moves with Page Up and Down from anywhere.
                "pageup" | "pagedown" => {
                    self.stop = Stop::Grid;
                    self.move_day(key, first, hours, window, cx)
                }
                "left" | "right" | "up" | "down" if self.stop == Stop::Hours => {
                    let by = match key {
                        "left" => -1,
                        "right" => 1,
                        "up" => -4,
                        _ => 4,
                    };
                    self.chip = moved_hour(self.chip, by);
                    self.ring = true;
                    cx.notify();
                }
                _ => return,
            },
        }
        cx.stop_propagation();
    }

    fn list(&self, t: &Theme, window: &Window, cx: &mut Context<Self>) -> Div {
        let hover = t.hover;
        let field = self.query.read(cx).focus_handle(cx);
        let field_focused = field.is_focused(window);
        let offset = self.guess_offset();
        let row = |index: usize| {
            let lit = self.sel == Some(index);
            div()
                .id(("snooze-row", index))
                .role(gpui::Role::MenuItem)
                .aria_position_in_set(index + 1)
                .aria_size_of_set(self.rows())
                // The row the keys are on is said as focused while the input holds focus.
                .when(lit, |d| d.aria_active_descendant_of(&field))
                .flex()
                .flex_none()
                .items_center()
                .gap(dp(10.))
                .h(dp(ROW))
                .px(dp(10.))
                .rounded(dp(8.))
                .cursor_pointer()
                .when(lit, |d| d.bg(hover))
                // Where the keys are, once they moved it: the list's edge.
                .when(lit && crate::ui::keyboard_focus(), |d| {
                    d.relative().child(crate::ui::focus_edge(t, 8.))
                })
                .on_hover(cx.listener(move |this, hovered: &bool, _, cx| {
                    if *hovered && (crate::ui::set_keyboard_focus(false) || this.sel != Some(index))
                    {
                        this.sel = Some(index);
                        cx.notify();
                    }
                }))
        };
        let divider = || {
            div()
                .flex_none()
                .h(dp(DIVIDER))
                .flex()
                .items_center()
                .px(dp(4.))
                .child(div().h(dp(1.)).w_full().bg(t.border))
        };
        // Framed as the app's other search fields are.
        let query_box = crate::ui::search_frame(t, false, field_focused)
            .flex_none()
            .h(dp(QUERY_ROW))
            .mx(dp(4.))
            .mb(dp(QUERY_GAP))
            .child(icon(
                "clock",
                14.,
                if self.guess.is_some() {
                    t.violet
                } else {
                    t.text3
                },
            ))
            .child(div().flex_1().min_w(dp(0.)).child(self.query.clone()))
            .when(!self.query_empty, |d| {
                d.child(
                    div()
                        .id("snooze-query-clear")
                        .a11y_button(t!("search-clear"))
                        .flex()
                        .flex_none()
                        .items_center()
                        .justify_center()
                        .size(dp(18.))
                        .rounded(dp(9.))
                        .cursor_pointer()
                        .hover(move |s| s.bg(t.selected))
                        .child(icon("x", 12., t.text3))
                        .on_click(cx.listener(|this, _, window, cx| this.clear_query(window, cx))),
                )
            });
        // Under the field, always the same height: the guess, or what can be typed.
        let hint = t!(
            "snooze-menu-type-hint",
            examples = parse::examples(false, Local::now())
        );
        let slot = match self.guess.as_ref() {
            Some(guess) => {
                let lit = self.sel == Some(0);
                div()
                    // Keyed by the time: a new guess is a new row, so a screen reader on
                    // the field says it as it changes.
                    .id(("snooze-guess", guess.choice.until_ms as usize))
                    .role(gpui::Role::MenuItem)
                    .aria_position_in_set(1)
                    .aria_size_of_set(self.rows())
                    .aria_label(guess.choice.label.clone())
                    .aria_description(guess.subtitle.clone())
                    .when(lit, |d| d.aria_active_descendant_of(&field))
                    .relative()
                    .flex()
                    .flex_none()
                    .items_center()
                    .gap(dp(10.))
                    .h(dp(GUESS_ROW))
                    .px(dp(10.))
                    .rounded(dp(8.))
                    .cursor_pointer()
                    .when(lit, |d| {
                        d.bg(t.selected).child(crate::ui::focus_edge(t, 8.))
                    })
                    .on_hover(cx.listener(|this, hovered: &bool, _, cx| {
                        if *hovered && (crate::ui::set_keyboard_focus(false) || this.sel != Some(0))
                        {
                            this.sel = Some(0);
                            cx.notify();
                        }
                    }))
                    .on_click(cx.listener(|this, _, window, cx| this.pick_guess(window, cx)))
                    .child(icon("clock", 16., t.violet))
                    .child(
                        div()
                            .flex_1()
                            .min_w(dp(0.))
                            .flex()
                            .flex_col()
                            .child(
                                div()
                                    .font_weight(FontWeight::MEDIUM)
                                    .text_color(t.text)
                                    .truncate()
                                    .child(guess.choice.label.clone()),
                            )
                            .child(meta(guess.subtitle.clone(), t.accent_text).truncate()),
                    )
                    .when(lit, |d| d.child(kbd(t, "↵")))
                    .into_any_element()
            }
            // Typed, and not a time: said as it appears.
            None if !self.query_empty => {
                let not_a_time = t!("snooze-menu-not-a-time");
                div()
                    .id("snooze-not-a-time")
                    .role(gpui::Role::Status)
                    .aria_label(SharedString::from(format!("{not_a_time}. {hint}")))
                    .aria_live(gpui::Live::Polite)
                    .flex()
                    .flex_col()
                    .flex_none()
                    .justify_center()
                    .h(dp(GUESS_ROW))
                    .px(dp(10.))
                    .child(meta(not_a_time, t.error).truncate())
                    .child(meta(hint, t.text3).truncate())
                    .into_any_element()
            }
            None => div()
                .flex()
                .flex_none()
                .items_center()
                .h(dp(GUESS_ROW))
                .px(dp(10.))
                .child(meta(hint, t.text3).line_clamp(2))
                .into_any_element(),
        };
        let times = self.choices.iter().enumerate().map(|(i, c)| {
            let index = offset + i;
            let picked = c.clone();
            row(index)
                .aria_label(c.label.clone())
                .aria_description(c.hint.clone())
                .child(icon(c.icon, 16., t.violet))
                .child(div().flex_1().child(c.label.clone()))
                .child(meta(c.hint.clone(), t.text3))
                .on_click(
                    cx.listener(move |this, _, window, cx| this.pick(picked.clone(), window, cx)),
                )
        });
        let pick_date = self.pick_date_index();
        let alert_row = pick_date + 1;
        let on = self.alert;
        // The switch: a pill with a knob, lit when on.
        let switch = div()
            .flex_none()
            .w(dp(30.))
            .h(dp(18.))
            .p(dp(2.))
            .rounded(dp(9.))
            .bg(if on { t.violet } else { t.border_strong })
            .child(
                div()
                    .size(dp(14.))
                    .rounded(dp(7.))
                    .bg(gpui::white())
                    .ml(dp(if on { 12. } else { 0. })),
            );
        div()
            .flex()
            .flex_col()
            .child(
                div()
                    .flex_none()
                    .h(dp(HEADER))
                    .flex()
                    .items_center()
                    .px(dp(10.))
                    .child(meta(self.purpose.title(), t.text3)),
            )
            .child(query_box)
            .child(slot)
            .child(divider())
            .children(times)
            .child(divider())
            .child(
                row(pick_date)
                    .aria_label(t!("snooze-menu-pick-date"))
                    .child(icon("calendar", 16., t.text2))
                    .child(div().flex_1().child(t!("snooze-menu-pick-date")))
                    .child(icon("next", 14., t.text3))
                    .on_click(
                        cx.listener(move |this, _, window, cx| {
                            this.activate(pick_date, window, cx)
                        }),
                    ),
            )
            .when(self.purpose.has_switch(), |d| {
                d.child(divider()).child(
                    row(alert_row)
                        .role(gpui::Role::MenuItemCheckBox)
                        .aria_label(t!("snooze-menu-no-reply"))
                        .aria_toggled(if on {
                            gpui::Toggled::True
                        } else {
                            gpui::Toggled::False
                        })
                        .child(icon("bell", 16., t.amber))
                        .child(div().flex_1().child(t!("snooze-menu-no-reply")))
                        .child(switch)
                        .on_click(cx.listener(|this, _, _, cx| this.toggle_alert(cx))),
                )
            })
    }

    /// `listening`: a screen reader is on (`Window::is_a11y_active`), so the days' whole
    /// dates are formatted for it.
    fn month(
        &self,
        first: NaiveDate,
        hours: bool,
        listening: bool,
        t: &Theme,
        cx: &mut Context<Self>,
    ) -> Div {
        let time = self.time;
        let today = Local::now().date_naive();
        let (hover, selected) = (t.hover, t.selected);
        let prev = first
            .checked_sub_months(chrono::Months::new(1))
            .unwrap_or(first);
        let next = first
            .checked_add_months(chrono::Months::new(1))
            .unwrap_or(first);
        // Not before this month.
        let can_go_back = self.can_go_back(first);
        // The keyboard's ring: on the stop it is on, once a key has moved it.
        let on = |stop: Stop| self.ring && self.stop == stop;
        // Where the keys are, said as focused while the menu has the keyboard.
        let here = |stop: Stop| self.stop == stop;
        let (accent, clear) = (t.violet, gpui::transparent_black());
        let ring = move |lit: bool| if lit { accent } else { clear };
        let cursor = self.cursor(first);
        let nav = |id: &'static str, name: &'static str, enabled: bool, stop: Stop| {
            div()
                .id(id)
                .a11y_button(if stop == Stop::Prev {
                    t!("actions-snooze-previous-month-a11y")
                } else {
                    t!("actions-snooze-next-month-a11y")
                })
                .when(here(stop), |d| d.aria_active_descendant())
                .when(!enabled, |d| d.aria_disabled(true))
                .border_1()
                .border_color(ring(on(stop)))
                .flex()
                .flex_none()
                .items_center()
                .justify_center()
                .size(dp(26.))
                .rounded(dp(7.))
                .child(icon(name, 14., if enabled { t.text2 } else { t.faint }))
                .when(enabled, |d| d.cursor_pointer().hover(move |s| s.bg(hover)))
        };
        // Weeks start on Monday; six rows hold every month.
        let lead = first.weekday().num_days_from_monday() as i64;
        let start = first - Days::days(lead);
        let cells = (0..42).map(|i| {
            let date = start + Days::days(i);
            let inside = date.month() == first.month();
            let open = date >= today;
            let is_today = date == today;
            let picked_day = date == self.day;
            let mut cell = div()
                .id(("snooze-day", i as usize))
                .role(gpui::Role::Button)
                // The whole date, formatted only while a screen reader listens.
                .when(listening, |d| {
                    d.aria_label(crate::when::day(date, crate::when::FULL_WEEKDAY_DAY_MONTH))
                })
                .aria_selected(picked_day)
                .when(here(Stop::Grid) && date == cursor, |d| {
                    d.aria_active_descendant()
                })
                .flex()
                .flex_none()
                .items_center()
                .justify_center()
                .size(dp(CELL))
                .rounded(dp(CELL / 2.))
                .child(
                    div()
                        .relative()
                        .flex()
                        .items_center()
                        .justify_center()
                        .size(dp(30.))
                        .rounded(dp(15.))
                        // The keyboard's ring, drawn from the day's own circle so it sits
                        // around it evenly (the cell's width is not a whole number).
                        .when(on(Stop::Grid) && date == cursor, |d| {
                            d.child(
                                div()
                                    .absolute()
                                    .top(dp(-3.))
                                    .left(dp(-3.))
                                    .size(dp(36.))
                                    .rounded(dp(18.))
                                    .border_2()
                                    .border_color(accent),
                            )
                        })
                        .when(is_today && !picked_day, |d| {
                            d.border_1().border_color(t.violet)
                        })
                        .when(picked_day, |d| d.bg(t.violet))
                        .text_color(if picked_day {
                            gpui::white()
                        } else if !open {
                            t.faint
                        } else if inside {
                            t.text
                        } else {
                            t.text3
                        })
                        .child(date.day().to_string()),
                );
            if open {
                cell = cell
                    .cursor_pointer()
                    .when(!picked_day, |d| {
                        d.hover(move |s| s.bg(hover).rounded(dp(8.)))
                    })
                    .on_click(cx.listener(move |this, _, _, cx| this.set_day(date, cx)));
            }
            cell
        });
        // The month, the time and the hours scroll when the window is too short for them;
        // the buttons under them always show.
        let days = div()
            .id("snooze-calendar")
            .flex()
            .flex_col()
            .size_full()
            .overflow_y_scroll()
            .track_scroll(&self.scroll)
            .child(
                div()
                    .flex_none()
                    .h(dp(CAL_HEAD))
                    .flex()
                    .items_center()
                    .gap(dp(4.))
                    .px(dp(4.))
                    .child(nav("snooze-prev", "back", can_go_back, Stop::Prev).when(
                        can_go_back,
                        |d| {
                            d.on_click(cx.listener(move |this, _, window, cx| {
                                this.calendar(prev, hours, window, cx)
                            }))
                        },
                    ))
                    .child(
                        div()
                            .flex_1()
                            .text_center()
                            .font_weight(FontWeight::MEDIUM)
                            .child(crate::when::day(first, crate::when::MONTH_YEAR)),
                    )
                    .child(
                        nav("snooze-next", "next", true, Stop::Next).on_click(cx.listener(
                            move |this, _, window, cx| this.calendar(next, hours, window, cx),
                        )),
                    ),
            )
            .child(
                div().flex().flex_none().h(dp(CAL_DAYS)).children(
                    [
                        t!("snooze-menu-monday"),
                        t!("snooze-menu-tuesday"),
                        t!("snooze-menu-wednesday"),
                        t!("snooze-menu-thursday"),
                        t!("snooze-menu-friday"),
                        t!("snooze-menu-saturday"),
                        t!("snooze-menu-sunday"),
                    ]
                    .into_iter()
                    .map(|d| {
                        div()
                            .w(dp(CELL))
                            .flex()
                            .justify_center()
                            .child(meta(d, t.text3))
                    }),
                ),
            )
            .child(
                div()
                    .id("snooze-days")
                    .role(gpui::Role::Group)
                    .when(listening, |d| {
                        d.aria_label(crate::when::day(first, crate::when::MONTH_YEAR))
                    })
                    .flex()
                    .flex_wrap()
                    .w(dp(7. * CELL))
                    .children(cells),
            )
            .child(
                div()
                    .flex_none()
                    .h(dp(DIVIDER))
                    .flex()
                    .items_center()
                    .px(dp(4.))
                    .child(div().h(dp(1.)).w_full().bg(t.border)),
            )
            .child(
                div()
                    .id("snooze-time")
                    .a11y_button(t!("snooze-menu-time"))
                    .aria_value(time_text(time))
                    .aria_expanded(hours)
                    .when(here(Stop::Time), |d| d.aria_active_descendant())
                    .flex()
                    .flex_none()
                    .items_center()
                    .gap(dp(10.))
                    .h(dp(TIME_ROW))
                    // Its edges line up with the hours' grid below it.
                    .mx(dp(CHIP_INSET))
                    .px(dp(10.))
                    .rounded(dp(8.))
                    .border_1()
                    .border_color(ring(on(Stop::Time)))
                    .cursor_pointer()
                    .hover(move |s| s.bg(hover))
                    .when(hours, |d| d.bg(hover))
                    .child(icon("clock", 16., t.violet))
                    .child(div().flex_1().child(t!("snooze-menu-time")))
                    .child(div().text_color(t.text2).child(time_text(time)))
                    .child(icon(if hours { "up" } else { "down" }, 14., t.text3))
                    .on_click(cx.listener(move |this, _, window, cx| {
                        this.calendar(first, !hours, window, cx)
                    })),
            )
            .when(hours, |d| {
                d.child(
                    div()
                        .flex()
                        .flex_none()
                        .items_center()
                        .gap(dp(8.))
                        .h(dp(FIELD))
                        .mt(dp(CHIP_GAP))
                        .mx(dp(CHIP_INSET))
                        .px(dp(12.))
                        .rounded(dp(8.))
                        .text_size(dp(14.))
                        .border_1()
                        .border_color(if self.typed_bad {
                            t.rose
                        } else if on(Stop::Typed) {
                            accent
                        } else {
                            t.border_strong
                        })
                        .child(div().flex_1().child(self.typed.clone()))
                        .when(self.typed_bad, |d| {
                            d.child(meta(t!("snooze-menu-not-a-time"), t.error))
                        }),
                )
                .child(
                    div()
                        .flex()
                        .flex_wrap()
                        .flex_none()
                        .gap(dp(CHIP_GAP))
                        .py(dp(CHIP_GAP))
                        .px(dp(CHIP_INSET))
                        .children(HOURS.map(|hour| {
                            let chosen = time == (hour, 0);
                            let focused = on(Stop::Hours) && self.chip == hour;
                            // Formatted once: drawn, and the chip's name for a screen reader.
                            let shown = crate::when::clock(hour, 0, crate::when::HOUR);
                            div()
                                .id(("snooze-hour", hour as usize))
                                .a11y_button(shown.clone())
                                .aria_selected(chosen)
                                .when(here(Stop::Hours) && self.chip == hour, |d| {
                                    d.aria_active_descendant()
                                })
                                .flex()
                                .items_center()
                                .justify_center()
                                .w(dp((7. * CELL - 2. * CHIP_INSET - 3. * CHIP_GAP) / 4.))
                                .h(dp(CHIP))
                                .rounded(dp(7.))
                                .text_size(dp(12.))
                                .cursor_pointer()
                                .when(chosen, |d| d.bg(t.violet).text_color(gpui::white()))
                                .when(!chosen, |d| {
                                    d.border_1()
                                        .border_color(t.border)
                                        .text_color(t.text2)
                                        .hover(move |s| s.bg(hover))
                                })
                                // On the violet of the time picked, the ring is the text's
                                // colour.
                                .when(focused, |d| {
                                    d.border_2()
                                        .border_color(if chosen { t.text } else { accent })
                                        .when(!chosen, |d| d.text_color(t.text))
                                })
                                .child(shown)
                                .on_click(cx.listener(move |this, _, window, cx| {
                                    this.set_time(first, (hour, 0), window, cx)
                                }))
                        })),
                )
            });
        // What scrolls fades out at the edge it runs past, as the sidebar's list does.
        let fade = |edge| crate::erase::fade_at(edge, FADE, FADE, t.raised, self.scroll.clone());
        div()
            .flex()
            .flex_col()
            .flex_1()
            .min_h(dp(0.))
            .child(
                div()
                    .relative()
                    .flex_1()
                    .min_h(dp(0.))
                    .child(days)
                    .child(fade(crate::erase::Edge::Top))
                    .child(fade(crate::erase::Edge::Bottom)),
            )
            .child(
                div()
                    .flex_none()
                    .h(dp(CAL_FOOT))
                    .flex()
                    .items_center()
                    .justify_between()
                    .px(dp(4.))
                    .child(
                        // A secondary button the Snooze button's size, so the two line up.
                        div()
                            .id("snooze-quick")
                            .a11y_button(t!("snooze-menu-quick-times"))
                            .when(here(Stop::Quick), |d| d.aria_active_descendant())
                            .flex()
                            .flex_none()
                            .items_center()
                            .gap(dp(6.))
                            .h(dp(FOOT_BUTTON))
                            .pl(dp(10.))
                            .pr(dp(14.))
                            .rounded(dp(9.))
                            .bg(t.hover)
                            .border_1()
                            .border_color(if on(Stop::Quick) {
                                accent
                            } else {
                                t.border_strong
                            })
                            .cursor_pointer()
                            .hover(move |s| s.bg(selected))
                            .text_size(dp(12.))
                            .font_weight(FontWeight::SEMIBOLD)
                            .text_color(t.text)
                            .child(icon("back", 12., t.text2))
                            .child(t!("snooze-menu-quick-times"))
                            .press_soft()
                            .on_click(cx.listener(|this, _, window, cx| this.back(window, cx))),
                    )
                    .child({
                        let ready = self.chosen().is_some();
                        let label = if ready {
                            self.purpose.confirm()
                        } else {
                            t!("snooze-menu-pick-later")
                        };
                        let button = button(t, ButtonKind::Primary, &label, Some("↵"))
                            .text_size(dp(12.))
                            .h(dp(FOOT_BUTTON))
                            .py_0()
                            .id("snooze-confirm")
                            .a11y_button(label.clone())
                            .when(!ready, |d| d.aria_disabled(true))
                            .when(here(Stop::Confirm), |d| d.aria_active_descendant())
                            .press_soft()
                            .when(!ready, |d| d.opacity(0.5).cursor_default())
                            .when(ready, |d| {
                                d.on_click(
                                    cx.listener(|this, _, window, cx| this.confirm(window, cx)),
                                )
                            });
                        // Its ring sits just outside it, over the violet; a clear one keeps
                        // the button where it is when it doesn't show.
                        div()
                            .flex_none()
                            .mr(dp(-3.))
                            .p(dp(1.))
                            .rounded(dp(12.))
                            .border_2()
                            .border_color(ring(on(Stop::Confirm)))
                            .child(crate::ui::glow(button, "snooze-confirm", true))
                    }),
            )
    }
}

impl Render for SnoozeMenu {
    fn render(&mut self, window: &mut Window, cx: &mut Context<Self>) -> impl IntoElement {
        // Every window draws at the interface zoom.
        crate::ui::apply_zoom(window);
        let t = Theme::of(self.dark);
        let body = match self.mode {
            Mode::List => self.list(&t, window, cx),
            Mode::Calendar(first, hours) => {
                self.month(first, hours, window.is_a11y_active(), &t, cx)
            }
        };
        div()
            .id("snooze-menu")
            // A menu of times, or the calendar as a dialog; named by its title.
            .role(match self.mode {
                Mode::List => gpui::Role::Menu,
                Mode::Calendar(..) => gpui::Role::Dialog,
            })
            .aria_label(self.purpose.title())
            .track_focus(&self.focus)
            // While nothing is typed in the field, Space does what a click on the lit row
            // does (picks it, flips the switch), as before the field, instead of typing.
            .capture_key_down(cx.listener(|this, event: &gpui::KeyDownEvent, window, cx| {
                let k = &event.keystroke;
                let plain = !k.modifiers.shift
                    && !k.modifiers.platform
                    && !k.modifiers.control
                    && !k.modifiers.alt;
                if this.mode == Mode::List && this.query_empty && plain && k.key == "space" {
                    this.list_enter(window, cx);
                    cx.stop_propagation();
                }
            }))
            // → opens Pick a date when it is lit and nothing is typed: taken before the
            // field's own → (a key binding, so it comes before the key-down listeners).
            .capture_action(cx.listener(|this, _: &crate::input::Right, window, cx| {
                if this.mode == Mode::List
                    && this.query_empty
                    && this.sel == Some(this.pick_date_index())
                {
                    this.list_enter(window, cx);
                    cx.stop_propagation();
                }
            }))
            .on_key_down(cx.listener(|this, event: &gpui::KeyDownEvent, window, cx| {
                this.key(event, window, cx)
            }))
            // A click: the pointer is in charge again, and the keyboard's ring goes. In the
            // list, the keyboard stays in the field (where typing goes) instead of going to
            // the menu, which takes it on a click as it tracks focus.
            .on_mouse_down(
                gpui::MouseButton::Left,
                cx.listener(|this, _, window, cx| {
                    if this.mode == Mode::List {
                        window.focus(&this.query.focus_handle(cx), cx);
                        window.prevent_default();
                    }
                    if this.ring {
                        this.ring = false;
                        cx.notify();
                    }
                }),
            )
            .size_full()
            .p(dp(MENU_MARGIN))
            .font_family(crate::theme::SANS)
            .text_size(dp(13.))
            .line_height(dp(18.))
            .text_color(t.text)
            .child(
                div()
                    .flex()
                    .flex_col()
                    .size_full()
                    .p(dp(6.))
                    .rounded(dp(12.))
                    .bg(t.raised)
                    .border_1()
                    .border_color(t.border_strong)
                    .shadow(popup_shadows(&t))
                    .child(body),
            )
    }
}

impl Nimbra {
    /// Opens the Snooze menu for the open (or picked) threads: under the reader's Snooze
    /// button, or at `at` (window coordinates) when opened from somewhere else.
    pub(super) fn open_snooze(
        &mut self,
        at: Option<gpui::Point<gpui::Pixels>>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        self.open_snooze_in(at, Mode::List, fresh_menu_alert(), window, cx)
    }

    /// Remind me if no reply in the ⋯ menu: the Snooze menu where the ⋯ menu was, in the
    /// window it was opened in, as a reminder (no switch to make it a snooze).
    pub(super) fn open_remind_menu(&mut self, cx: &mut Context<Self>) {
        let Some(host) = self.more_from else {
            return;
        };
        let at = self
            .menu_anchors
            .borrow()
            .get(&(host.window_id(), Menu::More))
            .map(|&(_, bottom, right)| {
                gpui::point(to_screen(right - WIDTH), to_screen(bottom + 4.))
            });
        // After the ⋯ menu's click is done with, in the window it was in.
        let this = cx.weak_entity();
        cx.defer(move |cx| {
            host.update(cx, |_, window, cx| {
                this.update(cx, |n, cx| {
                    n.open_snooze_in(at, Mode::List, true, window, cx)
                })
            })
            .ok();
        });
    }

    /// The same, showing `mode` first, as a reminder (`alert`) or a snooze.
    pub(super) fn open_snooze_in(
        &mut self,
        at: Option<gpui::Point<gpui::Pixels>>,
        mode: Mode,
        alert: bool,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        if self.compose.is_some() || self.visible().is_empty() {
            return;
        }
        // In Scheduled, H changes when the open message sends.
        if self.in_scheduled() {
            self.open_reschedule_menu(at, window, cx);
            return;
        }
        if self.snooze_window.is_some() {
            self.close_snooze_window(cx);
            return;
        }
        self.palette_for = Some(self.meant_for(&self.targets()));
        // A fresh menu starts from the first open day again, and as a snooze unless asked
        // otherwise: "only if nobody replies" is for the menu it was switched on in, not
        // every one after it.
        self.snooze_day = None;
        self.snooze_keys = None;
        self.snooze_alert = alert;
        let viewport = window.viewport_size();
        let (vw, vh) = (from_screen(viewport.width), from_screen(viewport.height));
        let height = Mode::List.height(quick_times().len(), !alert);
        let (x, y) = match at.or(self.snooze_anchor.get()) {
            Some(point) => (from_screen(point.x), from_screen(point.y)),
            // Under the reading pane's toolbar.
            None => {
                let pane_left = if self.sidebar_open { self.side_w() } else { 0. }
                    + if self.list_open {
                        self.list_shown()
                    } else {
                        0.
                    };
                (pane_left + 110., crate::ui::top_bar() - 4.)
            }
        };
        let left = x.min(vw - WIDTH - 8.).max(8.);
        let top = y.min(vh - height - 8.).max(8.);
        let origin = window.bounds().origin;
        let origin = gpui::point(
            origin.x + to_screen(left - MENU_MARGIN),
            origin.y + to_screen(top - MENU_MARGIN),
        );
        let display = crate::popup::display_of(window, cx);
        let purpose = if alert {
            Purpose::Remind
        } else {
            Purpose::Snooze
        };
        self.open_snooze_window(origin, display, mode, purpose, cx);
    }

    /// Opens Send later's menu above the composer's Send later button (its times, then
    /// Pick a date), or closes it when it is open.
    pub(super) fn open_send_later_menu(&mut self, window: &mut Window, cx: &mut Context<Self>) {
        self.open_send_later_in(Mode::List, window, cx)
    }

    /// The same, showing `mode` first.
    pub(super) fn open_send_later_in(
        &mut self,
        mode: Mode,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        // Docked, where it was last drawn.
        let docked = self.compose_docked();
        let Some((full, size, position)) = self.compose.as_ref().map(|c| match c.dock_rect.get() {
            Some((x, y, w, h)) if docked => (false, (w, h), Some((x, y))),
            _ => (c.full, c.size, c.position),
        }) else {
            return;
        };
        if self.snooze_window.is_some() {
            self.close_snooze_window(cx);
            return;
        }
        self.close_menu_window(cx);
        self.snooze_day = None;
        self.snooze_keys = None;
        let viewport = window.viewport_size();
        let (vw, vh) = (from_screen(viewport.width), from_screen(viewport.height));
        let height = Mode::List.height(Purpose::SendLater.times().len(), false);
        // Its right edge near the Send later button's, above the footer.
        let (left, top) = if full {
            (vw - WIDTH - 110., vh - height - 64.)
        } else {
            let (w, h) = size;
            let (l, t) = position.unwrap_or((((vw - w) / 2.).max(0.), 96.));
            (l + w - WIDTH - 90., t + h - height - 56.)
        };
        let left = left.min(vw - WIDTH - 8.).max(8.);
        let top = top.min(vh - height - 8.).max(8.);
        let origin = window.bounds().origin;
        let origin = gpui::point(
            origin.x + to_screen(left - MENU_MARGIN),
            origin.y + to_screen(top - MENU_MARGIN),
        );
        let display = crate::popup::display_of(window, cx);
        self.open_snooze_window(origin, display, mode, Purpose::SendLater, cx);
    }

    /// Change time's menu, under its button (or the reading pane's toolbar), for the
    /// scheduled message open in Scheduled: Send later's times, then Pick a date.
    pub(super) fn open_reschedule_menu(
        &mut self,
        at: Option<gpui::Point<gpui::Pixels>>,
        window: &mut Window,
        cx: &mut Context<Self>,
    ) {
        if self.snooze_window.is_some() {
            self.close_snooze_window(cx);
            return;
        }
        let Some(waiting) = self.open_waiting() else {
            return;
        };
        self.rescheduling = Some((waiting.account, waiting.item.draft_id));
        self.close_menu_window(cx);
        self.snooze_day = None;
        let viewport = window.viewport_size();
        let (vw, vh) = (from_screen(viewport.width), from_screen(viewport.height));
        let height = Mode::List.height(Purpose::Reschedule.times().len(), false);
        let (x, y) = match at.or(self.snooze_anchor.get()) {
            Some(point) => (from_screen(point.x), from_screen(point.y)),
            None => {
                let pane_left = if self.sidebar_open { self.side_w() } else { 0. }
                    + if self.list_open {
                        self.list_shown()
                    } else {
                        0.
                    };
                (pane_left + 110., crate::ui::top_bar() - 4.)
            }
        };
        let left = x.min(vw - WIDTH - 8.).max(8.);
        let top = y.min(vh - height - 8.).max(8.);
        let origin = window.bounds().origin;
        let origin = gpui::point(
            origin.x + to_screen(left - MENU_MARGIN),
            origin.y + to_screen(top - MENU_MARGIN),
        );
        let display = crate::popup::display_of(window, cx);
        self.open_snooze_window(origin, display, Mode::List, Purpose::Reschedule, cx);
    }

    /// A Send later time was picked: the open message is scheduled for it.
    fn send_later_picked(&mut self, at: i64, cx: &mut Context<Self>) {
        self.snooze_window = None;
        if at > chrono::Utc::now().timestamp_millis() {
            self.schedule_send(at, cx);
        }
    }

    /// The menu again, in `mode`, once its window `old` has closed. On Wayland a menu holds
    /// the pointer's grab until its window is gone, and it fades out first: one that grabs
    /// meanwhile is closed by the desktop with it (Pick a date's calendar flashed and went).
    fn reopen_snooze_window(
        &mut self,
        old: gpui::WindowId,
        origin: gpui::Point<gpui::Pixels>,
        display: Option<gpui::DisplayId>,
        mode: Mode,
        purpose: Purpose,
        cx: &mut Context<Self>,
    ) {
        // Already going: not faded and removed again (`close_snooze_window`).
        self.snooze_window = None;
        let this = cx.weak_entity();
        self.snooze_reopen = Some(cx.on_window_closed(move |cx, closed| {
            if closed != old {
                return;
            }
            // After the window's own teardown, which ends its grab.
            let this = this.clone();
            cx.defer(move |cx| {
                this.update(cx, |this, cx| {
                    this.snooze_reopen = None;
                    this.open_snooze_window(origin, display, mode, purpose, cx)
                })
                .ok();
            });
        }));
    }

    /// The menu's window, its top-left corner (margin included) at `origin` on screen.
    pub(super) fn open_snooze_window(
        &mut self,
        origin: gpui::Point<gpui::Pixels>,
        display: Option<gpui::DisplayId>,
        mode: Mode,
        purpose: Purpose,
        cx: &mut Context<Self>,
    ) {
        self.close_snooze_window(cx);
        let choices = purpose.times();
        let mut height = mode.height(choices.len(), purpose.has_switch());
        // Never taller than its screen (less a little room): what doesn't fit scrolls.
        if let Some(screen) = display.and_then(|id| cx.find_display(id)) {
            let room = crate::ui::from_screen(screen.bounds().size.height) - 16.;
            height = height.min(room - 2. * MENU_MARGIN).max(0.);
        }
        let bounds = gpui::Bounds::new(
            origin,
            gpui::size(
                to_screen(WIDTH + 2. * MENU_MARGIN),
                to_screen(height + 2. * MENU_MARGIN),
            ),
        );
        let (owner, dark, alert, time) = (
            cx.weak_entity(),
            self.dark,
            self.snooze_alert,
            self.snooze_time,
        );
        // Where the keyboard was before the menu changed (its month, its hours, back to the
        // list), if a key had moved it.
        let keys = self.snooze_keys.take();
        let today = Local::now().date_naive();
        let day = self
            .snooze_day
            .filter(|d| *d >= Local::now().date_naive())
            .unwrap_or_else(|| first_open_day(time));
        // Kept on its display as it grows (the hours open downwards). `origin` is relative
        // to that display, as the bounds of the window it was placed by are.
        let origin = match display.and_then(|id| cx.find_display(id)) {
            Some(screen) => {
                let bottom = screen.bounds().size.height - bounds.size.height - to_screen(8.);
                gpui::point(origin.x, origin.y.min(bottom).max(px(0.)))
            }
            None => origin,
        };
        let bounds = gpui::Bounds::new(origin, bounds.size);
        let opened = crate::popup::open(cx, bounds, display, true, true, |window, cx| {
            cx.new(|cx| {
                // Closes on any click outside it (`popup::close_on_outside_click`).
                crate::popup::close_on_outside_click(window, cx, MENU_MARGIN, SnoozeMenu::dismiss);
                let focus = cx.focus_handle();
                let t = Theme::of(dark);
                let query = cx.new(|cx| {
                    let examples = parse::examples(true, Local::now());
                    let mut input = crate::input::TextInput::new(
                        cx,
                        &t!("snooze-menu-type-placeholder", examples = examples),
                        t.faint,
                        t.violet,
                    );
                    input.fit_text();
                    input.set_label(t!("snooze-menu-type-label"));
                    input.set_expanded(Some(true), cx);
                    input
                });
                let _query_typing = cx.subscribe_in(
                    &query,
                    window,
                    |this: &mut SnoozeMenu, _, event: &crate::input::InputEvent, window, cx| {
                        match event {
                            crate::input::InputEvent::Changed => this.query_changed(cx),
                            crate::input::InputEvent::Enter => this.list_enter(window, cx),
                            crate::input::InputEvent::Down | crate::input::InputEvent::Tab => {
                                this.step_list(1, cx)
                            }
                            crate::input::InputEvent::Up | crate::input::InputEvent::BackTab => {
                                this.step_list(-1, cx)
                            }
                            _ => {}
                        }
                    },
                );
                let typed = cx.new(|cx| {
                    let mut input = crate::input::TextInput::new(
                        cx,
                        &t!("snooze-menu-time-placeholder"),
                        t.faint,
                        t.violet,
                    );
                    input.set_label(t!("snooze-menu-time"));
                    input
                });
                let _typing = cx.subscribe_in(
                    &typed,
                    window,
                    |this: &mut SnoozeMenu, _, event: &crate::input::InputEvent, window, cx| {
                        match event {
                            crate::input::InputEvent::Changed => this.typed_time(cx),
                            crate::input::InputEvent::Enter => this.confirm(window, cx),
                            crate::input::InputEvent::Up => this.step_typed(1, cx),
                            crate::input::InputEvent::Down => this.step_typed(-1, cx),
                            crate::input::InputEvent::Tab => this.tab(1, window, cx),
                            crate::input::InputEvent::BackTab => this.tab(-1, window, cx),
                            _ => {}
                        }
                    },
                );
                // With the hours open, typing goes straight to the time.
                let stop = match (mode, keys) {
                    // Back in this month, there is no month before to stay on.
                    (Mode::Calendar(first, _), Some(Stop::Prev)) if first <= month_of(today) => {
                        Stop::Next
                    }
                    (Mode::Calendar(_, false), Some(Stop::Typed | Stop::Hours)) => Stop::Time,
                    (_, Some(stop)) => stop,
                    (Mode::Calendar(_, true), None) => Stop::Typed,
                    _ => Stop::Grid,
                };
                if mode == Mode::List {
                    window.focus(&query.focus_handle(cx), cx);
                } else if matches!(mode, Mode::Calendar(..)) && stop == Stop::Typed {
                    window.focus(&typed.focus_handle(cx), cx);
                } else {
                    window.focus(&focus, cx);
                }
                // Back from the calendar with the keys: on Pick a date.
                let sel = Some(if keys.is_some() && mode == Mode::List {
                    choices.len()
                } else {
                    0
                });
                SnoozeMenu {
                    owner,
                    purpose,
                    mode,
                    choices,
                    query,
                    query_empty: true,
                    guess: None,
                    _query_typing,
                    alert,
                    time,
                    day,
                    typed,
                    typed_bad: false,
                    _typing,
                    scroll: gpui::ScrollHandle::new(),
                    // Back from the calendar with the keys: on Pick a date.
                    sel,
                    stop,
                    ring: keys.is_some(),
                    chip: if HOURS.contains(&time.0) { time.0 } else { 9 },
                    dark,
                    focus,
                    was_active: false,
                    opened: std::time::Instant::now(),
                    _activation: cx.observe_window_activation(
                        window,
                        |this: &mut SnoozeMenu, window, cx| {
                            if window.is_window_active() {
                                this.was_active = true;
                            } else if this.was_active
                                && this.opened.elapsed() > Duration::from_millis(500)
                            {
                                this.dismiss(window, cx);
                            }
                        },
                    ),
                }
            })
        });
        self.snooze_window = opened.ok();
    }

    pub(super) fn close_snooze_window(&mut self, cx: &mut Context<Self>) {
        if let Some(handle) = self.snooze_window.take() {
            remove_popup(handle, cx);
        }
    }

    /// A time was picked: snooze what the menu was opened for, if it is still there.
    fn snooze_picked(&mut self, choice: SnoozeChoice, alert: bool, cx: &mut Context<Self>) {
        self.snooze_window = None;
        let meant = self.palette_for.clone();
        if meant.is_some() && !self.still_meant(&meant, cx) {
            return;
        }
        self.snooze(
            SnoozeChoice {
                no_reply: picked_no_reply(&choice, alert),
                ..choice
            },
            cx,
        );
    }
}

/// The "only if nobody replies" switch as a newly opened menu shows it: off.
fn fresh_menu_alert() -> bool {
    false
}

/// Whether a time picked in the menu is a reminder: the switch is on, or the time is one
/// of the reminders itself.
fn picked_no_reply(choice: &SnoozeChoice, alert: bool) -> bool {
    alert || choice.no_reply
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_reply_switch_is_off_in_each_new_menu_and_kept_within_one() {
        assert!(!fresh_menu_alert());
        let time = quick_times().remove(0);
        assert!(!picked_no_reply(&time, false));
        assert!(picked_no_reply(&time, true));
        let reminder = SnoozeChoice {
            no_reply: true,
            ..time
        };
        assert!(picked_no_reply(&reminder, false));
    }

    fn d(y: i32, m: u32, day: u32) -> NaiveDate {
        NaiveDate::from_ymd_opt(y, m, day).unwrap()
    }

    #[test]
    fn the_arrows_move_by_day_and_week_across_months_and_years() {
        let today = d(2026, 11, 29);
        assert_eq!(moved_day(d(2026, 11, 30), 1, today), d(2026, 12, 1));
        assert_eq!(moved_day(d(2026, 12, 31), 1, today), d(2027, 1, 1));
        assert_eq!(moved_day(d(2026, 12, 28), 7, today), d(2027, 1, 4));
        assert_eq!(moved_day(d(2027, 1, 3), -7, today), d(2026, 12, 27));
        assert_eq!(moved_day(d(2027, 3, 1), -1, today), d(2027, 2, 28));
        assert_eq!(moved_day(d(2028, 3, 1), -1, today), d(2028, 2, 29));
    }

    #[test]
    fn a_day_gone_by_cant_be_reached() {
        let today = d(2026, 11, 29);
        assert_eq!(moved_day(today, -1, today), today);
        assert_eq!(moved_day(d(2026, 12, 2), -7, today), today);
        assert_eq!(moved_month(d(2026, 12, 15), -1, today), today);
        assert_eq!(moved_month(today, -3, today), today);
        // Sunday the 29th: its week's Monday is gone by.
        assert_eq!(week_edge(today, false, today), today);
    }

    #[test]
    fn page_up_and_down_keep_the_day_within_the_month() {
        let today = d(2026, 1, 1);
        assert_eq!(moved_month(d(2026, 1, 31), 1, today), d(2026, 2, 28));
        assert_eq!(moved_month(d(2028, 1, 31), 1, today), d(2028, 2, 29));
        assert_eq!(moved_month(d(2026, 12, 15), 1, today), d(2027, 1, 15));
        assert_eq!(moved_month(d(2027, 1, 15), -1, today), d(2026, 12, 15));
        assert_eq!(moved_month(d(2026, 3, 31), -1, today), d(2026, 2, 28));
        assert_eq!(month_of(d(2026, 12, 15)), d(2026, 12, 1));
    }

    #[test]
    fn home_and_end_go_to_the_weeks_monday_and_sunday() {
        let today = d(2026, 1, 1);
        // Wednesday 30 December 2026.
        assert_eq!(week_edge(d(2026, 12, 30), false, today), d(2026, 12, 28));
        assert_eq!(week_edge(d(2026, 12, 30), true, today), d(2027, 1, 3));
        assert_eq!(week_edge(d(2026, 12, 28), false, today), d(2026, 12, 28));
    }

    #[test]
    fn tab_goes_round_the_calendars_stops_in_order() {
        let all = stops(true, true, true);
        assert_eq!(
            all,
            [
                Stop::Prev,
                Stop::Next,
                Stop::Grid,
                Stop::Time,
                Stop::Typed,
                Stop::Hours,
                Stop::Quick,
                Stop::Confirm
            ]
        );
        assert_eq!(step_stop(&all, Stop::Confirm, 1), Stop::Prev);
        assert_eq!(step_stop(&all, Stop::Prev, -1), Stop::Confirm);
        assert_eq!(step_stop(&all, Stop::Time, 1), Stop::Typed);
        // This month: no month before. Hours folded, and a time gone by: no button.
        let all = stops(false, false, false);
        assert_eq!(all, [Stop::Next, Stop::Grid, Stop::Time, Stop::Quick]);
        assert_eq!(step_stop(&all, Stop::Quick, 1), Stop::Next);
        assert_eq!(step_stop(&all, Stop::Confirm, 1), Stop::Grid);
    }

    #[test]
    fn the_hours_and_the_typed_time_step() {
        assert_eq!(moved_hour(9, 1), 10);
        assert_eq!(moved_hour(9, 4), 13);
        assert_eq!(moved_hour(6, -1), 6);
        assert_eq!(moved_hour(20, 4), 21);
        assert_eq!(stepped_time((9, 0), 1), (9, 15));
        assert_eq!(stepped_time((9, 0), -1), (8, 45));
        assert_eq!(stepped_time((9, 7), 1), (9, 15));
        assert_eq!(stepped_time((9, 7), -1), (9, 0));
        assert_eq!(stepped_time((23, 50), 1), (0, 0));
        assert_eq!(stepped_time((0, 0), -1), (23, 45));
    }

    #[test]
    fn a_time_reads_on_the_macs_own_clock() {
        // "9:00 PM" or "21:00", as the Mac is set.
        let text = time_text((21, 0));
        assert!(text.contains(":00"), "{text}");
        assert!(text.contains('9') || text.contains("21"), "{text}");
    }

    #[test]
    fn arrows_step_one_option_at_a_time_and_consume_the_key() {
        let fake = crate::app::app_tests::inbox();
        let mut app = gpui::TestAppContext::single();
        let (_one, nimbra, cx) = crate::app::app_tests::signed_in(&mut app, fake);
        crate::app::app_tests::open_the_top(cx);
        cx.simulate_keystrokes("h");
        let menu = nimbra
            .read_with(cx, |nimbra, _| nimbra.snooze_window)
            .expect("the snooze menu opens");

        let dispatch = |handle: gpui::WindowHandle<SnoozeMenu>,
                        cx: &mut gpui::VisualTestContext,
                        key: &'static str| {
            let stroke = gpui::Keystroke::parse(key).unwrap();
            let consumed = cx
                .cx
                .update_window(handle.into(), |_, window, cx| {
                    window.dispatch_keystroke(stroke, cx)
                })
                .unwrap();
            cx.run_until_parked();
            consumed
        };
        let state = |handle: gpui::WindowHandle<SnoozeMenu>, cx: &mut gpui::VisualTestContext| {
            handle
                .read_with(cx, |m, _| (m.sel, m.rows(), m.mode))
                .unwrap()
        };

        let (initial, rows, mode) = state(menu, cx);
        assert_eq!(initial, Some(0));
        assert!(matches!(mode, Mode::List));
        assert!(rows >= 3);

        // ↓ steps forward by 1 through every row and wraps back to 0.
        for expected in (1..rows).chain(std::iter::once(0)) {
            assert!(dispatch(menu, cx, "down"), "down should stop propagation");
            assert_eq!(state(menu, cx).0, Some(expected));
        }

        // ↑ steps backward by 1 through every row and wraps back to 0.
        for expected in (0..rows).rev() {
            assert!(dispatch(menu, cx, "up"), "up should stop propagation");
            assert_eq!(state(menu, cx).0, Some(expected));
        }

        // Keys neither the menu nor its field takes keep propagating, and type nothing.
        assert!(!dispatch(menu, cx, "f5"));
        let typed = menu.read_with(cx, |m, cx| m.query.read(cx).text()).unwrap();
        assert_eq!(typed, "");

        // → on Pick a date opens the calendar, and Esc goes back to the list instead of
        // dismissing the menu.
        let pick_date = menu.read_with(cx, |m, _| m.choices.len()).unwrap();
        for _ in 0..pick_date {
            assert!(dispatch(menu, cx, "down"));
        }
        assert!(dispatch(menu, cx, "right"));
        let calendar = nimbra
            .read_with(cx, |nimbra, _| nimbra.snooze_window)
            .expect("the calendar window opens");
        assert!(matches!(state(calendar, cx).2, Mode::Calendar(..)));

        assert!(
            dispatch(calendar, cx, "escape"),
            "escape in calendar should stop propagation"
        );
        let back = nimbra
            .read_with(cx, |nimbra, _| nimbra.snooze_window)
            .expect("Esc returns to the quick-times list");
        let (sel, _, mode) = state(back, cx);
        assert!(matches!(mode, Mode::List));
        assert_eq!(sel, Some(pick_date));
    }

    /// `test` on the Snooze menu, opened with H on the top thread.
    fn with_menu(test: impl FnOnce(&mut gpui::VisualTestContext, gpui::WindowHandle<SnoozeMenu>)) {
        let fake = crate::app::app_tests::inbox();
        let mut app = gpui::TestAppContext::single();
        let (_one, nimbra, cx) = crate::app::app_tests::signed_in(&mut app, fake);
        crate::app::app_tests::open_the_top(cx);
        cx.simulate_keystrokes("h");
        let menu = nimbra
            .read_with(cx, |nimbra, _| nimbra.snooze_window)
            .expect("the snooze menu opens");
        test(cx, menu)
    }

    #[test]
    fn typing_space_with_nothing_typed_flips_the_lit_switch_and_types_nothing() {
        with_menu(|cx, menu| {
            // ↑ from the first time: round to the last row, the switch.
            cx.cx.simulate_keystrokes(menu.into(), "up");
            cx.run_until_parked();
            let read = |cx: &mut gpui::VisualTestContext| {
                menu.read_with(cx, |m, cx| (m.sel, m.alert, m.query.read(cx).text()))
                    .unwrap()
            };
            let (sel, alert, _) = read(cx);
            let switch = menu.read_with(cx, |m, _| m.rows() - 1).unwrap();
            assert_eq!((sel, alert), (Some(switch), false));

            cx.cx.simulate_keystrokes(menu.into(), "space");
            cx.run_until_parked();
            assert_eq!(read(cx), (Some(switch), true, String::new()));
            cx.cx.simulate_keystrokes(menu.into(), "space");
            cx.run_until_parked();
            assert_eq!(read(cx), (Some(switch), false, String::new()));

            // Once something is typed, Space is a space in it.
            cx.cx.simulate_keystrokes(menu.into(), "7 space d");
            cx.run_until_parked();
            let (sel, alert, text) = read(cx);
            assert_eq!((sel, alert, text.as_str()), (Some(0), false, "7 d"));
            assert!(menu.read_with(cx, |m, _| m.guess.is_some()).unwrap());
        })
    }

    #[test]
    fn typing_never_changes_the_menus_size() {
        with_menu(|cx, menu| {
            let size = |cx: &mut gpui::VisualTestContext| {
                cx.cx
                    .update_window(menu.into(), |_, window, _| window.bounds().size)
                    .unwrap()
            };
            let opened = size(cx);
            let (rows, switch) = menu
                .read_with(cx, |m, _| (m.choices.len(), m.purpose.has_switch()))
                .unwrap();
            let height = Mode::List.height(rows, switch) + 2. * MENU_MARGIN;
            assert!(
                (crate::ui::from_screen(opened.height) - height).abs() < 0.5,
                "{opened:?} for {height}"
            );
            // A guess, text that is not a time, and empty again.
            for keys in ["7 d", "backspace backspace z", "backspace"] {
                cx.cx.simulate_keystrokes(menu.into(), keys);
                cx.run_until_parked();
                assert_eq!(size(cx), opened, "after {keys}");
            }
        })
    }

    #[test]
    fn typing_after_a_click_on_the_list_goes_to_the_field() {
        with_menu(|cx, menu| {
            // A click on the menu's title, not on the field: the menu takes the keyboard
            // (it tracks focus), and gives it back to the field.
            let at = gpui::point(px(MENU_MARGIN + 40.), px(MENU_MARGIN + 6. + HEADER / 2.));
            cx.cx
                .update_window(menu.into(), |_, window, cx| {
                    window.dispatch_event(
                        gpui::PlatformInput::MouseDown(gpui::MouseDownEvent {
                            button: gpui::MouseButton::Left,
                            position: at,
                            modifiers: gpui::Modifiers::default(),
                            click_count: 1,
                            first_mouse: false,
                        }),
                        cx,
                    );
                    window.dispatch_event(
                        gpui::PlatformInput::MouseUp(gpui::MouseUpEvent {
                            button: gpui::MouseButton::Left,
                            position: at,
                            modifiers: gpui::Modifiers::default(),
                            click_count: 1,
                        }),
                        cx,
                    );
                })
                .unwrap();
            cx.run_until_parked();
            cx.cx.simulate_keystrokes(menu.into(), "7 d");
            cx.run_until_parked();
            let (focused, text) = menu
                .update(&mut cx.cx, |m, window, cx| {
                    let field = m.query.focus_handle(cx);
                    (field.is_focused(window), m.query.read(cx).text())
                })
                .unwrap();
            assert!(focused);
            assert_eq!(text, "7d");
        })
    }

    #[test]
    fn typing_enter_on_a_guess_gone_by_picks_nothing_and_reads_it_again() {
        with_menu(|cx, menu| {
            cx.cx.simulate_keystrokes(menu.into(), "7 d");
            cx.run_until_parked();
            // As if the menu had stayed open past the time shown.
            let gone = chrono::Utc::now().timestamp_millis() - 1_000;
            menu.update(&mut cx.cx, |m, _, _| {
                m.guess.as_mut().expect("7d is a time").choice.until_ms = gone;
            })
            .unwrap();
            cx.cx.simulate_keystrokes(menu.into(), "enter");
            cx.run_until_parked();
            let (open, fresh) = menu
                .read_with(cx, |m, _| {
                    (m.sel, m.guess.as_ref().map(|g| g.choice.until_ms))
                })
                .expect("the menu stays open");
            assert_eq!(open, Some(0));
            assert!(fresh.is_some_and(|at| at > gone), "{fresh:?}");
            // Enter again takes it as it reads now.
            cx.cx.simulate_keystrokes(menu.into(), "enter");
            cx.run_until_parked();
            assert!(menu.read_with(cx, |_, _| ()).is_err(), "picked and closed");
        })
    }
}
