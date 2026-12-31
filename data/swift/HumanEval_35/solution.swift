/// Returns the maximum element in the array.
///
/// - Parameter l: A non-empty array of numbers.
/// - Returns: The largest element of `l`.
///
/// Examples:
/// ```swift
/// maxElement([1, 2, 3]) // 3.0
/// maxElement([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]) // 123.0
/// ```
func maxElement(_ l: [Double]) -> Double {
    guard let result = l.max() else {
        preconditionFailure("maxElement requires a non-empty array")
    }
    return result
}
