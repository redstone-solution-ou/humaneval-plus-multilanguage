/// You are given a string of words, and your task is to count the number of
/// boredoms. A boredom is a sentence that starts with the word "I".
/// Sentences are delimited by `'.'`, `'?'` or `'!'`.
///
/// The whitespace at the start and at the end of each sentence is not part of
/// the sentence. The word "I" counts only when a space (`' '`) comes directly
/// after it in the trimmed sentence.
///
/// # Examples
///
/// ```
/// assert_eq!(is_bored("Hello world"), 0);
/// assert_eq!(is_bored("The sky is blue. The sun is shining. I love this weather"), 1);
/// ```
pub fn is_bored(s: &str) -> i64 {
    s.split(['.', '?', '!'])
        .filter(|part| part.trim_matches(is_space).starts_with("I "))
        .count() as i64
}

/// Unicode whitespace, plus the ASCII separator control characters.
fn is_space(c: char) -> bool {
    c.is_whitespace() || ('\u{1c}'..='\u{1f}').contains(&c)
}
