import Foundation

/// Returns the deepest level of nesting of each group of parentheses.
///
/// The input is a string that holds multiple groups of nested parentheses,
/// separated by spaces. For each group, the result holds the deepest level
/// of nesting of its parentheses, in the order of the groups.
/// For example, `(()())` has a maximum of two levels of nesting, while
/// `((()))` has three.
///
/// ```swift
/// parseNestedParens("(()()) ((())) () ((())()())") // [2, 3, 1, 3]
/// ```
///
/// - Parameter parenString: The groups of parentheses, separated by spaces.
/// - Returns: The maximum nesting depth of each group.
func parseNestedParens(_ parenString: String) -> [Int] {
    fatalError("not implemented")
}
