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
    fatalError("not implemented")
}
