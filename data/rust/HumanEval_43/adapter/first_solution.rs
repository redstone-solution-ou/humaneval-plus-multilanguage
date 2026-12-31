use std::collections::HashSet;

/// Takes a slice of integers and returns `true` if there are two distinct
/// elements (elements at different positions) in the slice that sum to zero,
/// and `false` otherwise.
///
/// # Examples
///
/// ```
/// assert_eq!(pairs_sum_to_zero(&[1, 3, 5, 0]), false);
/// assert_eq!(pairs_sum_to_zero(&[1, 3, -2, 1]), false);
/// assert_eq!(pairs_sum_to_zero(&[1, 2, 3, 7]), false);
/// assert_eq!(pairs_sum_to_zero(&[2, 4, -5, 3, 5, 7]), true);
/// assert_eq!(pairs_sum_to_zero(&[1]), false);
/// ```
pub fn pairs_sum_to_zero(l: &[i64]) -> bool {
    let mut seen = HashSet::with_capacity(l.len());
    for &x in l {
        // `i64::MIN` has no negation in `i64`, so it cannot be part of a pair.
        if x.checked_neg().is_some_and(|neg| seen.contains(&neg)) {
            return true;
        }
        seen.insert(x);
    }
    false
}
