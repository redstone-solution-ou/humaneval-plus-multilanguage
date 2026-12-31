/// Returns whether a code point is whitespace, including the ASCII
/// separator control characters.
private func isSpace(_ scalar: Unicode.Scalar) -> Bool {
    return scalar.properties.isWhitespace || (0x1C...0x1F).contains(scalar.value)
}

/// Returns whether a code point ends a sentence.
private func isDelimiter(_ scalar: Unicode.Scalar) -> Bool {
    return scalar == "." || scalar == "?" || scalar == "!"
}

/// Counts the number of boredoms in a string of words.
///
/// A boredom is a sentence that starts with the word "I", that is, with "I"
/// followed by a space. Sentences are delimited by ".", "?" or "!", and any
/// whitespace right after a delimiter is not part of the next sentence.
///
/// For example:
///
///     isBored("Hello world") // 0
///     isBored("The sky is blue. The sun is shining. I love this weather") // 1
///
/// - Parameter s: The string of words to examine.
/// - Returns: The number of boredoms in `s`.
func isBored(_ s: String) -> Int {
    let scalars = Array(s.unicodeScalars)
    var count = 0
    var index = 0

    while index < scalars.count {
        // `index` is at the start of a sentence.
        if scalars[index] == "I" && index + 1 < scalars.count && scalars[index + 1] == " " {
            count += 1
        }
        // Move past the end of the sentence and its delimiter.
        while index < scalars.count && !isDelimiter(scalars[index]) {
            index += 1
        }
        index += 1
        // Skip the whitespace before the next sentence.
        while index < scalars.count && isSpace(scalars[index]) {
            index += 1
        }
    }

    return count
}
