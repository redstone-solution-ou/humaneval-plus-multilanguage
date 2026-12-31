/// Given a slice of non-negative integers, returns a sorted copy of it.
///
/// The copy is sorted in ascending order if the sum of the first and the last
/// elements of `array` is odd, and in descending order if that sum is even.
/// The sum itself may not fit in an `i64`.
///
/// An empty slice gives an empty vector.
///
/// # Examples
///
/// ```
/// assert_eq!(sort_array(&[]), vec![]);
/// assert_eq!(sort_array(&[5]), vec![5]);
/// assert_eq!(sort_array(&[2, 4, 3, 0, 1, 5]), vec![0, 1, 2, 3, 4, 5]);
/// assert_eq!(sort_array(&[2, 4, 3, 0, 1, 5, 6]), vec![6, 5, 4, 3, 2, 1, 0]);
/// ```
pub fn sort_array(array: &[i64]) -> Vec<i64> {
    let mut sorted = array.to_vec();
    sorted.sort_unstable();
    if let (Some(first), Some(last)) = (array.first(), array.last()) {
        // The sum is even exactly when both parities match; this cannot overflow.
        if (first ^ last) & 1 == 0 {
            sorted.reverse();
        }
    }
    sorted
}
