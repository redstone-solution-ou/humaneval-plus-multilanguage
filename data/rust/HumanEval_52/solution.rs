/// Returns `true` if all the numbers in `numbers` are strictly below `threshold`.
///
/// # Examples
///
/// ```
/// assert_eq!(below_threshold(&[1.0, 2.0, 4.0, 10.0], 100.0), true);
/// assert_eq!(below_threshold(&[1.0, 20.0, 4.0, 10.0], 5.0), false);
/// ```
pub fn below_threshold(numbers: &[f64], threshold: f64) -> bool {
    numbers.iter().all(|&x| x < threshold)
}
