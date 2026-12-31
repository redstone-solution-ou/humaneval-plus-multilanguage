/// The result of [`split_words`].
#[derive(Debug, Clone, PartialEq, Eq)]
pub enum SplitResult {
    /// The words of the text, in order.
    Words(Vec<String>),
    /// The number of lowercase letters with an odd position in the alphabet.
    Count(i64),
}

/// Splits a string of words.
///
/// - If `txt` contains whitespace, returns the words split on whitespace.
/// - Otherwise, if `txt` contains commas, returns the words split on commas
///   (`','`).
/// - Otherwise, returns the number of lowercase letters with an odd position
///   in the alphabet, where `'a'` is at position 0, `'b'` at position 1, ...
///   and `'z'` at position 25.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     split_words("Hello world!"),
///     SplitResult::Words(vec!["Hello".to_string(), "world!".to_string()])
/// );
/// assert_eq!(
///     split_words("Hello,world!"),
///     SplitResult::Words(vec!["Hello".to_string(), "world!".to_string()])
/// );
/// assert_eq!(split_words("abcdef"), SplitResult::Count(3));
/// ```
pub fn split_words(txt: &str) -> SplitResult {
    if txt.contains([' ', '\n', '\r', '\t']) {
        SplitResult::Words(
            txt.split(|c: char| c.is_whitespace() || ('\u{1c}'..='\u{1f}').contains(&c))
                .filter(|word| !word.is_empty())
                .map(str::to_string)
                .collect(),
        )
    } else if txt.contains(',') {
        SplitResult::Words(
            txt.split(',')
                .filter(|word| !word.is_empty())
                .map(str::to_string)
                .collect(),
        )
    } else {
        let count = txt
            .bytes()
            .filter(|b| b.is_ascii_lowercase() && (b - b'a') % 2 == 1)
            .count();
        SplitResult::Count(count as i64)
    }
}
