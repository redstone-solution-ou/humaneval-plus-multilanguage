/// You are given a word. Your task is to find the closest vowel that stands
/// between two consonants from the right side of the word (case sensitive).
///
/// Vowels at the beginning and at the end of the word don't count. Return an
/// empty string if no vowel meets the above condition.
///
/// You may assume that the given string contains English letters only.
///
/// # Examples
///
/// ```
/// assert_eq!(get_closest_vowel("yogurt"), "u");
/// assert_eq!(get_closest_vowel("FULL"), "U");
/// assert_eq!(get_closest_vowel("quick"), "");
/// assert_eq!(get_closest_vowel("ab"), "");
/// ```
pub fn get_closest_vowel(word: &str) -> String {
    word.as_bytes()
        .windows(3)
        .rev()
        .find(|w| !is_vowel(w[0]) && is_vowel(w[1]) && !is_vowel(w[2]))
        .map(|w| char::from(w[1]).to_string())
        .unwrap_or_default()
}

fn is_vowel(letter: u8) -> bool {
    matches!(letter.to_ascii_lowercase(), b'a' | b'e' | b'i' | b'o' | b'u')
}
