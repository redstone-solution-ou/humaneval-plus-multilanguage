/// Checks whether a string is a valid file name.
///
/// A file name is valid if and only if all of the following conditions are met:
/// - It contains no more than three digits (`"0"` through `"9"`).
/// - It contains exactly one dot (`"."`).
/// - The substring before the dot is not empty, and it starts with a letter of
///   the Latin alphabet (`"a"` through `"z"` or `"A"` through `"Z"`).
/// - The substring after the dot is one of `"txt"`, `"exe"` or `"dll"`.
///
/// The name may contain non-ASCII text. A character of the name is a Unicode
/// code point (an element of `String.unicodeScalars`), not a grapheme cluster,
/// a byte or a UTF-16 code unit.
///
/// Examples:
/// ```swift
/// fileNameCheck("example.txt")  // "Yes"
/// fileNameCheck("1example.dll") // "No" (the name should start with a Latin letter)
/// ```
///
/// - Parameter fileName: The file name to check.
/// - Returns: `"Yes"` if the file name is valid, and `"No"` otherwise.
func fileNameCheck(_ fileName: String) -> String {
    let scalars = Array(fileName.unicodeScalars)

    let digitCount = scalars.filter { isASCIIDigit($0) }.count
    guard digitCount <= 3 else { return "No" }

    let parts = scalars.split(separator: ".", omittingEmptySubsequences: false)
    guard parts.count == 2 else { return "No" }

    guard let first = parts[0].first, isLatinLetter(first) else { return "No" }

    let allowedExtensions = ["txt", "exe", "dll"]
    let hasAllowedExtension = allowedExtensions.contains { allowed in
        parts[1].elementsEqual(allowed.unicodeScalars)
    }
    return hasAllowedExtension ? "Yes" : "No"
}

private func isASCIIDigit(_ scalar: Unicode.Scalar) -> Bool {
    return scalar.value >= 48 && scalar.value <= 57
}

private func isLatinLetter(_ scalar: Unicode.Scalar) -> Bool {
    return (scalar.value >= 65 && scalar.value <= 90)
        || (scalar.value >= 97 && scalar.value <= 122)
}
