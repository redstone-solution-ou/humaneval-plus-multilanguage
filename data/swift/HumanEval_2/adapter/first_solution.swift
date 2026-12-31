import Foundation

/// Returns the decimal part of a positive floating-point number.
///
/// A positive floating-point number can be decomposed into an integer part
/// (the largest integer not greater than the number) and decimals
/// (the leftover part, always smaller than 1).
///
/// - Parameter number: A positive floating-point number.
/// - Returns: The decimal part of `number`.
///
/// Example:
/// ```swift
/// truncateNumber(3.5) // 0.5
/// ```
func truncateNumber(_ number: Double) -> Double {
    return number - number.rounded(.down)
}
