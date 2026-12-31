/// Returns `true` if the given number is prime, and `false` otherwise.
///
/// Numbers less than 2, including all negative numbers, are not prime.
///
/// # Examples
///
/// ```
/// assert_eq!(is_prime(6), false);
/// assert_eq!(is_prime(101), true);
/// assert_eq!(is_prime(11), true);
/// assert_eq!(is_prime(13441), true);
/// assert_eq!(is_prime(61), true);
/// assert_eq!(is_prime(4), false);
/// assert_eq!(is_prime(1), false);
/// ```
pub fn is_prime(n: i64) -> bool {
    if n < 2 {
        return false;
    }
    if n % 2 == 0 {
        return n == 2;
    }
    let mut d = 3;
    // `d <= n / d` is `d * d <= n` without the risk of overflow.
    while d <= n / d {
        if n % d == 0 {
            return false;
        }
        d += 2;
    }
    true
}
