/// Returns the given integers sorted in ascending order according to the sum
/// of their digits.
///
/// If several items have the same digit sum, they are ordered by their index in
/// the original slice.
///
/// For a negative number, the leading digit counts as negative: the digit sum
/// of `-12` is `-1 + 2 = 1`.
///
/// # Examples
///
/// ```
/// assert_eq!(order_by_points(&[1, 11, -1, -11, -12]), vec![-1, -11, 1, -12, 11]);
/// assert_eq!(order_by_points(&[]), vec![]);
/// ```
pub fn order_by_points(nums: &[i64]) -> Vec<i64> {
    todo!()
}
