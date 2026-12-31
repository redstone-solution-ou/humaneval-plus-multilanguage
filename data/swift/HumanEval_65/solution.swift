/// Circularly shifts the decimal digits of the non-negative integer `x` to the
/// right by `shift` positions and returns the result as a string.
///
/// If `shift` is greater than the number of digits, returns the digits reversed.
///
/// Examples:
/// ```swift
/// circularShift(12, by: 1) // "21"
/// circularShift(12, by: 2) // "12"
/// ```
///
/// - Parameters:
///   - x: The non-negative integer whose digits are shifted.
///   - shift: The non-negative number of positions to shift by.
/// - Returns: The shifted digits, including any leading zeros.
func circularShift(_ x: Int, by shift: Int) -> String {
    let digits = String(x)
    if shift > digits.count {
        return String(digits.reversed())
    }
    return String(digits.suffix(shift)) + String(digits.dropLast(shift))
}
