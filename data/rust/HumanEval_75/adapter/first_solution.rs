/// Returns `true` if `a` is the product of exactly 3 prime numbers, and
/// `false` otherwise.
///
/// The primes do not have to be distinct. `a` is always less than 100, and it
/// may be zero or negative.
///
/// # Examples
///
/// ```
/// // 30 = 2 * 3 * 5
/// assert_eq!(is_multiply_prime(30), true);
/// ```
pub fn is_multiply_prime(a: i64) -> bool {
    a > 1 && count_prime_factors(a) == 3
}

/// Counts the prime factors of `n` with multiplicity, for `n > 1`.
fn count_prime_factors(mut n: i64) -> u32 {
    let mut count = 0;
    let mut divisor = 2;
    while divisor <= n / divisor {
        while n % divisor == 0 {
            n /= divisor;
            count += 1;
        }
        divisor += 1;
    }
    if n > 1 {
        count += 1;
    }
    count
}
