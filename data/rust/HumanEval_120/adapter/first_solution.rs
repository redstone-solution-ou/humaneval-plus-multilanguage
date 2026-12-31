/// Given a slice `arr` of integers and a non-negative integer `k`, returns a
/// vector of length `k` with the `k` largest numbers in `arr`, sorted in
/// ascending order.
///
/// # Examples
///
/// ```
/// assert_eq!(maximum(&[-3, -4, 5], 3), vec![-4, -3, 5]);
/// assert_eq!(maximum(&[4, -4, 4], 2), vec![4, 4]);
/// assert_eq!(maximum(&[-3, 2, 1, 2, -1, -2, 1], 1), vec![2]);
/// ```
///
/// # Notes
///
/// 1. The length of `arr` is in the range `1..=1000`.
/// 2. The elements of `arr` are in the range `-1000..=1000`.
/// 3. `0 <= k <= arr.len()`
pub fn maximum(arr: &[i64], k: usize) -> Vec<i64> {
    let mut sorted = arr.to_vec();
    sorted.sort_unstable();
    sorted.split_off(sorted.len().saturating_sub(k))
}
