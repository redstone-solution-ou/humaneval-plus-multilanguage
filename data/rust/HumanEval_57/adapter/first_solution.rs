/// Returns `true` if the elements of the slice are monotonically increasing or decreasing.
///
/// # Examples
///
/// ```
/// assert_eq!(monotonic(&[1, 2, 4, 20]), true);
/// assert_eq!(monotonic(&[1, 20, 4, 10]), false);
/// assert_eq!(monotonic(&[4, 1, 0, -10]), true);
/// ```
pub fn monotonic(l: &[i64]) -> bool {
    l.is_sorted() || l.is_sorted_by(|a, b| a >= b)
}
