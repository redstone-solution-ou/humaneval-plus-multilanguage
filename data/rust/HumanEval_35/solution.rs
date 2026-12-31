/// Returns the maximum element of the non-empty slice `numbers`.
///
/// # Examples
///
/// ```
/// assert_eq!(max_element(&[1.0, 2.0, 3.0]), 3.0);
/// assert_eq!(
///     max_element(&[5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0]),
///     123.0
/// );
/// ```
pub fn max_element(numbers: &[f64]) -> f64 {
    numbers
        .iter()
        .copied()
        .reduce(f64::max)
        .expect("the slice must not be empty")
}
