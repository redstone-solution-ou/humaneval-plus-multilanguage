import Foundation

/// Returns whether every opening bracket has a corresponding closing bracket.
///
/// - Parameter brackets: A string of `"<"` and `">"`.
/// - Returns: `true` if every opening bracket is closed by a later closing
///   bracket and every closing bracket matches an earlier opening bracket;
///   otherwise, `false`.
///
/// Examples:
/// ```swift
/// correctBracketing("<")      // false
/// correctBracketing("<>")     // true
/// correctBracketing("<<><>>") // true
/// correctBracketing("><<>")   // false
/// ```
func correctBracketing(_ brackets: String) -> Bool {
    var depth = 0
    for scalar in brackets.unicodeScalars {
        if scalar == "<" {
            depth += 1
        } else if scalar == ">" {
            depth -= 1
            if depth < 0 {
                return false
            }
        }
    }
    return depth == 0
}
