/// Returns the longest string of a slice of strings.
///
/// If several strings share the greatest length, returns the first of them.
/// Returns `None` if the slice is empty.
///
/// The strings may contain non-ASCII text. The length of a string is its number
/// of Unicode code points (`char`s), not its number of bytes or UTF-16 units.
///
/// # Examples
///
/// ```
/// assert_eq!(longest(&[]), None);
/// assert_eq!(longest(&["a", "b", "c"]), Some("a"));
/// assert_eq!(longest(&["a", "bb", "ccc"]), Some("ccc"));
/// ```
pub fn longest<'a>(strings: &[&'a str]) -> Option<&'a str> {
    // `max_by_key` keeps the last maximum, so iterate in reverse to get the first one.
    strings
        .iter()
        .copied()
        .rev()
        .max_by_key(|s| s.chars().count())
}
