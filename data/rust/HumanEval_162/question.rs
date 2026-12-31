/// Returns the MD5 hash of the UTF-8 bytes of `text`, as a string of
/// 32 lowercase hexadecimal digits.
///
/// Returns `None` if `text` is empty.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     string_to_md5("Hello world"),
///     Some("3e25960a79dbc69b674cd4ec67a72c62".to_string())
/// );
/// ```
pub fn string_to_md5(text: &str) -> Option<String> {
    todo!()
}
