/// Deletes from `s` every character that also occurs in `c`, then checks
/// whether the remaining string is a palindrome.
///
/// A string is called a palindrome if it reads the same backward as forward.
///
/// Returns a tuple containing the resulting string and `true` if it is a
/// palindrome, `false` otherwise.
///
/// # Examples
///
/// ```
/// assert_eq!(reverse_delete("abcde", "ae"), ("bcd".to_string(), false));
/// assert_eq!(reverse_delete("abcdef", "b"), ("acdef".to_string(), false));
/// assert_eq!(reverse_delete("abcdedcba", "ab"), ("cdedc".to_string(), true));
/// ```
pub fn reverse_delete(s: &str, c: &str) -> (String, bool) {
    let result: String = s.chars().filter(|&ch| !c.contains(ch)).collect();
    let is_palindrome = result.chars().eq(result.chars().rev());
    (result, is_palindrome)
}
