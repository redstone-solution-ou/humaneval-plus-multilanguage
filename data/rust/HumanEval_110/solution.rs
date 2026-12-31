/// Determines whether it is possible to exchange elements between two slices
/// of integers so that `lst1` ends up containing only even numbers.
///
/// There is no limit on the number of elements exchanged between `lst1` and
/// `lst2`.
///
/// Returns `"YES"` if some exchange of elements between `lst1` and `lst2`
/// makes every element of `lst1` even, and `"NO"` otherwise.
///
/// It is assumed that the input slices are non-empty.
///
/// # Examples
///
/// ```
/// assert_eq!(exchange(&[1, 2, 3, 4], &[1, 2, 3, 4]), "YES");
/// assert_eq!(exchange(&[1, 2, 3, 4], &[1, 5, 3, 4]), "NO");
/// ```
pub fn exchange(lst1: &[i64], lst2: &[i64]) -> &'static str {
    let evens = lst1.iter().chain(lst2).filter(|&&x| x % 2 == 0).count();
    if evens >= lst1.len() { "YES" } else { "NO" }
}
