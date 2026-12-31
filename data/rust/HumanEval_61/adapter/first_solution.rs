/// Returns `true` if every opening bracket in `brackets` has a corresponding
/// closing bracket, and every closing bracket matches an earlier opening one.
///
/// `brackets` is a string of `'('` and `')'`.
///
/// # Examples
///
/// ```
/// assert_eq!(correct_bracketing("("), false);
/// assert_eq!(correct_bracketing("()"), true);
/// assert_eq!(correct_bracketing("(()())"), true);
/// assert_eq!(correct_bracketing(")(()"), false);
/// ```
pub fn correct_bracketing(brackets: &str) -> bool {
    let mut depth: usize = 0;
    for c in brackets.chars() {
        match c {
            '(' => depth += 1,
            ')' => {
                if depth == 0 {
                    return false;
                }
                depth -= 1;
            }
            _ => {}
        }
    }
    depth == 0
}
