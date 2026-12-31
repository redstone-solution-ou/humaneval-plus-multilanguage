/// Returns the sum of the squares of the numbers in `lst`, where each number
/// is first rounded up to the nearest integer (its ceiling).
///
/// The sum of an empty slice is `0`.
///
/// # Examples
///
/// ```
/// assert_eq!(sum_squares(&[1.0, 2.0, 3.0]), 14);
/// assert_eq!(sum_squares(&[1.0, 4.0, 9.0]), 98);
/// assert_eq!(sum_squares(&[1.0, 3.0, 5.0, 7.0]), 84);
/// assert_eq!(sum_squares(&[1.4, 4.2, 0.0]), 29);
/// assert_eq!(sum_squares(&[-2.4, 1.0, 1.0]), 6);
/// ```
pub fn sum_squares(lst: &[f64]) -> i64 {
    lst.iter()
        .map(|x| {
            let n = x.ceil() as i64;
            n * n
        })
        .sum()
}
