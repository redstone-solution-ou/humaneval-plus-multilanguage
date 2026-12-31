/// Returns the sum of the given integers after transforming some of them by index.
///
/// Indexes start at 0. Each entry is transformed as follows:
/// - If its index is a multiple of 3, the entry is squared.
/// - If its index is a multiple of 4 and not a multiple of 3, the entry is cubed.
/// - Otherwise, the entry is left unchanged.
///
/// The final sum always fits in an `Int`, but intermediate values may not.
///
/// Examples:
/// ```swift
/// sumSquares([1, 2, 3])            // 6
/// sumSquares([])                   // 0
/// sumSquares([-1, -5, 2, -1, -5])  // -126
/// ```
///
/// - Parameter numbers: The integers to transform and add up.
/// - Returns: The sum of all entries after the transformation.
func sumSquares(_ numbers: [Int]) -> Int {
    // Wrapping arithmetic is exact modulo 2^64, so the result is correct
    // whenever the final sum fits in an Int, even if an intermediate value does not.
    var total = 0
    for (index, value) in numbers.enumerated() {
        if index.isMultiple(of: 3) {
            total &+= value &* value
        } else if index.isMultiple(of: 4) {
            total &+= value &* value &* value
        } else {
            total &+= value
        }
    }
    return total
}
