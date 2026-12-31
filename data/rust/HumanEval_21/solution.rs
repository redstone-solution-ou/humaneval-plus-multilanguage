/// Given a slice of numbers (of at least two elements), applies a linear transform to it,
/// such that the smallest number becomes 0 and the largest becomes 1.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     rescale_to_unit(&[1.0, 2.0, 3.0, 4.0, 5.0]),
///     vec![0.0, 0.25, 0.5, 0.75, 1.0]
/// );
/// ```
pub fn rescale_to_unit(numbers: &[f64]) -> Vec<f64> {
    let min = numbers.iter().copied().fold(f64::INFINITY, f64::min);
    let max = numbers.iter().copied().fold(f64::NEG_INFINITY, f64::max);
    let range = max - min;
    numbers.iter().map(|&x| (x - min) / range).collect()
}
