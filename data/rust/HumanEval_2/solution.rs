/// Given a positive floating point number, it can be decomposed into
/// an integer part (largest integer not greater than the given number) and
/// decimals (leftover part always smaller than 1).
///
/// Returns the decimal part of the number.
///
/// # Examples
///
/// ```
/// assert_eq!(truncate_number(3.5), 0.5);
/// ```
pub fn truncate_number(number: f64) -> f64 {
    number.fract()
}
