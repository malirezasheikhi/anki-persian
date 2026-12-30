// Copyright: Anki Software, LLC and contributors
// License: GNU AGPL, version 3 or later; http://www.gnu.org/licenses/agpl.html

//! Jalali (Persian) calendar support.
//!
//! This is a direct port of the well-known jalaali-js library
//! (MIT license, https://github.com/jalaali/jalaali-js), which is the
//! most widely used implementation of the Jalali calendar, and
//! handles the 33-year leap cycle correctly via the `BREAKS` table.

/// (year, month, day) in the Jalali calendar.
pub(crate) struct JalaliDate {
    pub year: i64,
    pub month: u32,
    pub day: u32,
}

/// Jalali years where the 33-year rule restarts.
const BREAKS: [i64; 19] = [
    -61, 9, 38, 199, 426, 686, 756, 818, 1111, 1181, 1210, 1635, 2060, 2097, 2192, 2262, 2324,
    2394, 2456,
];

fn div(a: i64, b: i64) -> i64 {
    a.div_euclid(b) * 0 + a / b // truncating division, matching JS ~~(a/b)
}

fn modulo(a: i64, b: i64) -> i64 {
    a - (a / b) * b
}

/// Gregorian date to Julian Day Number (noon-based).
fn g2d(gy: i64, gm: i64, gd: i64) -> i64 {
    let mut d = div((gy + div(gm - 8, 6) + 100_100) * 1461, 4)
        + div(153 * modulo(gm + 9, 12) + 2, 5)
        + gd
        - 34_840_408;
    d = d - div(div(gy + 100_100 + div(gm - 8, 6), 100) * 3, 4) + 752;
    d
}

/// Julian Day Number to Gregorian date.
fn d2g(jdn: i64) -> (i64, i64, i64) {
    let mut j = 4 * jdn + 139_361_631;
    j = j + div(div(4 * jdn + 183_187_720, 146_097) * 3, 4) * 4 - 3908;
    let i = div(modulo(j, 1461), 4) * 5 + 308;
    let gd = div(modulo(i, 153), 5) + 1;
    let gm = modulo(div(i, 153), 12) + 1;
    let gy = div(j, 1461) - 100_100 + div(8 - gm, 6);
    (gy, gm, gd)
}

/// Determines whether the Jalali year is a leap year, and finds the
/// Gregorian year / March day on which Farvardin the 1st falls.
/// Returns (gy, march) or None when the year is out of range.
fn jal_cal(jy: i64) -> Option<(i64, i64)> {
    let bl = BREAKS.len();
    let gy = jy + 621;
    let mut leap_j = -14i64;
    let mut jp = BREAKS[0];
    let mut jump = 0i64;

    if jy < jp || jy >= BREAKS[bl - 1] {
        return None;
    }

    // find the limiting years for the Jalali year
    for &jm in BREAKS.iter().skip(1) {
        jump = jm - jp;
        if jy < jm {
            break;
        }
        leap_j = leap_j + div(jump, 33) * 8 + div(modulo(jump, 33), 4);
        jp = jm;
    }
    let n = jy - jp;

    // number of leap years since AD 621
    leap_j = leap_j + div(n, 33) * 8 + div(modulo(n, 33) + 3, 4);
    if modulo(jump, 33) == 4 && jump - n == 4 {
        leap_j += 1;
    }

    // the same in the Gregorian calendar
    let leap_g = div(gy, 4) - div((div(gy, 100) + 1) * 3, 4) - 150;

    // Gregorian date of Farvardin the 1st
    let march = 20 + leap_j - leap_g;

    Some((gy, march))
}

fn j2d(jy: i64, jm: i64, jd: i64) -> Option<i64> {
    let (gy, march) = jal_cal(jy)?;
    Some(g2d(gy, 3, march) + (jm - 1) * 31 - div(jm, 7) * (jm - 7) + jd - 1)
}

fn d2j(jdn: i64) -> Option<(i64, i64, i64)> {
    let (gy, _gm, _gd) = d2g(jdn);
    let mut jy = gy - 621;
    let r_leap = jal_cal_leap(jy)?;
    let (_gy, march) = jal_cal(jy)?;
    let jdn1f = g2d(gy, 3, march);

    // days passed since 1 Farvardin
    let mut k = jdn - jdn1f;
    if k >= 0 {
        if k <= 185 {
            // first six months
            return Some((jy, 1 + div(k, 31), modulo(k, 31) + 1));
        } else {
            k -= 186;
        }
    } else {
        // previous Jalali year
        jy -= 1;
        k += 179;
        // leap === 1 means the previous year was a leap year
        if r_leap == 1 {
            k += 1;
        }
    }
    Some((jy, 7 + div(k, 30), modulo(k, 30) + 1))
}

/// True if the given Jalali year is a leap year.
pub(crate) fn is_leap_jalaali_year(jy: i64) -> bool {
    jal_cal_leap(jy).is_some_and(|leap| leap == 0)
}

fn jal_cal_leap(jy: i64) -> Option<i64> {
    let bl = BREAKS.len();
    let mut jp = BREAKS[0];
    let mut jump = 0i64;

    if jy < jp || jy >= BREAKS[bl - 1] {
        return None;
    }

    for &jm in BREAKS.iter().skip(1) {
        jump = jm - jp;
        if jy < jm {
            break;
        }
        jp = jm;
    }
    let mut n = jy - jp;

    if jump - n < 6 {
        n = n - jump + div(jump + 4, 33) * 33;
    }
    let mut leap = modulo(modulo(n + 1, 33) - 1, 4);
    if leap == -1 {
        leap = 4;
    }
    Some(leap)
}

/// Convert a Gregorian date to the Jalali calendar.
pub(crate) fn gregorian_to_jalali(gy: i64, gm: u32, gd: u32) -> Option<JalaliDate> {
    let (jy, jm, jd) = d2j(g2d(gy, gm as i64, gd as i64))?;
    Some(JalaliDate {
        year: jy,
        month: jm as u32,
        day: jd as u32,
    })
}

/// Convert a Jalali date back to Gregorian. Mainly used in tests.
pub(crate) fn jalali_to_gregorian(jy: i64, jm: u32, jd: u32) -> Option<(i64, u32, u32)> {
    let jdn = j2d(jy, jm as i64, jd as i64)?;
    let (gy, gm, gd) = d2g(jdn);
    Some((gy, gm as u32, gd as u32))
}

const PERSIAN_DIGITS: [char; 10] = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];

/// Replace ASCII digits with Persian digits.
pub(crate) fn to_persian_digits(s: &str) -> String {
    s.chars()
        .map(|c| {
            if let Some(digit) = c.to_digit(10) {
                PERSIAN_DIGITS[digit as usize]
            } else {
                c
            }
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn gregorian_to_jalali_basics() {
        // 2026-03-21 is 1405-01-01
        let j = gregorian_to_jalali(2026, 3, 21).unwrap();
        assert_eq!((j.year, j.month, j.day), (1405, 1, 1));
        // 2026-12-31 is 1405-10-10
        let j = gregorian_to_jalali(2026, 12, 31).unwrap();
        assert_eq!((j.year, j.month, j.day), (1405, 10, 10));
        // start of the unix epoch
        let j = gregorian_to_jalali(1970, 1, 1).unwrap();
        assert_eq!((j.year, j.month, j.day), (1348, 10, 11));
        // Jalali leap year: 1403-12-30 = 2025-03-20
        let j = gregorian_to_jalali(2025, 3, 20).unwrap();
        assert_eq!((j.year, j.month, j.day), (1403, 12, 30));
    }

    #[test]
    fn jalali_to_gregorian_roundtrip() {
        for &(gy, gm, gd) in &[
            (2026, 3, 21),
            (2026, 12, 31),
            (2020, 2, 29),
            (2024, 6, 15),
            (2013, 3, 20),
            (2025, 3, 20),
            (1999, 1, 1),
            (2077, 7, 4),
        ] {
            let j = gregorian_to_jalali(gy, gm, gd).unwrap();
            assert_eq!(
                jalali_to_gregorian(j.year, j.month, j.day).unwrap(),
                (gy, gm, gd),
                "roundtrip failed for {gy}-{gm}-{gd}"
            );
        }
    }

    #[test]
    fn leap_years() {
        // 1403 was a leap year, 1404 is not
        assert!(is_leap_jalaali_year(1403));
        assert!(!is_leap_jalaali_year(1404));
    }

    #[test]
    fn persian_digits() {
        assert_eq!(to_persian_digits("2026-12-31"), "۲۰۲۶-۱۲-۳۱");
        assert_eq!(to_persian_digits("abc"), "abc");
    }
}
