/// Given a non-negative integer `n`, returns the sum of its decimal digits,
/// written as a binary string (without any prefix).
///
/// # Constraints
///
/// `0 <= n <= 10000`
///
/// # Examples
///
/// ```
/// // The sum of the digits is 1.
/// assert_eq!(solve(1000), "1");
/// // The sum of the digits is 6.
/// assert_eq!(solve(150), "110");
/// // The sum of the digits is 12.
/// assert_eq!(solve(147), "1100");
/// ```
pub fn solve(n: i64) -> String {
    let mut rest = n;
    let mut sum = 0;
    while rest > 0 {
        sum += rest % 10;
        rest /= 10;
    }
    format!("{sum:b}")
}
