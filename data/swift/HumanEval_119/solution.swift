/// Returns whether all the parentheses of `text` are balanced.
private func isBalanced(_ text: String) -> Bool {
    var depth = 0
    for scalar in text.unicodeScalars {
        depth += scalar == "(" ? 1 : -1
        if depth < 0 {
            return false
        }
    }
    return depth == 0
}

/// Checks whether two strings of parentheses can be concatenated, in some order,
/// to form a good string.
///
/// You are given an array of two strings, both consisting only of open
/// parentheses `(` and close parentheses `)`. A string is considered good if and
/// only if all of its parentheses are balanced. For example, the string
/// `"(())()"` is good, while the string `"())"` is not.
///
/// Examples:
/// ```swift
/// matchParens(["()(", ")"]) == "Yes"
/// matchParens([")", ")"]) == "No"
/// ```
///
/// - Parameter strings: An array of exactly two strings of parentheses.
/// - Returns: `"Yes"` if there is a way to make a good string, and `"No"` otherwise.
func matchParens(_ strings: [String]) -> String {
    let first = strings[0]
    let second = strings[1]
    return isBalanced(first + second) || isBalanced(second + first) ? "Yes" : "No"
}
