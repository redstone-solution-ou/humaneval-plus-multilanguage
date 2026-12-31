/// Given a non-empty slice of integers `arr` and an integer `k`, returns
/// the sum of the elements with at most two digits from the first `k`
/// elements of `arr`.
///
/// The sign of a negative number does not count as a digit.
///
/// # Constraints
///
/// 1. `1 <= arr.len() <= 100`
/// 2. `1 <= k <= arr.len()`
///
/// # Examples
///
/// ```
/// // 24 is the sum of 21 + 3
/// assert_eq!(add_elements(&[111, 21, 3, 4000, 5, 6, 7, 8, 9], 4), 24);
/// ```
pub fn add_elements(arr: &[i64], k: usize) -> i64 {
    arr.iter()
        .take(k)
        .filter(|x| x.unsigned_abs() < 100)
        .sum()
}
