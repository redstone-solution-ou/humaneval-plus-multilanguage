/// Returns `true` if the last character of the given string is an alphabetical
/// character (an ASCII letter, `a-z` or `A-Z`) and is not a part of a word,
/// and `false` otherwise.
///
/// Note: a "word" is a group of characters separated by spaces (`' '`).
///
/// # Examples
///
/// ```
/// assert_eq!(check_if_last_char_is_a_letter("apple pie"), false);
/// assert_eq!(check_if_last_char_is_a_letter("apple pi e"), true);
/// assert_eq!(check_if_last_char_is_a_letter("apple pi e "), false);
/// assert_eq!(check_if_last_char_is_a_letter(""), false);
/// ```
pub fn check_if_last_char_is_a_letter(txt: &str) -> bool {
    let mut chars = txt.chars().rev();
    let last_is_letter = chars.next().is_some_and(|c| c.is_ascii_alphabetic());
    // The last character stands alone if it starts the string or follows a space.
    last_is_letter && chars.next().is_none_or(|c| c == ' ')
}
