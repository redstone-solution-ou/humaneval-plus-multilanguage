/// Transforms the entries of a slice of integers according to their (0-based) index
/// and returns the sum of all the resulting entries.
///
/// - If the index is a multiple of 3, the entry is squared.
/// - If the index is a multiple of 4 and not a multiple of 3, the entry is cubed.
/// - Otherwise, the entry is left unchanged.
///
/// The squares, the cubes and their sum may not fit in an `i64`, so the result is an `i128`.
///
/// # Examples
///
/// ```
/// assert_eq!(sum_squares(&[1, 2, 3]), 6);
/// assert_eq!(sum_squares(&[]), 0);
/// assert_eq!(sum_squares(&[-1, -5, 2, -1, -5]), -126);
/// ```
pub fn sum_squares(lst: &[i64]) -> i128 {
    lst.iter()
        .enumerate()
        .map(|(i, &x)| {
            let x = i128::from(x);
            if i % 3 == 0 {
                x * x
            } else if i % 4 == 0 {
                x * x * x
            } else {
                x
            }
        })
        .sum()
}
