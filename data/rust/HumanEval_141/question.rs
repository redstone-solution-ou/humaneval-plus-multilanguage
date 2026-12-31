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
/// point (a `char`), not a byte or a UTF-16 unit. Only the ASCII digits count
/// as digits.
///
/// # Examples
///
/// ```
/// assert_eq!(file_name_check("example.txt"), "Yes");
/// // The name should start with a letter of the Latin alphabet.
/// assert_eq!(file_name_check("1example.dll"), "No");
/// ```
pub fn file_name_check(file_name: &str) -> &'static str {
    todo!()
}
