/// Returns the number of elements of `arr` whose sum of digits is greater than 0.
///
/// If a number is negative, then its first signed digit is negative:
/// for example, `-123` has the signed digits `-1`, `2` and `3`.
///
/// # Examples
///
/// ```
/// assert_eq!(count_nums(&[]), 0);
/// assert_eq!(count_nums(&[-1, 11, -11]), 1);
/// assert_eq!(count_nums(&[1, 1, 2]), 3);
/// ```
pub fn count_nums(arr: &[i64]) -> usize {
    arr.iter().filter(|&&n| signed_digit_sum(n) > 0).count()
}

/// Sums the decimal digits of `n`; the first digit counts as negative if `n` is negative.
fn signed_digit_sum(n: i64) -> i64 {
    // `unsigned_abs` is also correct for `i64::MIN`.
    let mut rest = n.unsigned_abs();
    let mut sum = 0i64;
    while rest >= 10 {
        sum += (rest % 10) as i64;
        rest /= 10;
    }
    let first = rest as i64;
    if n < 0 { sum - first } else { sum + first }
}
