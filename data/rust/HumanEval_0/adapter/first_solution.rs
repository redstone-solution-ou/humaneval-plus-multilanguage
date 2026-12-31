/// Checks whether any two numbers in the given slice are closer to each other
/// than the given threshold.
///
/// # Examples
///
/// ```
/// assert_eq!(has_close_elements(&[1.0, 2.0, 3.0], 0.5), false);
/// assert_eq!(has_close_elements(&[1.0, 2.8, 3.0, 4.0, 5.0, 2.0], 0.3), true);
/// ```
pub fn has_close_elements(numbers: &[f64], threshold: f64) -> bool {
    numbers.iter().enumerate().any(|(i, a)| {
        numbers[i + 1..]
            .iter()
            .any(|b| (a - b).abs() < threshold)
    })
}
