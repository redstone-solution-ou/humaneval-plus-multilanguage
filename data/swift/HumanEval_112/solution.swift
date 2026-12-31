/// Deletes from `s` every character that also occurs in `c`, then checks
/// whether the resulting string is a palindrome.
///
/// A string is called a palindrome if it reads the same backward as forward.
/// A character is a Unicode scalar (an element of `String.unicodeScalars`).
///
/// - Parameters:
///   - s: The string to delete characters from.
///   - c: The characters to delete.
/// - Returns: A tuple with the resulting string, and `true` if that string is
///   a palindrome or `false` otherwise.
///
/// Examples:
/// ```swift
/// reverseDelete("abcde", "ae")      // ("bcd", false)
/// reverseDelete("abcdef", "b")      // ("acdef", false)
/// reverseDelete("abcdedcba", "ab")  // ("cdedc", true)
/// ```
func reverseDelete(_ s: String, _ c: String) -> (result: String, isPalindrome: Bool) {
    let deleted = Set(c.unicodeScalars)
    let kept: [Unicode.Scalar] = s.unicodeScalars.filter { !deleted.contains($0) }
    var view = String.UnicodeScalarView()
    view.append(contentsOf: kept)
    return (result: String(view), isPalindrome: kept.elementsEqual(kept.reversed()))
}
