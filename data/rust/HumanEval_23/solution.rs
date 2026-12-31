/// Returns the length of the given string.
///
/// The length is the number of characters, where a character is a Unicode
/// code point (not a byte and not a UTF-16 unit). The string can hold
/// non-ASCII text.
///
/// # Examples
///
/// ```
/// assert_eq!(strlen(""), 0);
/// assert_eq!(strlen("abc"), 3);
/// ```
pub fn strlen(string: &str) -> i64 {
    string.chars().count() as i64
}
