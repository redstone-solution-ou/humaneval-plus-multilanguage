/// You are given a string of words, and your task is to count the number of
/// boredoms. A boredom is a sentence that starts with the word "I".
/// Sentences are delimited by `'.'`, `'?'` or `'!'`.
///
/// The whitespace that follows a delimiter is not part of the next sentence,
/// but whitespace at the very start of `s` belongs to the first sentence.
/// The word "I" counts only when a space (`' '`) comes directly after it.
///
/// # Examples
///
/// ```
/// assert_eq!(is_bored("Hello world"), 0);
/// assert_eq!(is_bored("The sky is blue. The sun is shining. I love this weather"), 1);
/// ```
pub fn is_bored(s: &str) -> i64 {
    s.split(['.', '?', '!'])
        .enumerate()
        .filter(|&(i, part)| {
            let sentence = if i == 0 {
                part
            } else {
                part.trim_start_matches(is_space)
            };
            sentence.starts_with("I ")
        })
        .count() as i64
}

/// Unicode whitespace, plus the ASCII separator control characters.
fn is_space(c: char) -> bool {
    c.is_whitespace() || ('\u{1c}'..='\u{1f}').contains(&c)
}
