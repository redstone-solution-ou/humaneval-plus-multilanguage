/// Returns the sum of the integers from 1 to `n`, inclusive.
///
/// # Examples
///
/// ```
/// assert_eq!(sum_to_n(30), 465);
/// assert_eq!(sum_to_n(100), 5050);
/// assert_eq!(sum_to_n(5), 15);
/// assert_eq!(sum_to_n(10), 55);
/// assert_eq!(sum_to_n(1), 1);
/// ```
pub fn sum_to_n(n: i64) -> i64 {
    (1..=n).sum()
}
