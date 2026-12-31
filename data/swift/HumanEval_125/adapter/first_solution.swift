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
/// - If the text contains a space, returns `.words` with the words separated by
///   whitespace (spaces, tabs, newlines).
/// - Otherwise, if the text contains a comma `","`, returns `.words` with the words
///   separated by commas (any other whitespace in the text also separates words).
/// - Otherwise, returns `.oddLetterCount` with the number of lowercase letters that have
///   an odd position in the alphabet, where `a` is at position 0, `b` at position 1, ...,
///   and `z` at position 25.
///
/// Consecutive, leading and trailing separators never produce empty words.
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
    let scalars = txt.unicodeScalars
    let space: Unicode.Scalar = " "
    let comma: Unicode.Scalar = ","

    if scalars.contains(space) {
        return .words(pieces(of: txt) { $0.properties.isWhitespace })
    }
    if scalars.contains(comma) {
        return .words(pieces(of: txt) { $0 == comma || $0.properties.isWhitespace })
    }

    let firstLetter: UInt32 = 97  // "a"
    var count = 0
    for scalar in scalars {
        let value = scalar.value
        if value >= firstLetter && value < firstLetter + 26 && (value - firstLetter) % 2 == 1 {
            count += 1
        }
    }
    return .oddLetterCount(count)
}

/// Returns the non-empty pieces of the text between the separators.
private func pieces(of text: String, separatedBy isSeparator: (Unicode.Scalar) -> Bool) -> [String] {
    var result: [String] = []
    var current = String.UnicodeScalarView()
    for scalar in text.unicodeScalars {
        if isSeparator(scalar) {
            if !current.isEmpty {
                result.append(String(current))
                current = String.UnicodeScalarView()
            }
        } else {
            current.append(scalar)
        }
    }
    if !current.isEmpty {
        result.append(String(current))
    }
    return result
}
