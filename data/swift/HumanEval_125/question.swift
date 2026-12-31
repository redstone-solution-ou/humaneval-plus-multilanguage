import Foundation

/// The result of `splitWords(_:)`.
enum SplitResult: Equatable, Sendable {
    /// The words of the text, in order.
    case words([String])
    /// The number of lowercase letters with an odd position in the alphabet.
    case oddLetterCount(Int)
}

/// Splits a text into words, or counts some of its letters if there is nothing to split on.
///
/// - If the text contains whitespace, returns `.words` with the words of the text split
///   on whitespace.
/// - Otherwise, if the text contains a comma `","`, returns `.words` with the words of the
///   text split on commas.
/// - Otherwise, returns `.oddLetterCount` with the number of lowercase letters that have
///   an odd position in the alphabet, where `a` is at position 0, `b` at position 1, ...,
///   and `z` at position 25.
///
/// Examples:
///
///     splitWords("Hello world!")  // .words(["Hello", "world!"])
///     splitWords("Hello,world!")  // .words(["Hello", "world!"])
///     splitWords("abcdef")        // .oddLetterCount(3)
///
/// - Parameter txt: The text to split.
/// - Returns: The words of the text, or the count of letters.
func splitWords(_ txt: String) -> SplitResult {
    fatalError("not implemented")
}
