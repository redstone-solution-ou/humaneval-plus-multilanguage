import Foundation

/// Returns `true` if and only if `string` contains a valid subsequence of
/// brackets in which at least one bracket is nested.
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
    fatalError("not implemented")
}
