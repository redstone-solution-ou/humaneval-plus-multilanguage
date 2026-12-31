/// You are given two words. Returns `true` if the second word, or any of its
/// rotations, is a substring of the first word.
///
/// # Examples
///
/// ```
/// assert_eq!(cycpattern_check("abcd", "abd"), false);
/// assert_eq!(cycpattern_check("hello", "ell"), true);
/// assert_eq!(cycpattern_check("whassup", "psus"), false);
/// assert_eq!(cycpattern_check("abab", "baa"), true);
/// assert_eq!(cycpattern_check("efef", "eeff"), false);
/// assert_eq!(cycpattern_check("himenss", "simen"), true);
/// ```
pub fn cycpattern_check(a: &str, b: &str) -> bool {
    // The empty word is a substring of every word.
    if b.is_empty() {
        return true;
    }
    // No rotation of a longer word fits in `a`.
    if b.len() > a.len() {
        return false;
    }
    // Split only at character boundaries, so each rotation is valid UTF-8.
    b.char_indices().any(|(i, _)| {
        let (head, tail) = b.split_at(i);
        let rotation = format!("{tail}{head}");
        a.contains(&rotation)
    })
}
