/// Returns the prime factors of `n`, ordered from smallest to largest.
///
/// Each factor is listed as many times as it appears in the factorization,
/// so the product of all the returned factors is equal to `n`.
///
/// # Examples
///
/// ```
/// assert_eq!(factorize(8), vec![2, 2, 2]);
/// assert_eq!(factorize(25), vec![5, 5]);
/// assert_eq!(factorize(70), vec![2, 5, 7]);
/// ```
pub fn factorize(n: i64) -> Vec<i64> {
    let mut factors = Vec::new();
    let mut remaining = n;
    let mut divisor = 2;
    while divisor <= remaining / divisor {
        if remaining % divisor == 0 {
            factors.push(divisor);
            remaining /= divisor;
        } else {
            divisor += 1;
        }
    }
    if remaining > 1 {
        factors.push(remaining);
    }
    factors
}
