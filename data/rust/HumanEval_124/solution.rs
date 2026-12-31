/// Validates a date string: returns `true` if the date is valid, and `false`
/// otherwise.
///
/// The date is valid if all of the following rules are satisfied:
///
/// 1. The date string is not empty.
/// 2. The number of days is not less than 1 or higher than 31 for months
///    1, 3, 5, 7, 8, 10, 12. The number of days is not less than 1 or higher
///    than 30 for months 4, 6, 9, 11. The number of days is not less than 1 or
///    higher than 29 for month 2.
/// 3. The month is not less than 1 or higher than 12.
/// 4. The date is in the format `mm-dd-yyyy` (exactly two digits, two digits
///    and four digits, separated by `-`).
///
/// # Examples
///
/// ```
/// assert_eq!(valid_date("03-11-2000"), true);
/// assert_eq!(valid_date("15-01-2012"), false);
/// assert_eq!(valid_date("04-0-2040"), false);
/// assert_eq!(valid_date("06-04-2020"), true);
/// assert_eq!(valid_date("06/04/2020"), false);
/// ```
pub fn valid_date(date: &str) -> bool {
    let bytes = date.as_bytes();
    if bytes.len() != 10 {
        return false;
    }
    let well_formed = bytes.iter().enumerate().all(|(i, b)| match i {
        2 | 5 => *b == b'-',
        _ => b.is_ascii_digit(),
    });
    if !well_formed {
        return false;
    }

    let month = two_digits(bytes[0], bytes[1]);
    let day = two_digits(bytes[3], bytes[4]);
    let max_day = match month {
        1 | 3 | 5 | 7 | 8 | 10 | 12 => 31,
        4 | 6 | 9 | 11 => 30,
        2 => 29,
        _ => return false,
    };
    (1..=max_day).contains(&day)
}

/// Returns the value of two ASCII digits.
fn two_digits(tens: u8, ones: u8) -> u8 {
    (tens - b'0') * 10 + (ones - b'0')
}
