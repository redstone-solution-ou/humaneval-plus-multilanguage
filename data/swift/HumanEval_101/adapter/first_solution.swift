import Foundation

/// Splits a string of words separated by commas or spaces into its words.
///
/// Any whitespace character (such as a tab or a newline) counts as a space.
/// Consecutive separators act as a single one, so the result never contains
/// empty strings.
///
/// For example:
/// ```swift
/// wordsString("Hi, my name is John") == ["Hi", "my", "name", "is", "John"]
/// wordsString("One, two, three, four, five, six") == ["One", "two", "three", "four", "five", "six"]
/// ```
///
/// - Parameter s: The string to split.
/// - Returns: The words of `s`, in order.
func wordsString(_ s: String) -> [String] {
    return s.unicodeScalars
        .split(whereSeparator: { $0 == "," || $0.properties.isWhitespace })
        .map { String($0) }
}
