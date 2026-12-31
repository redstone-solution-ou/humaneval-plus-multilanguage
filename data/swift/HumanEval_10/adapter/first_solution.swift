import Foundation

/// Returns whether the given string is a palindrome.
///
/// Characters are compared as Unicode scalars.
func isPalindrome(_ string: String) -> Bool {
    let scalars = string.unicodeScalars
    return scalars.elementsEqual(scalars.reversed())
}

/// Finds the shortest palindrome that begins with the supplied string.
///
/// The characters of the string are its Unicode scalars (`String.unicodeScalars`).
///
/// The idea of the algorithm is simple:
/// - Find the longest suffix of the supplied string that is a palindrome.
/// - Append to the end of the string the reverse of the prefix that comes before
///   the palindromic suffix.
///
/// Examples:
/// ```swift
/// makePalindrome("")     // ""
/// makePalindrome("cat")  // "catac"
/// makePalindrome("cata") // "catac"
/// ```
///
/// - Parameter string: The string that the palindrome begins with.
/// - Returns: The shortest palindrome that has `string` as a prefix.
func makePalindrome(_ string: String) -> String {
    let scalars = Array(string.unicodeScalars)
    var start = 0
    while !isPalindrome(scalars[start...]) {
        start += 1
    }
    var result = string.unicodeScalars
    result.append(contentsOf: scalars[..<start].reversed())
    return String(result)
}

private func isPalindrome(_ scalars: ArraySlice<Unicode.Scalar>) -> Bool {
    return scalars.elementsEqual(scalars.reversed())
}
