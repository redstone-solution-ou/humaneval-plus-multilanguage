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
    let mut sorted = nums.to_vec();
    // `sort_by_key` is stable, so ties keep their original order.
    sorted.sort_by_key(|&n| digit_sum(n));
    sorted
}

/// Sums the decimal digits of `n`; the leading digit carries the sign of `n`.
fn digit_sum(n: i64) -> i64 {
    let mut rest = n.unsigned_abs();
    let mut sum = 0;
    while rest >= 10 {
        sum += (rest % 10) as i64;
        rest /= 10;
    }
    let leading = rest as i64;
    if n < 0 { sum - leading } else { sum + leading }
}
