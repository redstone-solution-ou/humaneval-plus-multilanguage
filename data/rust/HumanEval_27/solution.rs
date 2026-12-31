/// Returns a copy of `string` with the case of each letter flipped: lowercase
/// characters become uppercase, and uppercase characters become lowercase.
/// All other characters stay unchanged.
///
/// The string can hold non-ASCII text. A character is a Unicode code point
/// (a `char`), not a byte or a UTF-16 unit. The conversions are the full
/// Unicode case mappings, so one character can become several (`'ß'` becomes
/// `"SS"`). As in `str::to_lowercase`, an uppercase sigma `'Σ'` becomes `'ς'`
/// at the end of a word, and `'σ'` elsewhere.
///
/// # Examples
///
/// ```
/// assert_eq!(flip_case("Hello"), "hELLO");
/// ```
pub fn flip_case(string: &str) -> String {
    // `str::to_lowercase` handles the final sigma, which depends on the context.
    // Its output is walked in parallel with the characters of the input.
    let lowered = string.to_lowercase();
    let mut lowered_chars = lowered.chars();
    let mut result = String::with_capacity(string.len());
    for c in string.chars() {
        let count = c.to_lowercase().count();
        let lower: String = lowered_chars.by_ref().take(count).collect();
        if c.is_uppercase() {
            result.push_str(&lower);
        } else if c.is_lowercase() {
            result.extend(c.to_uppercase());
        } else {
            result.push(c);
        }
    }
    result
}
