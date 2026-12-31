import Foundation

private let numeralValues: [String: Int] = [
    "zero": 0, "one": 1, "two": 2, "three": 3, "four": 4,
    "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9,
]

/// Sorts a space-delimited string of number words from smallest to largest.
///
/// Valid words are `"zero"`, `"one"`, `"two"`, `"three"`, `"four"`, `"five"`,
/// `"six"`, `"seven"`, `"eight"` and `"nine"`.
///
/// - Parameter numbers: A space-delimited string of number words from
///   `"zero"` to `"nine"`.
/// - Returns: The string with the number words sorted from smallest to largest.
///
/// Example:
/// ```swift
/// sortNumbers("three one five") // "one three five"
/// ```
func sortNumbers(_ numbers: String) -> String {
    return numbers
        .split(separator: " ")
        .map(String.init)
        .sorted { numeralValues[$0, default: 0] < numeralValues[$1, default: 0] }
        .joined(separator: " ")
}
