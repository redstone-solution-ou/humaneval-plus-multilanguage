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
    let scalars = Array(string.unicodeScalars)
    var distinct = Set<Unicode.Scalar>()
    for (index, scalar) in scalars.enumerated() {
        if scalar == "\u{3A3}" {
            distinct.insert(isFinalSigma(at: index, in: scalars) ? "\u{3C2}" : "\u{3C3}")
        } else {
            distinct.formUnion(scalar.properties.lowercaseMapping.unicodeScalars)
        }
    }
    return distinct.count
}

/// Tells whether the capital sigma at `index` is at the end of a word.
private func isFinalSigma(at index: Int, in scalars: [Unicode.Scalar]) -> Bool {
    let before = scalars[..<index].last { !$0.properties.isCaseIgnorable }
    guard let before, before.properties.isCased else { return false }
    let after = scalars[(index + 1)...].first { !$0.properties.isCaseIgnorable }
    guard let after else { return true }
    return !after.properties.isCased
}
