/// `brackets` is a string of `'<'` and `'>'`.
/// Returns `true` if every opening bracket has a corresponding closing bracket.
///
/// # Examples
///
/// ```
/// assert_eq!(correct_bracketing("<"), false);
/// assert_eq!(correct_bracketing("<>"), true);
/// assert_eq!(correct_bracketing("<<><>>"), true);
/// assert_eq!(correct_bracketing("><<>"), false);
/// ```
pub fn correct_bracketing(brackets: &str) -> bool {
    let mut depth: i64 = 0;
    for c in brackets.chars() {
        match c {
            '<' => depth += 1,
            '>' => depth -= 1,
            _ => {}
        }
        if depth < 0 {
            return false;
        }
    }
    depth == 0
}
