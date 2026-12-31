import Foundation

/// Converts the number `x` to the given numerical base.
///
/// Base numbers are less than 10.
///
/// - Parameters:
///   - x: The number to convert.
///   - base: The base to convert to.
/// - Returns: The string representation of `x` after the conversion.
///
/// Examples:
/// ```swift
/// changeBase(8, to: 3)  // "22"
/// changeBase(8, to: 2)  // "1000"
/// changeBase(7, to: 2)  // "111"
/// ```
func changeBase(_ x: Int, to base: Int) -> String {
    return String(x, radix: base)
}
