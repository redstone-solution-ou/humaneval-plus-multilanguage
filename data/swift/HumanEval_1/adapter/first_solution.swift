import Foundation

/// Separates a string that contains multiple groups of nested parentheses
/// into its individual groups.
///
/// Each group is balanced (every opening parenthesis is properly closed), and
/// the groups are not nested within each other. Any spaces in the input string
/// are ignored.
///
/// - Parameter parenString: A string of balanced groups of parentheses,
///   possibly with spaces.
/// - Returns: The groups, without spaces, in the order in which they appear.
///
/// Example:
/// ```swift
/// separateParenGroups("( ) (( )) (( )( ))")
/// // ["()", "(())", "(()())"]
/// ```
func separateParenGroups(_ parenString: String) -> [String] {
    var groups: [String] = []
    var current = ""
    var depth = 0

    for scalar in parenString.unicodeScalars {
        if scalar == "(" {
            depth += 1
            current.unicodeScalars.append(scalar)
        } else if scalar == ")" {
            depth -= 1
            current.unicodeScalars.append(scalar)
            if depth == 0 {
                groups.append(current)
                current = ""
            }
        }
    }

    return groups
}
