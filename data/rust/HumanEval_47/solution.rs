/// Returns the median of the elements in the slice `l`.
///
/// The elements are in no particular order. When the number of elements is
/// even, the median is the mean of the two middle elements in sorted order.
/// The slice is never empty and contains no NaN.
///
/// # Examples
///
/// ```
/// assert_eq!(median(&[3.0, 1.0, 2.0, 4.0, 5.0]), 3.0);
/// assert_eq!(median(&[-10.0, 4.0, 6.0, 1000.0, 10.0, 20.0]), 8.0);
/// ```
pub fn median(l: &[f64]) -> f64 {
    let mut sorted = l.to_vec();
    sorted.sort_by(f64::total_cmp);
    let mid = sorted.len() / 2;
    if sorted.len() % 2 == 1 {
        sorted[mid]
    } else {
        (sorted[mid - 1] + sorted[mid]) / 2.0
    }
}
