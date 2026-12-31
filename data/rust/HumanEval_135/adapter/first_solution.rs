/// Returns the largest index of an element which is not greater than or equal
/// to the element immediately preceding it. If no such element exists, returns
/// `-1`. The given slice will not contain duplicate values.
///
/// # Examples
///
/// ```
/// assert_eq!(can_arrange(&[1.0, 2.0, 4.0, 3.0, 5.0]), 3);
/// assert_eq!(can_arrange(&[1.0, 2.0, 3.0]), -1);
/// ```
pub fn can_arrange(arr: &[f64]) -> i64 {
    arr.windows(2)
        .rposition(|pair| pair[1] < pair[0])
        .map_or(-1, |i| i as i64 + 1)
}
