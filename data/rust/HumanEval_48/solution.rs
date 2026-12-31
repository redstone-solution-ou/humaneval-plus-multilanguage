/// Checks if the given string is a palindrome.
///
/// # Examples
///
/// ```
/// assert_eq!(is_palindrome(""), true);
/// assert_eq!(is_palindrome("aba"), true);
/// assert_eq!(is_palindrome("aaaaa"), true);
/// assert_eq!(is_palindrome("zbcd"), false);
/// ```
pub fn is_palindrome(text: &str) -> bool {
    text.chars().eq(text.chars().rev())
}
