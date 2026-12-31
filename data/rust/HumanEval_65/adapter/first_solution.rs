/// Circularly shifts the decimal digits of the non-negative integer `x` to the
/// right by `shift` places (`shift >= 0`) and returns the result as a `String`.
///
/// If `shift` is greater than the number of digits, returns the digits reversed.
///
/// # Examples
///
/// ```
/// assert_eq!(circular_shift(12, 1), "21");
/// assert_eq!(circular_shift(12, 2), "12");
/// ```
pub fn circular_shift(x: i64, shift: i64) -> String {
    let digits = x.to_string();
    let n = digits.len();
    if shift > n as i64 {
        return digits.chars().rev().collect();
    }
    let (left, right) = digits.split_at(n - shift as usize);
    format!("{right}{left}")
}
