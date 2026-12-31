import Foundation

/// Returns the integer closest to the number that `value` represents.
///
/// If the number is equidistant from two integers, it is rounded away from zero.
///
/// Examples:
/// ```swift
/// closestInteger(to: "10")   // 10
/// closestInteger(to: "15.3") // 15
/// ```
///
/// - Note: Rounding away from zero means that if the given number is
///   equidistant from two integers, the one to return is the one that is the
///   farthest from zero. For example, `closestInteger(to: "14.5")` returns `15`
///   and `closestInteger(to: "-14.5")` returns `-15`.
///
/// - Parameter value: The text of a number. The result fits in an `Int`.
/// - Returns: The closest integer to the number.
func closestInteger(to value: String) -> Int {
    fatalError("not implemented")
}
