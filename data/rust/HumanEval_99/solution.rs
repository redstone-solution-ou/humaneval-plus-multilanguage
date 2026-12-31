/// Takes a string slice representing a number and returns the closest integer
/// to it. If the number is equidistant from two integers, rounds it away from
/// zero.
///
/// # Examples
///
/// ```
/// assert_eq!(closest_integer("10"), 10);
/// assert_eq!(closest_integer("15.3"), 15);
/// ```
///
/// # Note
///
/// Rounding away from zero means that if the given number is equidistant from
/// two integers, the one you should return is the one that is the farthest
/// from zero. For example, `closest_integer("14.5")` should return `15` and
/// `closest_integer("-14.5")` should return `-15`.
pub fn closest_integer(value: &str) -> i64 {
    let text = value.trim();
    let (negative, digits) = match text.as_bytes().first() {
        Some(b'-') => (true, &text[1..]),
        Some(b'+') => (false, &text[1..]),
        _ => (false, text),
    };
    let (whole, fraction) = match digits.split_once('.') {
        Some((w, f)) => (w, f),
        None => (digits, ""),
    };
    let plain = !(whole.is_empty() && fraction.is_empty())
        && whole.bytes().all(|b| b.is_ascii_digit())
        && fraction.bytes().all(|b| b.is_ascii_digit());
    if plain {
        // Exact decimal arithmetic: an f64 cannot hold every i64.
        let mut magnitude: i128 = 0;
        let mut exact = true;
        for b in whole.bytes() {
            match magnitude
                .checked_mul(10)
                .and_then(|m| m.checked_add((b - b'0') as i128))
            {
                Some(m) => magnitude = m,
                None => {
                    exact = false;
                    break;
                }
            }
        }
        if exact {
            // A first fractional digit of 5 or more rounds away from zero.
            if fraction.bytes().next().map_or(false, |b| b >= b'5') {
                magnitude += 1;
            }
            let signed = if negative { -magnitude } else { magnitude };
            return signed.clamp(i64::MIN as i128, i64::MAX as i128) as i64;
        }
    }
    // Other notations (for example an exponent) go through f64.
    let number: f64 = text.parse().expect("value should represent a number");
    // `f64::round` rounds half-way cases away from zero.
    number.round() as i64
}
