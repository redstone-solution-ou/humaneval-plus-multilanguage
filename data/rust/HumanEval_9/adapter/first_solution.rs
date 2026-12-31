/// From a given slice of integers, generates a vector of the rolling maximum
/// element found up to each moment in the sequence.
///
/// # Examples
///
/// ```
/// assert_eq!(rolling_max(&[1, 2, 3, 2, 3, 4, 2]), vec![1, 2, 3, 3, 3, 4, 4]);
/// ```
pub fn rolling_max(numbers: &[i64]) -> Vec<i64> {
    numbers
        .iter()
        .scan(i64::MIN, |max, &n| {
            *max = n.max(*max);
            Some(*max)
        })
        .collect()
}
