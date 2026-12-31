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
    fatalError("not implemented")
}
