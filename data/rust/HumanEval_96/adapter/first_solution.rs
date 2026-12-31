/// Returns all the prime numbers that are strictly less than `n`, in ascending order.
///
/// `n` is a non-negative integer.
///
/// # Examples
///
/// ```
/// assert_eq!(count_up_to(5), vec![2, 3]);
/// assert_eq!(count_up_to(11), vec![2, 3, 5, 7]);
/// assert_eq!(count_up_to(0), vec![]);
/// assert_eq!(count_up_to(20), vec![2, 3, 5, 7, 11, 13, 17, 19]);
/// assert_eq!(count_up_to(1), vec![]);
/// assert_eq!(count_up_to(18), vec![2, 3, 5, 7, 11, 13, 17]);
/// ```
pub fn count_up_to(n: i64) -> Vec<i64> {
    (2..n).filter(|&candidate| is_prime(candidate)).collect()
}

/// Returns `true` if `n` is a prime number.
fn is_prime(n: i64) -> bool {
    n >= 2
        && (2..)
            .take_while(|&divisor| divisor <= n / divisor)
            .all(|divisor| n % divisor != 0)
}
