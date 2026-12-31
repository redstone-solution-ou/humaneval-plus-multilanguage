/// Returns all non-empty prefixes of the input string, from shortest to longest.
///
/// A character of the string is a Unicode code point (an element of
/// `String.unicodeScalars`), not a grapheme cluster, a byte or a UTF-16 unit:
/// each prefix has exactly one more code point than the one before it.
/// The result for an empty string is an empty array.
///
/// ```swift
/// allPrefixes("abc") // ["a", "ab", "abc"]
/// ```
func allPrefixes(_ string: String) -> [String] {
    var prefixes: [String] = []
    var current = String.UnicodeScalarView()
    for scalar in string.unicodeScalars {
        current.append(scalar)
        prefixes.append(String(current))
    }
    return prefixes
}
