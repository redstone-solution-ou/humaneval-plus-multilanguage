/// Returns the greatest common divisor of two integers `a` and `b`.
///
/// # Examples
///
/// ```
/// assert_eq!(greatest_common_divisor(3, 5), 1);
/// assert_eq!(greatest_common_divisor(25, 15), 5);
/// ```
pub fn greatest_common_divisor(a: i64, b: i64) -> i64 {
    let (mut x, mut y) = (a, b);
    while y != 0 {
        (x, y) = (y, x.wrapping_rem(y));
    }
    x.abs()
}
