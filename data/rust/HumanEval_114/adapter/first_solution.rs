/// Given a slice of integers `nums`, finds the minimum sum of any non-empty
/// sub-array (contiguous run of elements) of `nums`.
///
/// `nums` contains at least one element.
///
/// # Examples
///
/// ```
/// assert_eq!(min_sub_array_sum(&[2, 3, 4, 1, 2, 4]), 1);
/// assert_eq!(min_sub_array_sum(&[-1, -2, -3]), -6);
/// ```
pub fn min_sub_array_sum(nums: &[i64]) -> i64 {
    let mut current = nums[0];
    let mut best = current;
    for &x in &nums[1..] {
        // Extend the previous sub-array only when it lowers the sum.
        current = current.min(0) + x;
        best = best.min(current);
    }
    best
}
