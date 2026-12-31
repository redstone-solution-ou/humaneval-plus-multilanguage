import Foundation

/// Returns the sum of the character codes of the uppercase characters in `s`.
///
/// Only uppercase characters count; all other characters are ignored.
/// A character is a Unicode scalar, and its code is its scalar value, which is
/// the ASCII code for an ASCII character.
///
/// Examples:
/// ```
/// digitSum("") // 0
/// digitSum("abAB") // 131
/// digitSum("abcCd") // 67
/// digitSum("helloE") // 69
/// digitSum("woArBld") // 131
/// digitSum("aAaaaXa") // 153
/// ```
func digitSum(_ s: String) -> Int {
    var sum = 0
    for scalar in s.unicodeScalars where scalar.properties.isUppercase {
        sum += Int(scalar.value)
    }
    return sum
}
