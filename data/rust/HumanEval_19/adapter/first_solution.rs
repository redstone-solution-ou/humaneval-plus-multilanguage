const WORDS: [&str; 10] = [
    "zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine",
];

/// Returns the value of a number word; an unknown word sorts after all valid ones.
fn word_value(word: &str) -> usize {
    WORDS
        .iter()
        .position(|&w| w == word)
        .unwrap_or(WORDS.len())
}

/// Sorts a space-delimited string of number words from smallest to largest.
///
/// The valid words are `"zero"`, `"one"`, `"two"`, `"three"`, `"four"`, `"five"`,
/// `"six"`, `"seven"`, `"eight"` and `"nine"`. The result holds the same words,
/// separated by single spaces.
///
/// # Examples
///
/// ```
/// assert_eq!(sort_numbers("three one five"), "one three five");
/// ```
pub fn sort_numbers(numbers: &str) -> String {
    let mut words: Vec<&str> = numbers.split_whitespace().collect();
    words.sort_by_key(|word| word_value(word));
    words.join(" ")
}
