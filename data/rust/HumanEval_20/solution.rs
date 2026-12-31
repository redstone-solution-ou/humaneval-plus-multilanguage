/// From a supplied slice of numbers (of length at least two), selects the two that are
/// the closest to each other and returns them in order (smaller number, larger number).
///
/// # Examples
///
/// ```
/// assert_eq!(find_closest_elements(&[1.0, 2.0, 3.0, 4.0, 5.0, 2.2]), (2.0, 2.2));
/// assert_eq!(find_closest_elements(&[1.0, 2.0, 3.0, 4.0, 5.0, 2.0]), (2.0, 2.0));
/// ```
pub fn find_closest_elements(numbers: &[f64]) -> (f64, f64) {
    let mut sorted = numbers.to_vec();
    sorted.sort_by(f64::total_cmp);

    // The closest two numbers are neighbors in sorted order.
    let mut closest = (sorted[0], sorted[1]);
    for pair in sorted.windows(2) {
        if pair[1] - pair[0] < closest.1 - closest.0 {
            closest = (pair[0], pair[1]);
        }
    }
    closest
}
