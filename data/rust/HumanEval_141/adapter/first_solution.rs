/// Checks whether a string is a valid file name.
///
/// Returns `"Yes"` if the file name is valid, and `"No"` otherwise.
///
/// A file name is valid if and only if all the following conditions are met:
///
/// - It contains no more than three digits (`'0'..='9'`).
/// - It contains exactly one dot (`'.'`).
/// - The substring before the dot is not empty, and it starts with a letter of
///   the Latin alphabet (`'a'..='z'` or `'A'..='Z'`).
/// - The substring after the dot is one of `"txt"`, `"exe"` and `"dll"`.
///
/// The file name may contain non-ASCII text. A character is a Unicode code
/// point (a `char`), not a byte or a UTF-16 unit. Only the ASCII digits and
/// the ASCII letters listed above count as digits and Latin letters.
///
/// # Examples
///
/// ```
/// assert_eq!(file_name_check("example.txt"), "Yes");
/// // The name should start with a letter of the Latin alphabet.
/// assert_eq!(file_name_check("1example.dll"), "No");
/// ```
pub fn file_name_check(file_name: &str) -> &'static str {
    if is_valid(file_name) { "Yes" } else { "No" }
}

fn is_valid(file_name: &str) -> bool {
    // If there is a second dot, it is in `extension`, which then matches none
    // of the allowed extensions.
    let Some((stem, extension)) = file_name.split_once('.') else {
        return false;
    };
    matches!(extension, "txt" | "exe" | "dll")
        && stem.starts_with(|c: char| c.is_ascii_alphabetic())
        && stem.chars().filter(char::is_ascii_digit).count() <= 3
}
