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
    func isDigit(_ scalar: Unicode.Scalar) -> Bool {
        return ("0"..."9").contains(scalar)
    }

    func isLetter(_ scalar: Unicode.Scalar) -> Bool {
        return ("a"..."z").contains(scalar) || ("A"..."Z").contains(scalar)
    }

    let scalars = Array(fileName.unicodeScalars)

    let digitCount = scalars.filter { isDigit($0) }.count
    guard digitCount <= 3 else { return "No" }

    let parts = scalars.split(separator: ".", omittingEmptySubsequences: false)
    guard parts.count == 2 else { return "No" }

    guard let first = parts[0].first, isLetter(first) else { return "No" }

    let allowedExtensions = ["txt", "exe", "dll"]
    let hasAllowedExtension = allowedExtensions.contains { allowed in
        parts[1].elementsEqual(allowed.unicodeScalars)
    }
    return hasAllowedExtension ? "Yes" : "No"
}
