/// Given a string, finds out how many distinct characters (regardless of case) it consists of.
///
/// A character is a Unicode code point (a `char`), not a byte or a UTF-16 unit. The string may
/// contain non-ASCII text.
///
/// Case is ignored by converting the whole string to lowercase with the full Unicode mapping (as
/// `str::to_lowercase` does), and the distinct characters of the lowercase string are counted.
///
/// # Examples
///
/// ```
/// assert_eq!(count_distinct_characters("xyzXYZ"), 3);
/// assert_eq!(count_distinct_characters("Jerry"), 4);
/// ```
pub fn count_distinct_characters(string: &str) -> i64 {
    string
        .to_lowercase()
        .chars()
        .collect::<std::collections::HashSet<char>>()
        .len() as i64
}
