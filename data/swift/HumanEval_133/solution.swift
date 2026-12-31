/// Returns the sum of the squares of the given numbers, where each number is
/// first rounded up to the nearest integer (its ceiling).
///
/// The sum of an empty array is `0`.
///
/// Examples:
///
/// ```swift
/// sumSquares([1, 2, 3])      // 14
/// sumSquares([1, 4, 9])      // 98
/// sumSquares([1, 3, 5, 7])   // 84
/// sumSquares([1.4, 4.2, 0])  // 29
/// sumSquares([-2.4, 1, 1])   // 6
/// ```
///
/// - Parameter numbers: The numbers to round up and square.
/// - Returns: The sum of the squared, rounded-up numbers.
func sumSquares(_ numbers: [Double]) -> Int {
    return numbers.reduce(0) { sum, number in
        let ceiling = Int(number.rounded(.up))
        return sum + ceiling * ceiling
    }
}
