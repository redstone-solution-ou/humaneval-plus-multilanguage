/// Returns a string containing the space-delimited numbers from 0 up to `n`, inclusive.
///
/// # Examples
///
/// ```
/// assert_eq!(string_sequence(0), "0");
/// assert_eq!(string_sequence(5), "0 1 2 3 4 5");
/// ```
pub fn string_sequence(n: i64) -> String {
    (0..=n)
        .map(|i| i.to_string())
        .collect::<Vec<_>>()
        .join(" ")
}
