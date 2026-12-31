/// Returns the 2nd smallest distinct element of a slice of integers.
///
/// Returns `None` if there is no such element. Duplicates count once, so a
/// slice whose elements are all equal has no 2nd smallest element.
///
/// # Examples
///
/// ```
/// assert_eq!(next_smallest(&[1, 2, 3, 4, 5]), Some(2));
/// assert_eq!(next_smallest(&[5, 1, 4, 3, 2]), Some(2));
/// assert_eq!(next_smallest(&[]), None);
/// assert_eq!(next_smallest(&[1, 1]), None);
/// ```
pub fn next_smallest(lst: &[i64]) -> Option<i64> {
    let smallest = *lst.iter().min()?;
    lst.iter().copied().filter(|&x| x > smallest).min()
}
