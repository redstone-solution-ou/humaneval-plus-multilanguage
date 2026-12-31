import Foundation

/// Returns the product of the unit digits of two integers.
///
/// The unit digit of a negative number is the last digit of its absolute
/// value, so the result is never negative. The input is always valid.
///
/// Examples:
/// ```
/// multiply(148, 412)   // 16
/// multiply(19, 28)     // 72
/// multiply(2020, 1851) // 0
/// multiply(14, -15)    // 20
/// ```
func multiply(_ a: Int, _ b: Int) -> Int {
    return abs(a % 10) * abs(b % 10)
}
