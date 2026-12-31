/// For a given slice of input numbers, calculates the Mean Absolute Deviation
/// around the mean of this dataset.
///
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (the mean in this case):
///
/// MAD = average | x - x_mean |
///
/// # Examples
///
/// ```
/// assert_eq!(mean_absolute_deviation(&[1.0, 2.0, 3.0, 4.0]), 1.0);
/// ```
pub fn mean_absolute_deviation(numbers: &[f64]) -> f64 {
    if numbers.is_empty() {
        return 0.0;
    }
    let n = numbers.len() as f64;
    let mean = numbers.iter().sum::<f64>() / n;
    numbers.iter().map(|x| (x - mean).abs()).sum::<f64>() / n
}
