import Foundation

/// Returns the MD5 hash of the UTF-8 encoding of `text`, as a string of
/// 32 lowercase hexadecimal digits.
///
/// If `text` is an empty string, returns `nil`.
///
/// ```swift
/// stringToMD5("Hello world") // "3e25960a79dbc69b674cd4ec67a72c62"
/// stringToMD5("") // nil
/// ```
func stringToMD5(_ text: String) -> String? {
    fatalError("not implemented")
}
