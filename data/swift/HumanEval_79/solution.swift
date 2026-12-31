/// Converts a non-negative number in decimal form to binary format.
///
/// The function returns a string in which each character represents a binary
/// digit: each one is `"0"` or `"1"`.
///
/// There is an extra pair of characters, `"db"`, at the beginning and at the
/// end of the string. The extra characters are there to help with the format.
///
/// Examples:
/// ```swift
/// decimalToBinary(15)  // returns "db1111db"
/// decimalToBinary(32)  // returns "db100000db"
/// ```
func decimalToBinary(_ decimal: Int) -> String {
    return "db" + String(decimal, radix: 2) + "db"
}
