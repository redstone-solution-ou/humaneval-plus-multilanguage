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
    s.chars().map(rotate).collect()
}

fn rotate(c: char) -> char {
    const SHIFT: u8 = 2 * 2;
    if c.is_ascii_lowercase() {
        char::from((c as u8 - b'a' + SHIFT) % 26 + b'a')
    } else {
        c
    }
}
