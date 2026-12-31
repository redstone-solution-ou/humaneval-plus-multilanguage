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
    let number: f64 = value
        .trim()
        .parse()
        .expect("value should represent a number");
    // `f64::round` rounds half-way cases away from zero.
    number.round() as i64
}
