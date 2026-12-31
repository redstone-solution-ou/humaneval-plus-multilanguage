import Foundation

/// Encodes a message by swapping the case of all its letters, and then replacing
/// each vowel with the letter that appears 2 places ahead of that vowel in the
/// English alphabet.
///
/// Assume that the message contains only letters and spaces.
///
/// Examples:
///
///     encode("test") // "TGST"
///     encode("This is a message") // "tHKS KS C MGSSCGG"
///
/// - Parameter message: The message to encode.
/// - Returns: The encoded message.
func encode(_ message: String) -> String {
    var result = String.UnicodeScalarView()
    for scalar in message.unicodeScalars {
        for swapped in swapCase(scalar).unicodeScalars {
            result.append(shiftVowel(swapped))
        }
    }
    return String(result)
}

/// Returns the scalar with its case swapped, as a string.
private func swapCase(_ scalar: Unicode.Scalar) -> String {
    let properties = scalar.properties
    if properties.isUppercase {
        return properties.lowercaseMapping
    }
    if properties.isLowercase {
        return properties.uppercaseMapping
    }
    return String(scalar)
}

/// Returns the letter 2 places ahead for a vowel, and any other scalar unchanged.
private func shiftVowel(_ scalar: Unicode.Scalar) -> Unicode.Scalar {
    switch scalar {
    case "a", "e", "i", "o", "u", "A", "E", "I", "O", "U":
        return Unicode.Scalar(scalar.value + 2) ?? scalar
    default:
        return scalar
    }
}
