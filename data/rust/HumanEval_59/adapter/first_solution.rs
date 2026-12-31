/// Returns the largest prime factor of `n`.
///
/// Assume that `n > 1` and that `n` is not a prime.
///
/// # Examples
///
/// ```
/// assert_eq!(largest_prime_factor(13195), 29);
/// assert_eq!(largest_prime_factor(2048), 2);
/// ```
pub fn largest_prime_factor(n: i64) -> i64 {
    let mut remaining = n;
    let mut largest = 1;
    let mut factor = 2;
    while factor <= remaining / factor {
        if remaining % factor == 0 {
            largest = factor;
            remaining /= factor;
        } else {
            factor += 1;
        }
    }
    // What is left is either 1 or the largest prime factor.
    if remaining > 1 { remaining } else { largest }
}
