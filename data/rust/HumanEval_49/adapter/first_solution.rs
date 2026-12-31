/// Returns 2^n modulo p (be aware of numerics).
///
/// `n` is non-negative and `p` is positive.
///
/// # Examples
///
/// ```
/// assert_eq!(modp(3, 5), 3);
/// assert_eq!(modp(1101, 101), 2);
/// assert_eq!(modp(0, 101), 1);
/// assert_eq!(modp(3, 11), 8);
/// assert_eq!(modp(100, 101), 1);
/// ```
pub fn modp(n: i64, p: i64) -> i64 {
    // The products are computed in i128, so they cannot overflow.
    let modulus = i128::from(p);
    let mut result = 1 % modulus;
    let mut base = 2 % modulus;
    let mut exp = n;
    while exp > 0 {
        if exp & 1 == 1 {
            result = result * base % modulus;
        }
        base = base * base % modulus;
        exp >>= 1;
    }
    result as i64
}
