import Foundation

/// Checks whether the string `s` is happy.
///
/// A string is happy if its length is at least 3 and every 3 consecutive
/// characters are distinct. A character here is a Unicode scalar
/// (an element of `s.unicodeScalars`).
///
/// For example:
///
///     isHappy("a")     // false
///     isHappy("aa")    // false
///     isHappy("abcd")  // true
///     isHappy("aabb")  // false
///     isHappy("adb")   // true
///     isHappy("xyy")   // false
///
/// - Parameter s: The string to check.
/// - Returns: `true` if the string is happy, `false` otherwise.
func isHappy(_ s: String) -> Bool {
    fatalError("not implemented")
}
