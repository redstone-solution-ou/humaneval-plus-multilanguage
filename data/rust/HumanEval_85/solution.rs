/// Given a non-empty slice of integers `lst`, returns the sum of the even
/// elements that are at odd (0-based) indices.
///
/// # Examples
///
/// ```
/// assert_eq!(add(&[4, 2, 6, 7]), 2);
/// ```
pub fn add(lst: &[i64]) -> i64 {
    lst.iter()
        .skip(1)
        .step_by(2)
        .filter(|&&x| x % 2 == 0)
        .sum()
}
