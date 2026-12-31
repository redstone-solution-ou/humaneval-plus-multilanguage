/// Returns the encoded string, made by shifting every character by 5 in the alphabet.
///
/// Each character (Unicode code point) `ch` becomes the lowercase ASCII letter at
/// the 0-based alphabet position `(ch + 5 - 'a') mod 26`, where the characters stand
/// for their code point values and `mod` is never negative.
pub fn encode_shift(s: &str) -> String {
    s.chars()
        .map(|ch| {
            let position = (i64::from(u32::from(ch)) + 5 - i64::from(b'a')).rem_euclid(26);
            char::from(b'a' + position as u8)
        })
        .collect()
}

/// Takes as input a string encoded with [`encode_shift`] and returns the decoded string.
///
/// A character is a Unicode code point, not a byte or a UTF-16 unit. The input may
/// contain any characters, including non-ASCII ones, and the same arithmetic applies
/// to all of them: each character `ch` becomes the lowercase ASCII letter at the
/// 0-based alphabet position `(ch - 5 - 'a') mod 26`, where the characters stand for
/// their code point values and `mod` is never negative. The result therefore has
/// exactly one letter from `'a'` to `'z'` for each code point of the input.
///
/// # Examples
///
/// ```
/// assert_eq!(decode_shift("clknfxdnox"), "xgfiasyijs");
/// assert_eq!(decode_shift("A"), "p");
/// assert_eq!(decode_shift("\u{e9}"), "b");
/// assert_eq!(decode_shift(""), "");
/// ```
pub fn decode_shift(s: &str) -> String {
    s.chars()
        .map(|ch| {
            let position = (i64::from(u32::from(ch)) - 5 - i64::from(b'a')).rem_euclid(26);
            char::from(b'a' + position as u8)
        })
        .collect()
}
