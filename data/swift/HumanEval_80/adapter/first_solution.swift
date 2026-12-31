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
    let scalars = Array(s.unicodeScalars)
    guard scalars.count >= 3 else { return false }
    for i in 2..<scalars.count {
        let a = scalars[i - 2]
        let b = scalars[i - 1]
        let c = scalars[i]
        if a == b || b == c || a == c {
            return false
        }
    }
    return true
}
