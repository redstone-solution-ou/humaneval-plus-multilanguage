/// Returns `s` encoded by shifting every character by 5 in the alphabet.
///
/// A character is a Unicode code point (`Unicode.Scalar`), not a byte, a UTF-16
/// unit or a grapheme cluster. Each code point `c` is replaced by the lowercase
/// letter at position `(c + 5 - 97) mod 26` of the alphabet, where 97 is the code
/// point of "a", position 0 is "a", and `mod` always gives a value in `0..<26`.
func encodeShift(_ s: String) -> String {
    var result = String.UnicodeScalarView()
    for scalar in s.unicodeScalars {
        let remainder = (Int(scalar.value) + 5 - 97) % 26
        let position = remainder < 0 ? remainder + 26 : remainder
        result.append(Unicode.Scalar(UInt8(position + 97)))
    }
    return String(result)
}

/// Decodes a string that was encoded with `encodeShift(_:)`.
///
/// Every character is shifted back by 5 in the alphabet, wrapping around from
/// "a" to "z".
///
/// A character is a Unicode code point (`Unicode.Scalar`), not a byte, a UTF-16
/// unit or a grapheme cluster. The input can also hold characters outside of
/// "a"..."z", including non-ASCII ones. They follow the same rule as the letters:
/// each code point `c` is replaced by the lowercase letter at position
/// `(c - 5 - 97) mod 26` of the alphabet, where 97 is the code point of "a",
/// position 0 is "a", and `mod` always gives a value in `0..<26`. The result thus
/// has exactly one lowercase ASCII letter for each code point of the input.
///
/// - Parameter s: The encoded string.
/// - Returns: The decoded string.
func decodeShift(_ s: String) -> String {
    var result = String.UnicodeScalarView()
    for scalar in s.unicodeScalars {
        let remainder = (Int(scalar.value) - 5 - 97) % 26
        let position = remainder < 0 ? remainder + 26 : remainder
        result.append(Unicode.Scalar(UInt8(position + 97)))
    }
    return String(result)
}
