/// Checks whether a string is a valid file name.
///
/// A file name is valid if and only if all of the following conditions are met:
/// - It contains no more than three digits (`"0"` through `"9"`).
/// - It contains exactly one dot (`"."`).
/// - The substring before the dot is not empty, and it starts with a letter
///   of the Latin alphabet (`"a"` through `"z"` and `"A"` through `"Z"`).
/// - The substring after the dot is one of `"txt"`, `"exe"` or `"dll"`.
///
/// A character of the name is a Unicode code point (an element of
/// `String.unicodeScalars`), not a grapheme cluster, a byte or a UTF-16 code unit.
///
/// Examples:
/// ```swift
/// fileNameCheck("example.txt")  // "Yes"
/// fileNameCheck("1example.dll") // "No" (the name should start with a Latin alphabet letter)
/// ```
///
/// - Parameter fileName: The file name to check.
/// - Returns: `"Yes"` if the file name is valid, and `"No"` otherwise.
func fileNameCheck(_ fileName: String) -> String {
    fatalError("not implemented")
}
