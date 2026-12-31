/// Tells whether the capital sigma at `index` meets the Unicode `Final_Sigma` condition:
/// a cased character comes before it and none comes after it, ignoring the
/// case-ignorable characters in between.
private func isFinalSigma(at index: Int, in scalars: [Unicode.Scalar]) -> Bool {
    let before = scalars[..<index].last { !$0.properties.isCaseIgnorable }
    guard let before, before.properties.isCased else { return false }
    let after = scalars[(index + 1)...].first { !$0.properties.isCaseIgnorable }
    guard let after else { return true }
    return !after.properties.isCased
}

/// Returns the given string with its lowercase characters converted to uppercase
/// and its uppercase characters converted to lowercase.
///
/// A character here is a Unicode code point (`Unicode.Scalar`), not a byte,
/// a UTF-16 unit or a grapheme cluster. Characters that are neither lowercase
/// nor uppercase are left unchanged.
///
/// The conversions use the full Unicode case mappings, so one character can
/// become several (`"ß"` becomes `"SS"`). A capital sigma `"Σ"` becomes the
/// final form `"ς"` at the end of a word, and `"σ"` elsewhere, as defined by the
/// Unicode `Final_Sigma` condition evaluated on the original string.
///
/// ```swift
/// flipCase("Hello")  // "hELLO"
/// ```
func flipCase(_ string: String) -> String {
    let scalars = Array(string.unicodeScalars)
    var result = String.UnicodeScalarView()
    for (index, scalar) in scalars.enumerated() {
        let properties = scalar.properties
        if scalar == "\u{3A3}" {
            result.append(isFinalSigma(at: index, in: scalars) ? "\u{3C2}" : "\u{3C3}")
        } else if properties.isUppercase {
            result.append(contentsOf: properties.lowercaseMapping.unicodeScalars)
        } else if properties.isLowercase {
            result.append(contentsOf: properties.uppercaseMapping.unicodeScalars)
        } else {
            result.append(scalar)
        }
    }
    return String(result)
}
