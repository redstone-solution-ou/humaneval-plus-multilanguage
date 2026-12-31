/// The input to this function is a string containing multiple groups of nested parentheses.
/// Your goal is to separate those groups into separate strings and return the vector of those.
///
/// Separate groups are balanced (each open parenthesis is properly closed) and not nested
/// within each other. Ignore any spaces in the input string.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     separate_paren_groups("( ) (( )) (( )( ))"),
///     vec!["()", "(())", "(()())"]
/// );
/// ```
pub fn separate_paren_groups(paren_string: &str) -> Vec<String> {
    let mut groups = Vec::new();
    let mut current = String::new();
    let mut depth = 0usize;

    for ch in paren_string.chars() {
        match ch {
            '(' => {
                depth += 1;
                current.push(ch);
            }
            ')' if depth > 0 => {
                depth -= 1;
                current.push(ch);
                if depth == 0 {
                    groups.push(std::mem::take(&mut current));
                }
            }
            _ => {}
        }
    }

    groups
}
