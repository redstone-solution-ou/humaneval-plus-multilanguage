/// Computes the average of the integers from `n` through `m` (including `n` and `m`),
/// rounds it to the nearest integer, and returns the result in binary, as a string
/// with the prefix `0b`.
///
/// `n` and `m` are positive. An average that is exactly halfway between two integers
/// is rounded to the even one (for example, 26.5 is rounded to 26).
///
/// Returns `None` if `n` is greater than `m`.
///
/// # Examples
///
/// ```
/// assert_eq!(rounded_avg(1, 5), Some("0b11".to_string()));
/// assert_eq!(rounded_avg(7, 5), None);
/// assert_eq!(rounded_avg(10, 20), Some("0b1111".to_string()));
/// assert_eq!(rounded_avg(20, 33), Some("0b11010".to_string()));
/// ```
pub fn rounded_avg(n: i64, m: i64) -> Option<String> {
    if n > m {
        return None;
    }
    // The average of consecutive integers is the midpoint of the two ends.
    let distance = m - n;
    let floor = n + distance / 2;
    let is_half = distance % 2 != 0;
    // Round a tie to the even neighbour.
    let rounded = if is_half && floor % 2 != 0 {
        floor + 1
    } else {
        floor
    };
    Some(format!("{rounded:#b}"))
}
