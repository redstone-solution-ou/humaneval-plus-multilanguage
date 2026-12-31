/// Returns an ordered version of the given string.
///
/// The ordered version of a string is a string where every word (words are
/// separated by a space) is replaced by a new word whose characters (Unicode
/// scalars) are arranged in ascending order of their ASCII value.
///
/// - Note: Keep the order of the words and the blank spaces of the sentence.
///
/// Examples:
/// ```swift
/// antiShuffle("Hi")             // returns "Hi"
/// antiShuffle("hello")          // returns "ehllo"
/// antiShuffle("Hello World!!!") // returns "Hello !!!Wdlor"
/// ```
func antiShuffle(_ s: String) -> String {
    let space: Unicode.Scalar = " "
    let words = s.unicodeScalars.split(separator: space, omittingEmptySubsequences: false)
    var result = String.UnicodeScalarView()
    for (index, word) in words.enumerated() {
        if index > 0 {
            result.append(space)
        }
        result.append(contentsOf: word.sorted())
    }
    return String(result)
}
