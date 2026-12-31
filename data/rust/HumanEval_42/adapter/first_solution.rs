/// Returns a vector with the elements of `l` incremented by 1.
///
/// # Examples
///
/// ```
/// assert_eq!(incr_list(&[1, 2, 3]), vec![2, 3, 4]);
/// assert_eq!(
///     incr_list(&[5, 3, 5, 2, 3, 3, 9, 0, 123]),
///     vec![6, 4, 6, 3, 4, 4, 10, 1, 124]
/// );
/// ```
pub fn incr_list(l: &[i64]) -> Vec<i64> {
    l.iter().map(|x| x + 1).collect()
}
