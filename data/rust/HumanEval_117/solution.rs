/// Returns all the words of `s` that contain exactly `n` consonants, in the
/// order in which they appear in `s`.
///
/// `n` is a natural number (never negative). If `s` is empty, the result is an
/// empty vector.
///
/// Note: you may assume that `s` contains only letters and spaces.
///
/// # Examples
///
/// ```
/// assert_eq!(select_words("Mary had a little lamb", 4), vec!["little"]);
/// assert_eq!(select_words("Mary had a little lamb", 3), vec!["Mary", "lamb"]);
/// assert!(select_words("simple white space", 2).is_empty());
/// assert_eq!(select_words("Hello world", 4), vec!["world"]);
/// assert_eq!(select_words("Uncle sam", 3), vec!["Uncle"]);
/// ```
pub fn select_words(s: &str, n: i64) -> Vec<&str> {
    s.split_whitespace()
        .filter(|word| count_consonants(word) == n)
        .collect()
}

/// Counts the characters of `word` that are not vowels.
fn count_consonants(word: &str) -> i64 {
    word.chars()
        .filter(|ch| !matches!(ch.to_ascii_lowercase(), 'a' | 'e' | 'i' | 'o' | 'u'))
        .count() as i64
}
