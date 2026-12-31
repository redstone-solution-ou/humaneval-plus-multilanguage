/// Filters a slice of strings, keeping only the ones that start with the given prefix.
///
/// The strings that are kept stay in their original order, and duplicates are preserved.
/// Every string starts with the empty prefix.
///
/// The strings may contain non-ASCII text. A character is a Unicode code point (a `char`),
/// not a byte or a UTF-16 unit, and characters are compared exactly, without case folding
/// or Unicode normalization.
///
/// # Examples
///
/// ```
/// assert_eq!(filter_by_prefix(&[], "a"), Vec::<&str>::new());
/// assert_eq!(
///     filter_by_prefix(&["abc", "bcd", "cde", "array"], "a"),
///     vec!["abc", "array"]
/// );
/// ```
pub fn filter_by_prefix<'a>(strings: &[&'a str], prefix: &str) -> Vec<&'a str> {
    strings
        .iter()
        .copied()
        .filter(|s| s.starts_with(prefix))
        .collect()
}
