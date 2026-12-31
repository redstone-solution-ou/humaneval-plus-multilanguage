/// Returns the product of the unit digits of two integers.
///
/// The unit digit of a negative number is the last digit of its absolute
/// value, so the result is never negative.
///
/// # Examples
///
/// ```
/// assert_eq!(multiply(148, 412), 16);
/// assert_eq!(multiply(19, 28), 72);
/// assert_eq!(multiply(2020, 1851), 0);
/// assert_eq!(multiply(14, -15), 20);
/// ```
pub fn multiply(a: i64, b: i64) -> i64 {
    (a % 10).abs() * (b % 10).abs()
}
