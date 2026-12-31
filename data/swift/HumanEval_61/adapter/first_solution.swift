import Foundation

/// Returns `true` if every opening bracket in `brackets` has a corresponding
/// closing bracket.
///
/// `brackets` is a string of `"("` and `")"`.
///
/// Examples:
///
///     correctBracketing("(")       // false
///     correctBracketing("()")      // true
///     correctBracketing("(()())")  // true
///     correctBracketing(")(()")    // false
func correctBracketing(_ brackets: String) -> Bool {
    var depth = 0
    for scalar in brackets.unicodeScalars {
        if scalar == "(" {
            depth += 1
        } else if scalar == ")" {
            depth -= 1
            if depth < 0 {
                return false
            }
        }
    }
    return depth == 0
}
