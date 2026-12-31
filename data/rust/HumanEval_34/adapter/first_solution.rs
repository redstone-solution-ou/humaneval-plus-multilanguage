/// Returns the sorted unique elements of a slice.
///
/// # Examples
///
/// ```
/// assert_eq!(unique(&[5, 3, 5, 2, 3, 3, 9, 0, 123]), vec![0, 2, 3, 5, 9, 123]);
/// ```
pub fn unique(l: &[i64]) -> Vec<i64> {
    let mut result = l.to_vec();
    result.sort_unstable();
    result.dedup();
    result
}
