/// Returns only the positive numbers in the slice, in their original order.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     get_positive(&[-1.0, 2.0, -4.0, 5.0, 6.0]),
///     vec![2.0, 5.0, 6.0]
/// );
/// assert_eq!(
///     get_positive(&[5.0, 3.0, -5.0, 2.0, -3.0, 3.0, 9.0, 0.0, 123.0, 1.0, -10.0]),
///     vec![5.0, 3.0, 2.0, 3.0, 9.0, 123.0, 1.0]
/// );
/// ```
pub fn get_positive(numbers: &[f64]) -> Vec<f64> {
    numbers.iter().copied().filter(|&x| x > 0.0).collect()
}
