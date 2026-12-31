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
/// followed by a space. Sentences are delimited by ".", "?" or "!", and the
/// whitespace at the start and at the end of a sentence is not part of it
/// (also at the start of the string).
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
        // Find the end of the sentence that starts at `index`.
        var end = index
        while end < scalars.count && !isDelimiter(scalars[end]) {
            end += 1
        }
        // Strip the whitespace on both sides of the sentence.
        var first = index
        var last = end
        while first < last && isSpace(scalars[first]) {
            first += 1
        }
        while last > first && isSpace(scalars[last - 1]) {
            last -= 1
        }
        if last - first >= 2 && scalars[first] == "I" && scalars[first + 1] == " " {
            count += 1
        }
        // Move past the delimiter.
        index = end + 1
    }

    return count
}
