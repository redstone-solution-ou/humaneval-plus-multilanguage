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
    fatalError("not implemented")
}
