/// Encrypts a string by rotating the alphabet.
///
/// Each lowercase ASCII letter (`'a'..='z'`) is shifted forward by two
/// multiplied by two places (that is, four places), wrapping around from `'z'`
/// to `'a'`. All other characters are left unchanged.
///
/// # Examples
///
/// ```
/// assert_eq!(encrypt("hi"), "lm");
/// assert_eq!(encrypt("asdfghjkl"), "ewhjklnop");
/// assert_eq!(encrypt("gf"), "kj");
/// assert_eq!(encrypt("et"), "ix");
/// ```
pub fn encrypt(s: &str) -> String {
    todo!()
}
