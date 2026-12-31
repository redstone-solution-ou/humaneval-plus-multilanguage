/// Takes a string that contains only square brackets.
///
/// Returns `true` if and only if there is a valid subsequence of brackets
/// in which at least one bracket is nested.
///
/// # Examples
///
/// ```
/// assert_eq!(is_nested("[[]]"), true);
/// assert_eq!(is_nested("[]]]]]]][[[[[]"), false);
/// assert_eq!(is_nested("[][]"), false);
/// assert_eq!(is_nested("[]"), false);
/// assert_eq!(is_nested("[[][]]"), true);
/// assert_eq!(is_nested("[[]][["), true);
/// ```
pub fn is_nested(brackets: &str) -> bool {
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    let mut rest = brackets.chars();
    "[[]]".chars().all(|wanted| rest.any(|c| c == wanted))
}
