/// Swaps the case of every letter of a string, or reverses the string if it
/// contains no letters.
///
/// Each letter of `s` has its case reversed, from lower to upper or vice versa,
/// and every other character is kept as it is. If `s` contains no letters at
/// all, the result is `s` reversed.
///
/// A character is a Unicode code point (an element of `s.unicodeScalars`), not a
/// `Character` (grapheme cluster), a byte or a UTF-16 unit. In particular, the
/// string is reversed code point by code point.
///
/// A letter is a code point whose Unicode general category is one of Lu, Ll, Lt,
/// Lm and Lo. A letter that is neither uppercase nor lowercase (for example
/// `"中"`) is kept as it is, but it still counts as a letter. Case changes use the
/// full Unicode mapping of the single code point, without regard to its context,
/// so one letter can become several code points (`"ß"` becomes `"SS"`).
///
/// Examples:
/// ```swift
/// solve("1234") // "4321"
/// solve("ab")   // "AB"
/// solve("#a@C") // "#A@c"
/// ```
///
/// - Parameter s: The string to transform.
/// - Returns: The string with the case of its letters swapped, or the reversed
///   string if it contains no letters.
func solve(_ s: String) -> String {
    var result = String.UnicodeScalarView()
    var hasLetter = false

    for scalar in s.unicodeScalars {
        guard isLetter(scalar) else {
            result.append(scalar)
            continue
        }
        hasLetter = true
        let properties = scalar.properties
        if properties.isUppercase {
            result.append(contentsOf: properties.lowercaseMapping.unicodeScalars)
        } else if properties.isLowercase {
            result.append(contentsOf: properties.uppercaseMapping.unicodeScalars)
        } else {
            result.append(scalar)
        }
    }

    if hasLetter {
        return String(result)
    }

    var reversed = String.UnicodeScalarView()
    reversed.append(contentsOf: s.unicodeScalars.reversed())
    return String(reversed)
}

/// Returns whether the general category of a code point is a letter category.
private func isLetter(_ scalar: Unicode.Scalar) -> Bool {
    switch scalar.properties.generalCategory {
    case .uppercaseLetter, .lowercaseLetter, .titlecaseLetter, .modifierLetter, .otherLetter:
        return true
    default:
        return false
    }
}
