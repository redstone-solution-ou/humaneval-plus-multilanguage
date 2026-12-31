/// Returns whichever of the two arrays of strings has the smaller total number
/// of characters, summed over all of its strings.
///
/// If both arrays have the same total number of characters, returns `first`.
///
/// A character here is a Unicode code point (a Unicode scalar, as in
/// `String.unicodeScalars`), not a grapheme cluster (`Character`), a byte or a
/// UTF-16 code unit.
///
/// Examples:
/// ```swift
/// totalMatch([], []) // []
/// totalMatch(["hi", "admin"], ["hI", "Hi"]) // ["hI", "Hi"]
/// totalMatch(["hi", "admin"], ["hi", "hi", "admin", "project"]) // ["hi", "admin"]
/// totalMatch(["hi", "admin"], ["hI", "hi", "hi"]) // ["hI", "hi", "hi"]
/// totalMatch(["4"], ["1", "2", "3", "4", "5"]) // ["4"]
/// ```
func totalMatch(_ first: [String], _ second: [String]) -> [String] {
    return scalarCount(first) <= scalarCount(second) ? first : second
}

/// The total number of Unicode scalars in all of the strings.
private func scalarCount(_ strings: [String]) -> Int {
    return strings.reduce(0) { $0 + $1.unicodeScalars.count }
}
