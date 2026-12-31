import Foundation

/// Returns the length of the given string.
///
/// A character is a Unicode code point (a Unicode scalar), not a byte,
/// a UTF-16 code unit or a grapheme cluster.
///
/// ```swift
/// strlen("")     // 0
/// strlen("abc")  // 3
/// ```
func strlen(_ string: String) -> Int {
    return string.unicodeScalars.count
}
