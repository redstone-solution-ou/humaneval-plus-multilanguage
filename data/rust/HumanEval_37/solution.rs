/// Returns a vector with the same values as `l` at the odd indices, while its
/// values at the even indices are the values at the even indices of `l`, but
/// sorted in ascending order.
///
/// Indices are zero-based.
///
/// # Examples
///
/// ```
/// assert_eq!(sort_even(&[1, 2, 3]), vec![1, 2, 3]);
/// assert_eq!(sort_even(&[5, 6, 3, 4]), vec![3, 6, 5, 4]);
/// ```
pub fn sort_even(l: &[i64]) -> Vec<i64> {
    let mut evens: Vec<i64> = l.iter().copied().step_by(2).collect();
    evens.sort_unstable();

    let mut result = l.to_vec();
    for (slot, value) in result.iter_mut().step_by(2).zip(evens) {
        *slot = value;
    }
    result
}
