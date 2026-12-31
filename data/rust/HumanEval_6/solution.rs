/// The input is a string that holds multiple groups of nested parentheses, separated by spaces.
/// For each group, returns the deepest level of nesting of the parentheses.
///
/// For example, `(()())` has a maximum of two levels of nesting, while `((()))` has three.
///
/// # Examples
///
/// ```
/// assert_eq!(parse_nested_parens("(()()) ((())) () ((())()())"), vec![2, 3, 1, 3]);
/// ```
pub fn parse_nested_parens(paren_string: &str) -> Vec<i64> {
    paren_string.split_whitespace().map(max_depth).collect()
}

/// Returns the deepest level of nesting of one group of parentheses.
fn max_depth(group: &str) -> i64 {
    let mut depth: i64 = 0;
    let mut deepest: i64 = 0;
    for ch in group.chars() {
        match ch {
            '(' => {
                depth += 1;
                deepest = deepest.max(depth);
            }
            ')' => depth -= 1,
            _ => {}
        }
    }
    deepest
}
