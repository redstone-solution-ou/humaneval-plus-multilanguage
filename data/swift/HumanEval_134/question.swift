import Foundation

/// Returns `true` if the last character of the given string is an alphabetical
/// character and is not part of a word, and `false` otherwise.
///
/// Note: a "word" is a group of characters separated by spaces. An alphabetical
/// character is an English letter (`a`-`z` or `A`-`Z`), and a character is a
/// Unicode scalar.
///
/// Examples:
///
///     checkIfLastCharIsALetter("apple pie")   // false
///     checkIfLastCharIsALetter("apple pi e")  // true
///     checkIfLastCharIsALetter("apple pi e ") // false
///     checkIfLastCharIsALetter("")            // false
func checkIfLastCharIsALetter(_ text: String) -> Bool {
    fatalError("not implemented")
}
