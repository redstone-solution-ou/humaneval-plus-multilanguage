/// Returns the number of times `substring` occurs in `string`, counting
/// overlapping occurrences.
///
/// An empty `substring` occurs at every character boundary of `string`,
/// including the start and the end.
///
/// # Examples
///
/// ```
/// assert_eq!(how_many_times("", "a"), 0);
/// assert_eq!(how_many_times("aaa", "a"), 3);
/// assert_eq!(how_many_times("aaaa", "aa"), 3);
/// ```
pub fn how_many_times(string: &str, substring: &str) -> i64 {
    string
        .char_indices()
        .map(|(i, _)| i)
        .chain(std::iter::once(string.len()))
        .filter(|&i| string[i..].starts_with(substring))
        .count() as i64
}
