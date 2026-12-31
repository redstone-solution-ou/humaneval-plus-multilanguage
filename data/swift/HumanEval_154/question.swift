/// Returns `true` if the second word, or any of its rotations, is a substring of the first word.
///
/// Characters are compared as Unicode scalars. An empty second word is a substring of every word.
///
/// Examples:
/// ```swift
/// cycpatternCheck("abcd", "abd")     // false
/// cycpatternCheck("hello", "ell")    // true
/// cycpatternCheck("whassup", "psus") // false
/// cycpatternCheck("abab", "baa")     // true
/// cycpatternCheck("efef", "eeff")    // false
/// cycpatternCheck("himenss", "simen") // true
/// ```
///
/// - Parameters:
///   - a: The word to search in.
///   - b: The word whose rotations are searched for.
/// - Returns: `true` if `a` contains `b` or a rotation of `b`, otherwise `false`.
func cycpatternCheck(_ a: String, _ b: String) -> Bool {
    fatalError("not implemented")
}
