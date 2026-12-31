import Foundation

/// Returns the integer closest to the number that `value` represents.
///
/// The number is read as a `Double`. If it is equidistant from two integers,
/// it is rounded away from zero.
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
    let text = value.trimmingCharacters(in: .whitespacesAndNewlines)
    guard let number = Double(text) else {
        fatalError("not a number: \(value)")
    }
    return Int(number.rounded(.toNearestOrAwayFromZero))
}
