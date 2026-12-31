import Foundation

/// Given a string of lowercase letters separated by single spaces, returns a dictionary
/// that maps the letter with the most repetitions to its count.
/// If several letters have the same highest count, returns all of them.
///
/// The string can contain non-ASCII text. A letter is a single Unicode code point
/// (a `Unicode.Scalar`), not a byte, a UTF-16 unit or a grapheme cluster.
///
/// Examples:
/// ```
/// histogram("a b c") == ["a": 1, "b": 1, "c": 1]
/// histogram("a b b a") == ["a": 2, "b": 2]
/// histogram("a b c a b") == ["a": 2, "b": 2]
/// histogram("b b b b a") == ["b": 4]
/// histogram("") == [:]
/// ```
func histogram(_ test: String) -> [Unicode.Scalar: Int] {
    var counts: [Unicode.Scalar: Int] = [:]
    for letter in test.unicodeScalars where letter != " " {
        counts[letter, default: 0] += 1
    }
    guard let highest = counts.values.max() else {
        return [:]
    }
    return counts.filter { $0.value == highest }
}
