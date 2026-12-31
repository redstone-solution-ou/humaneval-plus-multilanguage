import Foundation

/// Checks whether two words are made up of the same set of characters,
/// regardless of the order of the characters and of how often each one occurs.
///
/// A character is a Unicode scalar (an element of `String.unicodeScalars`).
///
/// ```swift
/// sameChars("eabcdzzzz", "dddzzzzzzzddeddabc")  // true
/// sameChars("abcd", "dddddddabc")               // true
/// sameChars("dddddddabc", "abcd")               // true
/// sameChars("eabcd", "dddddddabc")              // false
/// sameChars("abcd", "dddddddabce")              // false
/// sameChars("eabcdzzzz", "dddzzzzzzzddddabc")   // false
/// ```
func sameChars(_ s0: String, _ s1: String) -> Bool {
    return Set(s0.unicodeScalars) == Set(s1.unicodeScalars)
}
