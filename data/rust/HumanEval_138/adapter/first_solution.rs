/// Returns `true` if `n` can be written as the sum of exactly 4 positive even numbers.
///
/// # Examples
///
/// ```
/// assert_eq!(is_equal_to_sum_even(4), false);
/// assert_eq!(is_equal_to_sum_even(6), false);
/// assert_eq!(is_equal_to_sum_even(8), true);
/// ```
pub fn is_equal_to_sum_even(n: i64) -> bool {
    n >= 8 && n % 2 == 0
}
