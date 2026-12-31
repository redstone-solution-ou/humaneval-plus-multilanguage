/// Returns all non-empty prefixes of `string`, from shortest to longest.
///
/// A character is a Unicode code point (a `char`), not a byte or a UTF-16
/// unit: each prefix is one `char` longer than the previous one. The input may
/// contain non-ASCII text.
///
/// # Examples
///
/// ```
/// assert_eq!(all_prefixes("abc"), ["a", "ab", "abc"]);
/// ```
pub fn all_prefixes(string: &str) -> Vec<&str> {
    string
        .char_indices()
        .map(|(start, ch)| &string[..start + ch.len_utf8()])
        .collect()
}
