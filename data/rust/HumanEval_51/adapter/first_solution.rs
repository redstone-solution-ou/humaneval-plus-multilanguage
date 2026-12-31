/// Returns `text` with all of its vowels (`a`, `e`, `i`, `o`, `u`, in either case) removed.
///
/// # Examples
///
/// ```
/// assert_eq!(remove_vowels(""), "");
/// assert_eq!(remove_vowels("abcdef\nghijklm"), "bcdf\nghjklm");
/// assert_eq!(remove_vowels("abcdef"), "bcdf");
/// assert_eq!(remove_vowels("aaaaa"), "");
/// assert_eq!(remove_vowels("aaBAA"), "B");
/// assert_eq!(remove_vowels("zbcd"), "zbcd");
/// ```
pub fn remove_vowels(text: &str) -> String {
    text.chars().filter(|&c| !is_vowel(c)).collect()
}

fn is_vowel(c: char) -> bool {
    matches!(c.to_ascii_lowercase(), 'a' | 'e' | 'i' | 'o' | 'u')
}
