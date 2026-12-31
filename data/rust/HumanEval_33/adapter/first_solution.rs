/// Returns a copy of `values` in which the elements at indices divisible by
/// three are sorted in ascending order among those indices. The elements at
/// all other indices are left unchanged.
///
/// Indices are zero-based, so index 0 counts as divisible by three.
///
/// # Examples
///
/// ```
/// assert_eq!(sort_third(&[1, 2, 3]), vec![1, 2, 3]);
/// assert_eq!(sort_third(&[5, 6, 3, 4, 8, 9, 2]), vec![2, 6, 3, 4, 8, 9, 5]);
/// ```
pub fn sort_third(values: &[i64]) -> Vec<i64> {
    let mut thirds: Vec<i64> = values.iter().copied().step_by(3).collect();
    thirds.sort_unstable();

    let mut result = values.to_vec();
    for (slot, value) in result.iter_mut().step_by(3).zip(thirds) {
        *slot = value;
    }
    result
}
