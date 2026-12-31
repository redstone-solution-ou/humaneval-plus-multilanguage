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
    let scalars = txt.unicodeScalars
    let comma: Unicode.Scalar = ","

    // Whitespace as Python: White_Space and the ASCII separator controls.
    func isSpace(_ scalar: Unicode.Scalar) -> Bool {
        return scalar.properties.isWhitespace || (0x1C...0x1F).contains(scalar.value)
    }

    // The words between the separators, without the empty words.
    func words(separatedBy isSeparator: (Unicode.Scalar) -> Bool) -> [String] {
        var result: [String] = []
        var current = String.UnicodeScalarView()
        for scalar in scalars {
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

    if scalars.contains(where: { $0 == " " || $0 == "\n" || $0 == "\r" || $0 == "\t" }) {
        return .words(words(separatedBy: isSpace))
    }

    if scalars.contains(comma) {
        return .words(words(separatedBy: { $0 == comma || isSpace($0) }))
    }

    var count = 0
    for scalar in scalars {
        let offset = Int(scalar.value) - 97  // "a"
        if scalar.properties.isLowercase && offset % 2 != 0 {
            count += 1
        }
    }
    return .oddLetterCount(count)
}
