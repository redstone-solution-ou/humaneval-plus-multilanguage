/// Given a string `s`, counts the uppercase vowels (`A`, `E`, `I`, `O`, `U`)
/// at even indices.
///
/// Indices are zero-based and count characters (`char`s), not bytes.
///
/// # Examples
///
/// ```
/// assert_eq!(count_upper("aBCdEf"), 1);
/// assert_eq!(count_upper("abcdefg"), 0);
/// assert_eq!(count_upper("dBBE"), 0);
/// ```
pub fn count_upper(s: &str) -> i64 {
    s.chars()
        .step_by(2)
        .filter(|c| matches!(c, 'A' | 'E' | 'I' | 'O' | 'U'))
        .count() as i64
}
