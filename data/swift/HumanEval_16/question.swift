/// Returns the number of distinct characters in a string, regardless of case.
///
/// A character is a Unicode code point (a `Unicode.Scalar`), not a byte, a UTF-16
/// unit or a grapheme cluster (`Character`). No Unicode normalization is applied.
///
/// To ignore case, count the distinct code points of the lowercase form of the string.
/// The lowercase form uses the full Unicode lowercase mapping, in which one code point
/// can map to several. It includes the final sigma rule: "Σ" (U+03A3) maps to
/// "ς" (U+03C2) at the end of a word, and to "σ" (U+03C3) elsewhere. It is at the end
/// of a word when, skipping case-ignorable code points, a cased code point comes before
/// it and no cased code point comes after it.
///
/// Examples:
///
///     countDistinctCharacters("xyzXYZ") // 3
///     countDistinctCharacters("Jerry") // 4
///
/// - Parameter string: The string to examine.
/// - Returns: The number of distinct characters, ignoring case.
func countDistinctCharacters(_ string: String) -> Int {
    fatalError("not implemented")
}
