/// Returns the integers of `arr` sorted in ascending order by the number of
/// ones in their binary representation. Integers with the same number of ones
/// are sorted by their value, in ascending order.
///
/// For a negative integer, count the ones in the binary representation of its
/// absolute value: for example, `-5` has two ones, like `5` (`101`).
///
/// # Examples
///
/// ```
/// assert_eq!(sort_array(&[1, 5, 2, 3, 4]), vec![1, 2, 4, 3, 5]);
/// assert_eq!(sort_array(&[-2, -3, -4, -5, -6]), vec![-4, -2, -6, -5, -3]);
/// assert_eq!(sort_array(&[1, 0, 2, 3, 4]), vec![0, 1, 2, 4, 3]);
/// ```
pub fn sort_array(arr: &[i64]) -> Vec<i64> {
    let mut sorted = arr.to_vec();
    sorted.sort_unstable_by_key(|&x| (x.unsigned_abs().count_ones(), x));
    sorted
}
