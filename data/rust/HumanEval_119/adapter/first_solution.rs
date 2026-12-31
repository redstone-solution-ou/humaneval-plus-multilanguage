/// You are given a slice of two strings, both of which consist only of open
/// parentheses `'('` or close parentheses `')'`.
///
/// Your job is to check if it is possible to concatenate the two strings in
/// some order, so that the resulting string is good.
///
/// A string `s` is considered to be good if and only if all parentheses in `s`
/// are balanced. For example, the string `"(())()"` is good, while the string
/// `"())"` is not.
///
/// Returns `"Yes"` if there is a way to make a good string, and `"No"`
/// otherwise.
///
/// # Examples
///
/// ```
/// assert_eq!(match_parens(&["()(", ")"]), "Yes");
/// assert_eq!(match_parens(&[")", ")"]), "No");
/// ```
pub fn match_parens(lst: &[&str]) -> &'static str {
    let (a, b) = (lst[0], lst[1]);
    if is_balanced(a, b) || is_balanced(b, a) {
        "Yes"
    } else {
        "No"
    }
}

/// Checks whether the concatenation of `first` and `second` is balanced.
fn is_balanced(first: &str, second: &str) -> bool {
    let mut depth: i64 = 0;
    for ch in first.chars().chain(second.chars()) {
        depth += if ch == '(' { 1 } else { -1 };
        if depth < 0 {
            return false;
        }
    }
    depth == 0
}
