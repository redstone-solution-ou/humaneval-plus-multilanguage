/// Returns the greatest integer in `lst` that is greater than zero and whose
/// frequency is greater than or equal to the value of the integer itself.
///
/// `lst` is a non-empty slice of positive integers. The frequency of an integer
/// is the number of times it appears in the slice.
///
/// Returns `-1` if no such integer exists.
///
/// # Examples
///
/// ```
/// assert_eq!(search(&[4, 1, 2, 2, 3, 1]), 2);
/// assert_eq!(search(&[1, 2, 2, 3, 3, 3, 4, 4, 4]), 3);
/// assert_eq!(search(&[5, 5, 4, 4, 4]), -1);
/// ```
pub fn search(lst: &[i64]) -> i64 {
    let mut counts = std::collections::HashMap::<i64, i64>::new();
    for &x in lst {
        *counts.entry(x).or_insert(0) += 1;
    }
    counts
        .into_iter()
        .filter(|&(value, count)| value > 0 && count >= value)
        .map(|(value, _)| value)
        .max()
        .unwrap_or(-1)
}
