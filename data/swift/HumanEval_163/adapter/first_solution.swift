import Foundation

/// Returns the even digits between `a` and `b`, in ascending order.
///
/// The bounds are inclusive and can be given in either order.
///
/// For example:
/// ```swift
/// generateIntegers(2, 8)   // [2, 4, 6, 8]
/// generateIntegers(8, 2)   // [2, 4, 6, 8]
/// generateIntegers(10, 14) // []
/// ```
///
/// - Parameters:
///   - a: A positive integer, one of the two bounds.
///   - b: A positive integer, the other bound.
/// - Returns: The even digits between `a` and `b`, in ascending order.
func generateIntegers(_ a: Int, _ b: Int) -> [Int] {
    let lower = min(a, b)
    let upper = max(a, b)
    return [2, 4, 6, 8].filter { lower <= $0 && $0 <= upper }
}
