import Foundation

/// Returns `true` if and only if `string` contains a valid subsequence of
/// brackets in which at least one bracket is nested.
///
/// The characters of a subsequence keep their order, but they do not have to
/// be adjacent in the string.
///
/// - Parameter string: A string that contains only square brackets.
/// - Returns: `true` if there is a valid subsequence of brackets with at least
///   one nested bracket, `false` otherwise.
///
/// Examples:
///
///     isNested("[[]]")          // true
///     isNested("[]]]]]]][[[[[]") // false
///     isNested("[][]")          // false
///     isNested("[]")            // false
///     isNested("[[][]]")        // true
///     isNested("[[]][[")        // true
func isNested(_ string: String) -> Bool {
    // A nested bracket exists exactly when "[[]]" is a subsequence:
    // two opening brackets, followed later by two closing brackets.
    var opened = 0
    var closed = 0
    for scalar in string.unicodeScalars {
        if scalar == "[" {
            if opened < 2 {
                opened += 1
            }
        } else if opened == 2 {
            closed += 1
            if closed == 2 {
                return true
            }
        }
    }
    return false
}
