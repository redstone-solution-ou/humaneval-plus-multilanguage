/// Filters a slice of strings, keeping only the ones that contain the given substring.
///
/// The strings that are kept stay in their original order.
///
/// # Examples
///
/// ```
/// assert!(filter_by_substring(&[], "a").is_empty());
/// assert_eq!(
///     filter_by_substring(&["abc", "bacd", "cde", "array"], "a"),
///     ["abc", "bacd", "array"]
/// );
/// ```
pub fn filter_by_substring<'a>(strings: &[&'a str], substring: &str) -> Vec<&'a str> {
    strings
        .iter()
        .copied()
        .filter(|s| s.contains(substring))
        .collect()
}
