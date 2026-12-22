//! Dates and times in the language Nimbra speaks (`i18n`), as the Mac is set to show them:
//! its time zone, its 12- or 24-hour clock and its region (System Settings › General ›
//! Language & Region, Date & Time). Each pattern is a template, such as "jmm" (hour and
//! minute, in the hour cycle the Mac uses); macOS orders and spells it for the language and
//! region. Elsewhere a format from `locales/<id>/dates.ftl`, so each language orders it.

use chrono::{DateTime, Datelike, Local, NaiveDate, NaiveTime, TimeZone, Weekday};

/// What to show of a time: a template for macOS, and the message in `dates.ftl` with the
/// format used without it.
#[derive(Clone, Copy)]
pub struct Pattern {
    #[cfg_attr(not(target_os = "macos"), allow(dead_code))]
    template: &'static str,
    #[cfg_attr(target_os = "macos", allow(dead_code))]
    fallback: &'static str,
}

/// "9:41 PM" or "21:41".
pub const TIME: Pattern = Pattern {
    template: "jmm",
    fallback: "date-format-time",
};
/// "9:41:07 PM" or "21:41:07": the clock over Inbox Zero.
pub const TIME_SECONDS: Pattern = Pattern {
    template: "jmmss",
    fallback: "date-format-time-seconds",
};
/// "9 PM" or "21".
pub const HOUR: Pattern = Pattern {
    template: "j",
    fallback: "date-format-hour",
};
/// "Friday".
pub const FULL_WEEKDAY: Pattern = Pattern {
    template: "EEEE",
    fallback: "date-format-full-weekday",
};
/// "Nov 21".
pub const DAY_MONTH: Pattern = Pattern {
    template: "MMMd",
    fallback: "date-format-day-month",
};
/// "Nov 21, 2025".
pub const DAY_MONTH_YEAR: Pattern = Pattern {
    template: "yMMMd",
    fallback: "date-format-day-month-year",
};
/// "Friday, Nov 21".
pub const FULL_WEEKDAY_DAY_MONTH: Pattern = Pattern {
    template: "EEEEMMMd",
    fallback: "date-format-full-weekday-day-month",
};
/// "Nov".
pub const SHORT_MONTH: Pattern = Pattern {
    template: "MMM",
    fallback: "date-format-short-month",
};
/// "November".
pub const MONTH: Pattern = Pattern {
    template: "MMMM",
    fallback: "date-format-month",
};
/// "Fri 9:41 PM".
pub const WEEKDAY_TIME: Pattern = Pattern {
    template: "EEEjmm",
    fallback: "date-format-weekday-time",
};
/// "Fri, Nov 21, 9:41 PM".
pub const WEEKDAY_DAY_TIME: Pattern = Pattern {
    template: "EEEMMMdjmm",
    fallback: "date-format-weekday-day-time",
};
/// "Friday, November 21".
pub const FULL_DAY: Pattern = Pattern {
    template: "EEEEMMMMd",
    fallback: "date-format-full-day",
};
/// "November 2026".
pub const MONTH_YEAR: Pattern = Pattern {
    template: "MMMMy",
    fallback: "date-format-month-year",
};
/// "Fri, Nov 21, 2026 at 9:41 PM".
pub const LONG: Pattern = Pattern {
    template: "EEEMMMdyjmm",
    fallback: "date-format-long",
};
/// "Fri, Nov 21, 2026 at 9:41:07 PM": a message's exact date, in its details.
pub const LONG_SECONDS: Pattern = Pattern {
    template: "EEEMMMdyjmmss",
    fallback: "date-format-long-seconds",
};

/// A moment, in the Mac's time zone.
pub fn local(when: DateTime<Local>, pattern: Pattern) -> String {
    #[cfg(target_os = "macos")]
    {
        mac::format(when.timestamp_millis(), pattern.template)
    }
    #[cfg(not(target_os = "macos"))]
    {
        let format = crate::i18n::lookup(pattern.fallback, None);
        when.format_localized(&format, chrono_locale()).to_string()
    }
}

/// How search dates are read in the language shown (`query::DateWords`): its month names,
/// full and short, beside English's, and whether a day comes before its month
/// (`month_first`).
pub fn date_words() -> nimbra_core::query::DateWords {
    let locale = chrono_locale();
    let names = (1..=12).flat_map(|month| {
        let day = NaiveDate::from_ymd_opt(2026, month, 1).unwrap_or_default();
        ["%B", "%b"].map(|f| (day.format_localized(f, locale).to_string(), month))
    });
    nimbra_core::query::DateWords::new(names, !month_first(crate::i18n::language()))
}

/// Whether a date written with slashes puts its month first in `language`: 3/4 is the 4th
/// of March in English, and in Japanese, Korean, Chinese and Hungarian (which write the
/// year, then the month, then the day); everywhere else it is the 3rd of April.
pub fn month_first(language: crate::i18n::Language) -> bool {
    use crate::i18n::Language;
    matches!(
        language,
        Language::English
            | Language::Japanese
            | Language::Korean
            | Language::ChineseSimplified
            | Language::ChineseTraditional
            | Language::Hungarian
    )
}

/// chrono's names of months and days in the language shown.
fn chrono_locale() -> chrono::Locale {
    use crate::i18n::Language;
    match crate::i18n::language() {
        Language::English => chrono::Locale::en_US,
        Language::German => chrono::Locale::de_DE,
        Language::French => chrono::Locale::fr_FR,
        Language::Spanish => chrono::Locale::es_ES,
        Language::PortugueseBrazil => chrono::Locale::pt_BR,
        Language::PortuguesePortugal => chrono::Locale::pt_PT,
        Language::Albanian => chrono::Locale::sq_AL,
        Language::Italian => chrono::Locale::it_IT,
        Language::Dutch => chrono::Locale::nl_NL,
        Language::Danish => chrono::Locale::da_DK,
        Language::Swedish => chrono::Locale::sv_SE,
        Language::Norwegian => chrono::Locale::nb_NO,
        Language::Polish => chrono::Locale::pl_PL,
        Language::Czech => chrono::Locale::cs_CZ,
        Language::Turkish => chrono::Locale::tr_TR,
        Language::Russian => chrono::Locale::ru_RU,
        Language::Ukrainian => chrono::Locale::uk_UA,
        Language::Japanese => chrono::Locale::ja_JP,
        Language::Korean => chrono::Locale::ko_KR,
        Language::ChineseSimplified => chrono::Locale::zh_CN,
        Language::ChineseTraditional => chrono::Locale::zh_TW,
        Language::Finnish => chrono::Locale::fi_FI,
        Language::Hungarian => chrono::Locale::hu_HU,
        Language::Romanian => chrono::Locale::ro_RO,
        Language::Greek => chrono::Locale::el_GR,
    }
}

/// A moment by its milliseconds since 1970; empty when it is not one.
pub fn millis(timestamp_ms: i64, pattern: Pattern) -> String {
    Local
        .timestamp_millis_opt(timestamp_ms)
        .single()
        .map(|when| local(when, pattern))
        .unwrap_or_default()
}

/// A day, at its noon (so no time zone moves it to another day).
pub fn day(date: NaiveDate, pattern: Pattern) -> String {
    date.and_hms_opt(12, 0, 0)
        .and_then(|noon| Local.from_local_datetime(&noon).earliest())
        .map(|when| local(when, pattern))
        .unwrap_or_default()
}

/// A time of day, today.
pub fn clock(hour: u32, minute: u32, pattern: Pattern) -> String {
    NaiveTime::from_hms_opt(hour, minute, 0)
        .and_then(|time| {
            Local
                .from_local_datetime(&Local::now().date_naive().and_time(time))
                .earliest()
        })
        .map(|when| local(when, pattern))
        .unwrap_or_default()
}

/// How far off a time ahead is, by the calendar: what `soon` says of it.
#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub enum Ahead {
    Today,
    Tomorrow,
    /// Within the next six days: its weekday is enough.
    ThisWeek,
    /// Later this year: its date, without the year.
    ThisYear,
    /// In another year (or gone): the date with its year.
    OtherYear,
}

impl Ahead {
    pub fn of(when: DateTime<Local>, now: DateTime<Local>) -> Self {
        match (when.date_naive() - now.date_naive()).num_days() {
            0 => Self::Today,
            1 => Self::Tomorrow,
            2..=6 => Self::ThisWeek,
            _ if when.year() == now.year() && when > now => Self::ThisYear,
            _ => Self::OtherYear,
        }
    }
}

/// A time ahead, as short as it can be and still be plain: "today at 7:29 PM", "tomorrow
/// at 9:00 AM", "Mon 9:00 AM" within the week, "Mon, Dec 7, 9:00 AM" later, with the year
/// only when it is not this one.
pub fn soon(when: DateTime<Local>, now: DateTime<Local>) -> String {
    match Ahead::of(when, now) {
        Ahead::Today => t!("date-today-at", time = local(when, TIME)).to_string(),
        Ahead::Tomorrow => t!("date-tomorrow-at", time = local(when, TIME)).to_string(),
        Ahead::ThisWeek => local(when, WEEKDAY_TIME),
        Ahead::ThisYear => local(when, WEEKDAY_DAY_TIME),
        Ahead::OtherYear => local(when, LONG),
    }
}

/// The day weeks start on: the Mac's, as its region sets it (Sunday in the US); Monday
/// elsewhere.
pub fn week_start() -> Weekday {
    #[cfg(target_os = "macos")]
    {
        mac::week_start()
    }
    #[cfg(not(target_os = "macos"))]
    {
        Weekday::Mon
    }
}

/// How long ago a time was, by the calendar: the list's group for it, and what its row says.
#[derive(Clone, Copy, Debug, Default, PartialEq, Eq)]
pub enum Age {
    /// Today, or ahead (a clock running fast).
    #[default]
    Today,
    Yesterday,
    /// Earlier this week.
    ThisWeek,
    LastWeek,
    /// Earlier this year, by its month (1 to 12).
    Month(u32),
    /// A year before this one.
    Year(i32),
}

impl Age {
    pub fn of(when: DateTime<Local>, now: DateTime<Local>, week_start: Weekday) -> Self {
        let (day, today) = (when.date_naive(), now.date_naive());
        let this_week = today - chrono::Days::new(today.weekday().days_since(week_start) as u64);
        match (today - day).num_days() {
            ..=0 => Self::Today,
            1 => Self::Yesterday,
            _ if day >= this_week => Self::ThisWeek,
            _ if day >= this_week - chrono::Days::new(7) => Self::LastWeek,
            _ if day.year() == today.year() => Self::Month(day.month()),
            _ => Self::Year(day.year()),
        }
    }

    /// Where its group comes in the list: newest first.
    pub fn rank(self) -> (u8, i32) {
        match self {
            Self::Today => (0, 0),
            Self::Yesterday => (1, 0),
            Self::ThisWeek => (2, 0),
            Self::LastWeek => (3, 0),
            Self::Month(month) => (4, -(month as i32)),
            Self::Year(year) => (5, -year),
        }
    }

    /// The group's heading: "TODAY", "LAST WEEK", "OCTOBER", "2025".
    pub fn heading(self) -> String {
        match self {
            Self::Today => crate::i18n::upper(&t!("date-today")),
            Self::Yesterday => crate::i18n::upper(&t!("date-yesterday")),
            Self::ThisWeek => crate::i18n::upper(&t!("date-this-week")),
            Self::LastWeek => crate::i18n::upper(&t!("date-last-week")),
            Self::Month(month) => NaiveDate::from_ymd_opt(2000, month, 1)
                .map(|first| crate::i18n::upper(&day(first, MONTH)))
                .unwrap_or_default(),
            Self::Year(year) => year.to_string(),
        }
    }

    /// What a row says of a time this old: "3:42 PM", "Yesterday", "Thursday", "Monday,
    /// Nov 23", "Oct 15", "Oct 15, 2025".
    pub fn label(self, when: DateTime<Local>) -> String {
        match self {
            Self::Today => local(when, TIME),
            Self::Yesterday => t!("date-yesterday").to_string(),
            Self::ThisWeek => local(when, FULL_WEEKDAY),
            Self::LastWeek => local(when, FULL_WEEKDAY_DAY_MONTH),
            Self::Month(_) => local(when, DAY_MONTH),
            Self::Year(_) => local(when, DAY_MONTH_YEAR),
        }
    }
}

/// When a message of a thread came, as the reader shows it: "9:41 PM" today, "Fri, Nov 21,
/// 9:41 PM" this year, "Fri, Nov 21, 2025 at 9:41 PM" before; empty when unknown.
pub fn sent(timestamp_ms: i64, now: DateTime<Local>) -> String {
    let Some(when) = Local
        .timestamp_millis_opt(timestamp_ms)
        .single()
        .filter(|_| timestamp_ms > 0)
    else {
        return String::new();
    };
    match Age::of(when, now, week_start()) {
        Age::Today => local(when, TIME),
        Age::Year(_) => local(when, LONG),
        _ => local(when, WEEKDAY_DAY_TIME),
    }
}

#[cfg(target_os = "macos")]
mod mac {
    use std::cell::RefCell;
    use std::collections::HashMap;
    use std::ffi::{CStr, CString};
    use std::time::{Duration, Instant};

    use objc2::runtime::AnyObject;
    use objc2::{class, msg_send};

    /// How long a formatter is kept: one made again picks up a changed setting (the clock,
    /// the region) without a relaunch.
    const KEPT: Duration = Duration::from_secs(60);

    struct Kept {
        formatter: *mut AnyObject,
        made: Instant,
        /// The language it spells in: Nimbra's, made again when that changes.
        language: crate::i18n::Language,
    }

    impl Drop for Kept {
        fn drop(&mut self) {
            // SAFETY: a formatter this thread made with `new`, released once.
            unsafe {
                let _: () = msg_send![self.formatter, release];
            }
        }
    }

    thread_local! {
        /// One formatter per template on each thread (they are costly to make).
        static FORMATTERS: RefCell<HashMap<&'static str, Kept>> = RefCell::new(HashMap::new());
    }

    pub fn format(timestamp_ms: i64, template: &'static str) -> String {
        FORMATTERS.with(|formatters| {
            let mut formatters = formatters.borrow_mut();
            let language = crate::i18n::language();
            if formatters
                .get(template)
                .is_none_or(|kept| kept.made.elapsed() > KEPT || kept.language != language)
            {
                // SAFETY: Foundation's NSDateFormatter, made and used on this thread only.
                let Some(formatter) = (unsafe { make(template, language) }) else {
                    return String::new();
                };
                formatters.insert(
                    template,
                    Kept {
                        formatter,
                        made: Instant::now(),
                        language,
                    },
                );
            }
            let Some(kept) = formatters.get(template) else {
                return String::new();
            };
            // SAFETY: a live formatter of this thread; what Foundation hands back is
            // autoreleased into the pool drained here.
            unsafe { text(kept.formatter, timestamp_ms) }
        })
    }

    /// The first day of the week in the user's region (NSCalendar counts Sunday as 1).
    pub fn week_start() -> chrono::Weekday {
        // SAFETY: Foundation's calendar for the user's settings, autoreleased; only read.
        let first: usize = unsafe {
            let pool: *mut AnyObject = msg_send![class!(NSAutoreleasePool), new];
            let calendar: *mut AnyObject =
                msg_send![class!(NSCalendar), autoupdatingCurrentCalendar];
            let first: usize = msg_send![calendar, firstWeekday];
            let _: () = msg_send![pool, drain];
            first
        };
        // chrono counts from Monday as 0.
        chrono::Weekday::try_from(((first + 5) % 7) as u8).unwrap_or(chrono::Weekday::Mon)
    }

    /// A formatter for `template` in Nimbra's language with the Mac's region (German on a
    /// Mac set to Austria: "de_AT"), clock and time zone.
    unsafe fn make(template: &str, language: crate::i18n::Language) -> Option<*mut AnyObject> {
        // SAFETY: Foundation objects made and used on this thread, inside the pool made
        // here and drained before each return.
        unsafe {
            let pool: *mut AnyObject = msg_send![class!(NSAutoreleasePool), new];
            let formatter: *mut AnyObject = msg_send![class!(NSDateFormatter), new];
            if formatter.is_null() {
                let _: () = msg_send![pool, drain];
                return None;
            }
            let current: *mut AnyObject = msg_send![class!(NSLocale), autoupdatingCurrentLocale];
            let region: *mut AnyObject = msg_send![current, countryCode];
            let region = if region.is_null() {
                String::new()
            } else {
                let utf8: *const std::ffi::c_char = msg_send![region, UTF8String];
                if utf8.is_null() {
                    String::new()
                } else {
                    CStr::from_ptr(utf8).to_string_lossy().into_owned()
                }
            };
            let id = CString::new(locale_id(language.id(), &region)).unwrap_or_default();
            let id: *mut AnyObject = msg_send![class!(NSString), stringWithUTF8String: id.as_ptr()];
            let locale: *mut AnyObject =
                msg_send![class!(NSLocale), localeWithLocaleIdentifier: id];
            let _: () = msg_send![formatter, setLocale: locale];
            let zone: *mut AnyObject = msg_send![class!(NSTimeZone), localTimeZone];
            let _: () = msg_send![formatter, setTimeZone: zone];
            let template = CString::new(template).unwrap_or_default();
            let template: *mut AnyObject =
                msg_send![class!(NSString), stringWithUTF8String: template.as_ptr()];
            let _: () = msg_send![formatter, setLocalizedDateFormatFromTemplate: template];
            let _: () = msg_send![pool, drain];
            Some(formatter)
        }
    }

    /// The locale for a language ("de", "pt-BR") in the Mac's region ("AT"): a language
    /// that names its own region keeps it.
    pub(super) fn locale_id(language: &str, region: &str) -> String {
        match language.split_once('-') {
            Some((language, own)) if language != "en" => format!("{language}_{own}"),
            _ => {
                let base = language.split('-').next().unwrap_or(language);
                if region.is_empty() {
                    base.to_string()
                } else {
                    format!("{base}_{region}")
                }
            }
        }
    }

    unsafe fn text(formatter: *mut AnyObject, timestamp_ms: i64) -> String {
        // SAFETY: a live formatter of this thread, from `make`; the pool made here is
        // drained before returning.
        unsafe {
            let pool: *mut AnyObject = msg_send![class!(NSAutoreleasePool), new];
            let seconds = timestamp_ms as f64 / 1000.;
            let date: *mut AnyObject =
                msg_send![class!(NSDate), dateWithTimeIntervalSince1970: seconds];
            let string: *mut AnyObject = msg_send![formatter, stringFromDate: date];
            let text = if string.is_null() {
                String::new()
            } else {
                let utf8: *const std::ffi::c_char = msg_send![string, UTF8String];
                if utf8.is_null() {
                    String::new()
                } else {
                    CStr::from_ptr(utf8).to_string_lossy().into_owned()
                }
            };
            let _: () = msg_send![pool, drain];
            text
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn every_pattern_gives_some_text() {
        let when = Local::now();
        for pattern in [
            TIME,
            HOUR,
            FULL_WEEKDAY,
            DAY_MONTH,
            DAY_MONTH_YEAR,
            FULL_WEEKDAY_DAY_MONTH,
            MONTH,
            WEEKDAY_TIME,
            WEEKDAY_DAY_TIME,
            FULL_DAY,
            MONTH_YEAR,
            LONG,
            LONG_SECONDS,
        ] {
            assert!(!local(when, pattern).trim().is_empty());
        }
        assert_eq!(millis(i64::MAX, TIME), "");
    }

    #[test]
    fn only_the_exact_date_shows_seconds() {
        let at = Local.with_ymd_and_hms(2026, 12, 5, 21, 41, 37).unwrap();
        let exact = local(at, LONG_SECONDS);
        assert!(exact.contains("37"), "{exact}");
        assert!(exact.contains("2026"), "{exact}");
        assert!(!local(at, LONG).contains("37"));
        assert!(!local(at, TIME).contains("37"));
    }

    #[test]
    fn a_time_ahead_says_today_tomorrow_its_weekday_or_its_date() {
        let at = |y, m, d, h| Local.with_ymd_and_hms(y, m, d, h, 0, 0).unwrap();
        // A Sunday evening.
        let now = at(2026, 11, 29, 19);
        assert_eq!(Ahead::of(at(2026, 11, 29, 21), now), Ahead::Today);
        assert_eq!(Ahead::of(at(2026, 11, 30, 9), now), Ahead::Tomorrow);
        assert_eq!(Ahead::of(at(2026, 12, 1, 0), now), Ahead::ThisWeek);
        assert_eq!(Ahead::of(at(2026, 12, 5, 23), now), Ahead::ThisWeek);
        assert_eq!(Ahead::of(at(2026, 12, 6, 9), now), Ahead::ThisYear);
        assert_eq!(Ahead::of(at(2027, 1, 4, 9), now), Ahead::OtherYear);
        // New Year's Eve: tomorrow is next year, and still "tomorrow".
        let eve = at(2026, 12, 31, 20);
        assert_eq!(Ahead::of(at(2027, 1, 1, 9), eve), Ahead::Tomorrow);
        assert_eq!(Ahead::of(at(2027, 1, 3, 9), eve), Ahead::ThisWeek);
        assert_eq!(Ahead::of(at(2027, 1, 12, 9), eve), Ahead::OtherYear);

        let time = local(at(2026, 11, 30, 9), TIME);
        assert_eq!(
            soon(at(2026, 11, 29, 21), now),
            format!("today at {}", local(at(2026, 11, 29, 21), TIME))
        );
        assert_eq!(
            soon(at(2026, 11, 30, 9), now),
            format!("tomorrow at {time}")
        );
        assert_eq!(
            soon(at(2026, 12, 1, 9), now),
            local(at(2026, 12, 1, 9), WEEKDAY_TIME)
        );
        let later = soon(at(2026, 12, 7, 9), now);
        assert!(later.contains('7') && !later.contains("2026"), "{later}");
        let next_year = soon(at(2027, 1, 4, 9), now);
        assert!(next_year.contains("2027"), "{next_year}");
    }

    #[test]
    fn a_time_gone_by_falls_in_its_day_week_month_or_year() {
        let at = |y, m, d| Local.with_ymd_and_hms(y, m, d, 12, 0, 0).unwrap();
        // Saturday, December 5: a week from Sunday the 29th, or from Monday the 30th.
        let now = at(2026, 12, 5);
        let age = |y, m, d, start| Age::of(at(y, m, d), now, start);
        for start in [Weekday::Sun, Weekday::Mon] {
            assert_eq!(age(2026, 12, 5, start), Age::Today);
            assert_eq!(age(2026, 12, 6, start), Age::Today, "ahead");
            assert_eq!(age(2026, 12, 4, start), Age::Yesterday);
            assert_eq!(age(2026, 12, 1, start), Age::ThisWeek);
            assert_eq!(age(2026, 11, 23, start), Age::LastWeek);
            assert_eq!(age(2026, 11, 20, start), Age::Month(11));
            assert_eq!(age(2026, 1, 1, start), Age::Month(1));
            assert_eq!(age(2025, 12, 31, start), Age::Year(2025));
        }
        // Sunday the 29th: this week's first day from Sunday, last week's from Monday.
        assert_eq!(age(2026, 11, 29, Weekday::Sun), Age::ThisWeek);
        assert_eq!(age(2026, 11, 29, Weekday::Mon), Age::LastWeek);
        assert_eq!(age(2026, 11, 22, Weekday::Sun), Age::LastWeek);
        assert_eq!(age(2026, 11, 22, Weekday::Mon), Age::Month(11));
        // On the week's first day, the day before is yesterday, not last week.
        let monday = at(2026, 11, 30);
        assert_eq!(
            Age::of(at(2026, 11, 29), monday, Weekday::Mon),
            Age::Yesterday
        );
        // Early January: last week reaches into December, older is last year.
        let new_year = at(2027, 1, 2);
        assert_eq!(
            Age::of(at(2026, 12, 28), new_year, Weekday::Mon),
            Age::ThisWeek
        );
        assert_eq!(
            Age::of(at(2026, 12, 22), new_year, Weekday::Mon),
            Age::LastWeek
        );
        assert_eq!(
            Age::of(at(2026, 12, 20), new_year, Weekday::Mon),
            Age::Year(2026)
        );
    }

    #[test]
    fn groups_go_newest_first_and_rows_say_their_age() {
        let mut ages = [
            Age::Year(2024),
            Age::Month(3),
            Age::Today,
            Age::Year(2025),
            Age::LastWeek,
            Age::Month(10),
            Age::Yesterday,
            Age::ThisWeek,
        ];
        ages.sort_by_key(|a| a.rank());
        assert_eq!(
            ages,
            [
                Age::Today,
                Age::Yesterday,
                Age::ThisWeek,
                Age::LastWeek,
                Age::Month(10),
                Age::Month(3),
                Age::Year(2025),
                Age::Year(2024),
            ]
        );
        assert_eq!(Age::Year(2025).heading(), "2025");
        assert_eq!(Age::LastWeek.heading(), "LAST WEEK");
        assert!(!Age::Month(10).heading().is_empty());

        let when = Local.with_ymd_and_hms(2025, 10, 15, 9, 41, 0).unwrap();
        assert_eq!(Age::Yesterday.label(when), "Yesterday");
        assert_eq!(Age::Today.label(when), local(when, TIME));
        assert!(Age::Year(2025).label(when).contains("2025"));
        assert!(!Age::Month(10).label(when).contains("2025"));
        assert_ne!(Age::LastWeek.label(when), Age::ThisWeek.label(when));
    }

    #[test]
    fn a_time_shows_its_hour_and_minutes() {
        let text = clock(21, 41, TIME);
        assert!(text.contains("41"), "{text}");
        assert!(text.contains('9') || text.contains("21"), "{text}");
    }

    #[test]
    fn a_message_shows_its_time_and_its_day_unless_today() {
        let at = |y, m, d, h| Local.with_ymd_and_hms(y, m, d, h, 4, 0).unwrap();
        let now = at(2026, 12, 5, 18);
        let ms = |when: DateTime<Local>| when.timestamp_millis();
        assert_eq!(
            sent(ms(at(2026, 12, 5, 9)), now),
            local(at(2026, 12, 5, 9), TIME)
        );
        assert_eq!(
            sent(ms(at(2026, 12, 4, 9)), now),
            local(at(2026, 12, 4, 9), WEEKDAY_DAY_TIME)
        );
        assert_eq!(
            sent(ms(at(2025, 12, 4, 9)), now),
            local(at(2025, 12, 4, 9), LONG)
        );
        assert_eq!(sent(0, now), "");
        assert_eq!(sent(i64::MAX, now), "");
    }
}
