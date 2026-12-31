import Foundation

/// Checks whether the given string is a palindrome.
///
/// Characters are compared as Unicode scalars (code points).
///
/// Examples:
///
///     isPalindrome("")      // true
///     isPalindrome("aba")   // true
///     isPalindrome("aaaaa") // true
///     isPalindrome("zbcd")  // false
///
/// - Parameter text: The string to check.
/// - Returns: `true` if `text` reads the same forwards and backwards, `false` otherwise.
func isPalindrome(_ text: String) -> Bool {
    let scalars = text.unicodeScalars
    return scalars.elementsEqual(scalars.reversed())
}
