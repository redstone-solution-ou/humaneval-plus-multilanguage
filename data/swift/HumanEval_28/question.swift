import Foundation

/// Concatenates an array of strings into a single string.
///
/// A character of the problem is a Unicode code point (`Unicode.Scalar`), not a
/// byte, a UTF-16 unit or a grapheme cluster: the result holds exactly the code
/// points of the strings, in order, with no normalization.
///
/// ```swift
/// concatenate([]) // ""
/// concatenate(["a", "b", "c"]) // "abc"
/// ```
///
/// - Parameter strings: The strings to concatenate.
/// - Returns: The concatenation of all the strings, in order.
func concatenate(_ strings: [String]) -> String {
    fatalError("not implemented")
}
