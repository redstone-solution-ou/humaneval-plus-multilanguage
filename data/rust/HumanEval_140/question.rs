/// Replaces the spaces in `text`.
///
/// Every run of more than 2 consecutive spaces is replaced with a single `-`.
/// Every other space is replaced with an underscore, so a run of exactly
/// 2 spaces becomes `__`.
///
/// A character is a Unicode code point (a `char`), not a byte or a UTF-16
/// unit. The text may contain non-ASCII characters. Only the space character
/// `' '` (U+0020) counts as a space; all other characters are kept unchanged.
///
/// # Examples
///
/// ```
/// assert_eq!(fix_spaces("Example"), "Example");
/// assert_eq!(fix_spaces("Example 1"), "Example_1");
/// assert_eq!(fix_spaces(" Example 2"), "_Example_2");
/// assert_eq!(fix_spaces(" Example   3"), "_Example-3");
/// ```
pub fn fix_spaces(text: &str) -> String {
    todo!()
}
