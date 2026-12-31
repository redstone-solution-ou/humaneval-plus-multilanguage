/// Concatenates a slice of strings into a single string.
///
/// The strings may contain non-ASCII text. A character is a Unicode code point
/// (a `char`), not a byte or a UTF-16 unit, and every character is kept
/// unchanged and in order.
///
/// # Examples
///
/// ```
/// assert_eq!(concatenate(&[]), "");
/// assert_eq!(concatenate(&["a", "b", "c"]), "abc");
/// ```
pub fn concatenate(strings: &[&str]) -> String {
    strings.concat()
}
