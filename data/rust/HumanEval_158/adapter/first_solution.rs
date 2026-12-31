use std::cmp::Reverse;
use std::collections::HashSet;

/// Returns the word with the maximum number of unique characters.
///
/// The slice `words` contains different words. If multiple words have the
/// maximum number of unique characters, returns the one which comes first in
/// lexicographical order. Returns an empty string if `words` is empty.
///
/// # Examples
///
/// ```
/// assert_eq!(find_max(&["name", "of", "string"]), "string");
/// assert_eq!(find_max(&["name", "enam", "game"]), "enam");
/// assert_eq!(find_max(&["aaaaaaa", "bb", "cc"]), "aaaaaaa");
/// ```
pub fn find_max<'a>(words: &[&'a str]) -> &'a str {
    words
        .iter()
        .copied()
        .min_by_key(|&word| (Reverse(unique_chars(word)), word))
        .unwrap_or_default()
}

/// Counts the distinct characters of `word`.
fn unique_chars(word: &str) -> usize {
    word.chars().collect::<HashSet<char>>().len()
}
