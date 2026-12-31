import Foundation

/// Returns the sum of the magnitudes of the integers in `arr`, multiplied by
/// the product of the signs of all the numbers in the array, where each sign
/// is represented by 1, -1 or 0.
///
/// - Parameter arr: An array of integers.
/// - Returns: The signed sum of magnitudes, or `nil` if `arr` is empty.
///
/// Examples:
/// ```swift
/// prodSigns([1, 2, 2, -4]) // -9
/// prodSigns([0, 1]) // 0
/// prodSigns([]) // nil
/// ```
func prodSigns(_ arr: [Int]) -> Int? {
    if arr.isEmpty {
        return nil
    }
    var sum = 0
    var sign = 1
    for value in arr {
        sum += abs(value)
        sign *= value.signum()
    }
    return sum * sign
}
