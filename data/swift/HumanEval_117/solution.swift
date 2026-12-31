import Foundation

/// Returns all the words of the string `s` that contain exactly `n` consonants,
/// in the order in which they appear in `s`.
///
/// If `s` is empty, the function returns an empty array.
///
/// - Note: You may assume that the input string contains only letters and spaces.
///
/// Examples:
/// ```swift
/// selectWords("Mary had a little lamb", 4) // ["little"]
/// selectWords("Mary had a little lamb", 3) // ["Mary", "lamb"]
/// selectWords("simple white space", 2) // []
/// selectWords("Hello world", 4) // ["world"]
/// selectWords("Uncle sam", 3) // ["Uncle"]
/// ```
///
/// - Parameters:
///   - s: A string of letters and spaces.
///   - n: The exact number of consonants, a natural number.
/// - Returns: The words of `s` with exactly `n` consonants.
func selectWords(_ s: String, _ n: Int) -> [String] {
    let vowels = Set("aeiouAEIOU".unicodeScalars)
    return s.unicodeScalars
        .split(whereSeparator: { $0.properties.isWhitespace })
        .filter { word in
            word.reduce(0) { $0 + (vowels.contains($1) ? 0 : 1) } == n
        }
        .map { String($0) }
}
