/// Encodes a message by swapping the case of all letters and replacing each
/// vowel in the message with the letter that appears 2 places ahead of that
/// vowel in the English alphabet.
///
/// Assume that the message contains only letters (and spaces, which are kept
/// unchanged).
///
/// # Examples
///
/// ```
/// assert_eq!(encode("test"), "TGST");
/// assert_eq!(encode("This is a message"), "tHKS KS C MGSSCGG");
/// ```
pub fn encode(message: &str) -> String {
    message
        .chars()
        .map(|c| shift_vowel(swap_case(c)))
        .collect()
}

fn swap_case(c: char) -> char {
    if c.is_ascii_uppercase() {
        c.to_ascii_lowercase()
    } else {
        c.to_ascii_uppercase()
    }
}

fn shift_vowel(c: char) -> char {
    match c {
        'a' => 'c',
        'e' => 'g',
        'i' => 'k',
        'o' => 'q',
        'u' => 'w',
        'A' => 'C',
        'E' => 'G',
        'I' => 'K',
        'O' => 'Q',
        'U' => 'W',
        _ => c,
    }
}
