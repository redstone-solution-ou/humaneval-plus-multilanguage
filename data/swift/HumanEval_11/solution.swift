import Foundation

/// Performs a binary XOR on two strings and returns the result as a string.
///
/// Both `a` and `b` consist only of the characters `0` and `1`.
///
/// ```swift
/// stringXor("010", "110") // "100"
/// ```
func stringXor(_ a: String, _ b: String) -> String {
    var result = ""
    for (x, y) in zip(a.unicodeScalars, b.unicodeScalars) {
        result += x == y ? "0" : "1"
    }
    return result
}
