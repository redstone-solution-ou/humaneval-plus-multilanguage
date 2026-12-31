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
    // A subsequence need not be contiguous: a nested one exists exactly when
    // "[[]]" is a subsequence, that is when at least two closing brackets
    // follow the second opening bracket.
    let Some((second_open, _)) = brackets.match_indices('[').nth(1) else {
        return false;
    };
    brackets[second_open..].matches(']').count() >= 2
}
