/// Returns the largest number that divides `n` evenly and is smaller than `n`.
///
/// `n` is at least 2.
///
/// # Examples
///
/// ```
/// assert_eq!(largest_divisor(15), 5);
/// ```
pub fn largest_divisor(n: i64) -> i64 {
    // The largest proper divisor is n divided by its smallest prime factor.
    let mut d = 2;
    while d <= n / d {
        if n % d == 0 {
            return n / d;
        }
        d += 1;
    }
    1
}
