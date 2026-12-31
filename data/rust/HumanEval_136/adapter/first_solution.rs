/// Returns a tuple `(a, b)`, where `a` is the largest of the negative integers
/// and `b` is the smallest of the positive integers in a list.
/// If there are no negative or no positive integers, the corresponding
/// element is `None`.
///
/// # Examples
///
/// ```
/// assert_eq!(largest_smallest_integers(&[2, 4, 1, 3, 5, 7]), (None, Some(1)));
/// assert_eq!(largest_smallest_integers(&[]), (None, None));
/// assert_eq!(largest_smallest_integers(&[0]), (None, None));
/// ```
pub fn largest_smallest_integers(lst: &[i64]) -> (Option<i64>, Option<i64>) {
    let largest_negative = lst.iter().copied().filter(|&x| x < 0).max();
    let smallest_positive = lst.iter().copied().filter(|&x| x > 0).min();
    (largest_negative, smallest_positive)
}
