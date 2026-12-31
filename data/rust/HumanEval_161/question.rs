/// Reverses the case of each letter of `s`: lowercase letters become uppercase
/// and uppercase letters become lowercase. All other characters stay as they are.
///
/// If `s` contains no letters, returns `s` with its characters in reverse order.
///
/// A character is a Unicode code point (a `char`), not a byte or a UTF-16 unit,
/// and `s` may contain non-ASCII text. A letter is an alphabetic `char`
/// (see [`char::is_alphabetic`]). The case conversion is the full Unicode mapping
/// of each `char` on its own, so one letter can become several characters
/// (`'ß'` becomes `"SS"`). A letter that is neither lowercase nor uppercase
/// (for example `'中'`) stays as it is, but it still counts as a letter.
///
/// # Examples
///
/// ```
/// assert_eq!(solve("1234"), "4321");
/// assert_eq!(solve("ab"), "AB");
/// assert_eq!(solve("#a@C"), "#A@c");
/// ```
pub fn solve(s: &str) -> String {
    todo!()
}
