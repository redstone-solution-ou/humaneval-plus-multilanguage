/// Replaces the spaces in `text`.
///
/// Every run of more than 2 consecutive spaces is replaced with a single `-`.
/// Every other space is replaced with an underscore, so a run of exactly
/// 2 spaces becomes `__`.
///
/// A character is a Unicode code point (a `char`), not a byte or a UTF-16
/// unit. The text may contain non-ASCII characters. Only the space character
/// `' '` (U+0020) counts as a space; all other characters are kept unchanged.
///
/// # Examples
///
/// ```
/// assert_eq!(fix_spaces("Example"), "Example");
/// assert_eq!(fix_spaces("Example 1"), "Example_1");
/// assert_eq!(fix_spaces(" Example 2"), "_Example_2");
/// assert_eq!(fix_spaces(" Example   3"), "_Example-3");
/// ```
pub fn fix_spaces(text: &str) -> String {
    let mut result = String::with_capacity(text.len());
    let mut spaces = 0;
    for ch in text.chars() {
        if ch == ' ' {
            spaces += 1;
        } else {
            push_spaces(&mut result, spaces);
            spaces = 0;
            result.push(ch);
        }
    }
    push_spaces(&mut result, spaces);
    result
}

/// Appends the replacement of a run of `count` spaces to `out`.
fn push_spaces(out: &mut String, count: usize) {
    if count > 2 {
        out.push('-');
    } else {
        for _ in 0..count {
            out.push('_');
        }
    }
}
