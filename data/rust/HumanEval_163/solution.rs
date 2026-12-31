/// Given two positive integers `a` and `b`, returns the even digits between
/// `a` and `b` (inclusive), in ascending order.
///
/// The bounds may be given in either order.
///
/// # Examples
///
/// ```
/// assert_eq!(generate_integers(2, 8), vec![2, 4, 6, 8]);
/// assert_eq!(generate_integers(8, 2), vec![2, 4, 6, 8]);
/// assert_eq!(generate_integers(10, 14), vec![]);
/// ```
pub fn generate_integers(a: i64, b: i64) -> Vec<i64> {
    let (low, high) = (a.min(b), a.max(b));
    [2, 4, 6, 8]
        .into_iter()
        .filter(|digit| (low..=high).contains(digit))
        .collect()
}
