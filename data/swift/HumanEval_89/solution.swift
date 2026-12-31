/// Returns `text` encrypted by rotating the alphabet.
///
/// The alphabet is rotated so that each letter shifts down by two
/// multiplied by two places (four places in total), wrapping around from
/// `z` to `a`. Only the lowercase letters `a` through `z` are shifted; every
/// other character is left unchanged.
///
/// For example:
///
///     encrypt("hi")        // returns "lm"
///     encrypt("asdfghjkl") // returns "ewhjklnop"
///     encrypt("gf")        // returns "kj"
///     encrypt("et")        // returns "ix"
///
/// - Parameter text: The string to encrypt.
/// - Returns: The encrypted string.
func encrypt(_ text: String) -> String {
    let firstLetter: UInt32 = 97  // "a"
    let lastLetter: UInt32 = 122  // "z"
    var result = String.UnicodeScalarView()
    for scalar in text.unicodeScalars {
        if scalar.value >= firstLetter && scalar.value <= lastLetter {
            let shifted = (scalar.value - firstLetter + 4) % 26 + firstLetter
            result.append(Unicode.Scalar(UInt8(shifted)))
        } else {
            result.append(scalar)
        }
    }
    return String(result)
}
