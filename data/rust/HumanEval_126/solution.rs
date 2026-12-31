/// Given a slice of numbers, returns whether or not they are sorted
/// in ascending order. If the slice has more than 1 duplicate of the same
/// number, returns `false`. Assume no negative numbers and only integers.
///
/// # Examples
///
/// ```
/// assert_eq!(is_sorted(&[5]), true);
/// assert_eq!(is_sorted(&[1, 2, 3, 4, 5]), true);
/// assert_eq!(is_sorted(&[1, 3, 2, 4, 5]), false);
/// assert_eq!(is_sorted(&[1, 2, 3, 4, 5, 6]), true);
/// assert_eq!(is_sorted(&[1, 2, 3, 4, 5, 6, 7]), true);
/// assert_eq!(is_sorted(&[1, 3, 2, 4, 5, 6, 7]), false);
/// assert_eq!(is_sorted(&[1, 2, 2, 3, 3, 4]), true);
/// assert_eq!(is_sorted(&[1, 2, 2, 2, 3, 4]), false);
/// ```
pub fn is_sorted(lst: &[i64]) -> bool {
    let ascending = lst.windows(2).all(|w| w[0] <= w[1]);
    // In an ascending slice, equal numbers are adjacent.
    ascending && lst.windows(3).all(|w| w[0] != w[2])
}
