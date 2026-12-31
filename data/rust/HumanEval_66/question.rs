/// Returns the sum of the character codes of the uppercase characters in `s`.
///
/// All other characters are ignored. The code of a character is its ASCII code
/// (for a non-ASCII uppercase character, its Unicode code point).
///
/// # Examples
///
/// ```
/// assert_eq!(digit_sum(""), 0);
/// assert_eq!(digit_sum("abAB"), 131);
/// assert_eq!(digit_sum("abcCd"), 67);
/// assert_eq!(digit_sum("helloE"), 69);
/// assert_eq!(digit_sum("woArBld"), 131);
/// assert_eq!(digit_sum("aAaaaXa"), 153);
/// ```
pub fn digit_sum(s: &str) -> i64 {
    todo!()
}
