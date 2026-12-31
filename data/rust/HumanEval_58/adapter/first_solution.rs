use std::collections::BTreeSet;

/// Returns the unique elements that appear in both slices, sorted in ascending order.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     common(&[1, 4, 3, 34, 653, 2, 5], &[5, 7, 1, 5, 9, 653, 121]),
///     vec![1, 5, 653]
/// );
/// assert_eq!(common(&[5, 3, 2, 8], &[3, 2]), vec![2, 3]);
/// ```
pub fn common(l1: &[i64], l2: &[i64]) -> Vec<i64> {
    let s1: BTreeSet<i64> = l1.iter().copied().collect();
    let s2: BTreeSet<i64> = l2.iter().copied().collect();
    s1.intersection(&s2).copied().collect()
}
