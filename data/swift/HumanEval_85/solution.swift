/// Returns the sum of the even elements that are at odd indices of a
/// non-empty array of integers.
///
/// Indices are zero-based. If no element qualifies, the result is `0`.
///
/// Example:
/// ```swift
/// add([4, 2, 6, 7]) // 2
/// ```
///
/// - Parameter numbers: A non-empty array of integers.
/// - Returns: The sum of the even elements at odd indices.
func add(_ numbers: [Int]) -> Int {
    var sum = 0
    for index in stride(from: 1, to: numbers.count, by: 2) where numbers[index].isMultiple(of: 2) {
        sum += numbers[index]
    }
    return sum
}
