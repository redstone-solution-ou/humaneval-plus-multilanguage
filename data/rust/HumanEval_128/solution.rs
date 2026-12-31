/// Returns the sum of the magnitudes of the integers in `arr`, multiplied by
/// the product of the signs of all its numbers, where each sign is
/// represented by 1, -1 or 0.
///
/// Returns `None` if `arr` is empty.
///
/// # Examples
///
/// ```
/// assert_eq!(prod_signs(&[1, 2, 2, -4]), Some(-9));
/// assert_eq!(prod_signs(&[0, 1]), Some(0));
/// assert_eq!(prod_signs(&[]), None);
/// ```
pub fn prod_signs(arr: &[i64]) -> Option<i64> {
    if arr.is_empty() {
        return None;
    }
    let sign: i64 = arr.iter().map(|x| x.signum()).product();
    let magnitude: i64 = arr.iter().map(|x| x.abs()).sum();
    Some(sign * magnitude)
}
