/// Given a positive integer `n`, you have to make a pile of `n` levels of stones.
///
/// The first level has `n` stones.
/// The number of stones in the next level is:
/// - the next odd number if `n` is odd.
/// - the next even number if `n` is even.
///
/// Returns the number of stones in each level in a vector, where the element at
/// index `i` represents the number of stones in level `i + 1`.
///
/// # Examples
///
/// ```
/// assert_eq!(make_a_pile(3), vec![3, 5, 7]);
/// ```
pub fn make_a_pile(n: i64) -> Vec<i64> {
    (0..n).map(|i| n + 2 * i).collect()
}
