/// Converts a non-negative number in decimal form to binary format.
///
/// Returns a string in which each character represents a binary digit,
/// either `'0'` or `'1'`.
///
/// There is an extra couple of characters `"db"` at the beginning and at the
/// end of the string. The extra characters are there to help with the format.
///
/// # Examples
///
/// ```
/// assert_eq!(decimal_to_binary(15), "db1111db");
/// assert_eq!(decimal_to_binary(32), "db100000db");
/// ```
pub fn decimal_to_binary(decimal: i128) -> String {
    format!("db{decimal:b}db")
}
