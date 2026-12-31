/// Returns the words of `sentence` whose lengths are prime numbers, joined by
/// single spaces.
///
/// `sentence` contains words separated by a space. The words of the result are
/// in the same order as in `sentence`. If no word has a prime length, the
/// result is an empty string.
///
/// # Constraints
///
/// * `1 <= sentence.len() <= 100`
/// * `sentence` contains only letters (and the spaces between the words)
///
/// # Examples
///
/// ```
/// assert_eq!(words_in_sentence("This is a test"), "is");
/// assert_eq!(words_in_sentence("lets go for swimming"), "go for");
/// ```
pub fn words_in_sentence(sentence: &str) -> String {
    sentence
        .split_whitespace()
        .filter(|word| is_prime(word.chars().count()))
        .collect::<Vec<_>>()
        .join(" ")
}

fn is_prime(n: usize) -> bool {
    n >= 2 && (2..).take_while(|d| d * d <= n).all(|d| n % d != 0)
}
