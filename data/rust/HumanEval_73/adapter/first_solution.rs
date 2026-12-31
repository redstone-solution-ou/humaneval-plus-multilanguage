/// Given a slice `arr` of integers, returns the minimum number of elements that
/// need to be changed to make it palindromic. A palindromic slice reads the same
/// backwards and forwards. In one change, you can change one element to any other
/// value.
///
/// # Examples
///
/// ```
/// assert_eq!(smallest_change(&[1, 2, 3, 5, 4, 7, 9, 6]), 4);
/// assert_eq!(smallest_change(&[1, 2, 3, 4, 3, 2, 2]), 1);
/// assert_eq!(smallest_change(&[1, 2, 3, 2, 1]), 0);
/// ```
pub fn smallest_change(arr: &[i64]) -> usize {
    arr.iter()
        .zip(arr.iter().rev())
        .take(arr.len() / 2)
        .filter(|(a, b)| a != b)
        .count()
}
