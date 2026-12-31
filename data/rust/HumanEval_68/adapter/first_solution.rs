/// Given a slice representing a branch of a tree that has non-negative integer nodes,
/// your task is to pluck one of the nodes and return it.
/// The plucked node should be the node with the smallest even value.
/// If multiple nodes with the same smallest even value are found, return the node that
/// has the smallest index.
///
/// The plucked node should be returned in a vector, `[smallest_value, its_index]`.
/// If there are no even values or the given slice is empty, return an empty vector.
///
/// # Examples
///
/// ```
/// // 2 has the smallest even value, and 2 has the smallest index.
/// assert_eq!(pluck(&[4, 2, 3]), vec![2, 1]);
///
/// // 2 has the smallest even value, and 2 has the smallest index.
/// assert_eq!(pluck(&[1, 2, 3]), vec![2, 1]);
///
/// assert_eq!(pluck(&[]), vec![]);
///
/// // 0 is the smallest value, but there are two zeros,
/// // so we will choose the first zero, which has the smallest index.
/// assert_eq!(pluck(&[5, 0, 3, 0, 4, 2]), vec![0, 1]);
/// ```
///
/// # Constraints
///
/// * `0 <= arr.len() <= 10000`
/// * `0 <= node value`
pub fn pluck(arr: &[i64]) -> Vec<i64> {
    // `min_by_key` returns the first of several equal minimums.
    arr.iter()
        .copied()
        .enumerate()
        .filter(|&(_, value)| value % 2 == 0)
        .min_by_key(|&(_, value)| value)
        .map_or_else(Vec::new, |(index, value)| vec![value, index as i64])
}
