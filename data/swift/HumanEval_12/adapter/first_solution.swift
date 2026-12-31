/// Returns the longest string in an array of strings.
///
/// If several strings share the greatest length, the first of them is returned.
/// If the array is empty, the result is `nil`.
///
/// The length of a string is its number of Unicode code points
/// (`unicodeScalars`), not its number of grapheme clusters (`Character`),
/// UTF-16 units or bytes. The strings may contain non-ASCII text.
///
/// Examples:
/// ```swift
/// longest([])                  // nil
/// longest(["a", "b", "c"])     // "a"
/// longest(["a", "bb", "ccc"])  // "ccc"
/// ```
///
/// - Parameter strings: The strings to search.
/// - Returns: The first string of the greatest length, or `nil` if `strings` is empty.
func longest(_ strings: [String]) -> String? {
    var best: String? = nil
    var bestLength = -1
    for string in strings {
        let length = string.unicodeScalars.count
        if length > bestLength {
            best = string
            bestLength = length
        }
    }
    return best
}
