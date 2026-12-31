import Foundation

/// Replaces the spaces in `text` with underscores, and collapses each run of
/// more than two consecutive spaces into a single `-`.
///
/// Each space in a run of one or two spaces becomes one `_`.
///
/// A character here is a Unicode code point (an element of
/// `text.unicodeScalars`), not a grapheme cluster, a byte or a UTF-16 unit.
/// A space is the code point U+0020 only, even when a combining mark follows it.
/// All other code points are kept unchanged. The text can contain non-ASCII
/// characters.
///
/// Examples:
///
///     fixSpaces("Example") == "Example"
///     fixSpaces("Example 1") == "Example_1"
///     fixSpaces(" Example 2") == "_Example_2"
///     fixSpaces(" Example   3") == "_Example-3"
///
/// - Parameter text: The string to transform.
/// - Returns: The string with its spaces replaced.
func fixSpaces(_ text: String) -> String {
    fatalError("not implemented")
}
