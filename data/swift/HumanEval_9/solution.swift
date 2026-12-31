import Foundation

/// Returns the rolling maximum of a list of integers: the element at each index
/// of the result is the largest element of `numbers` found up to and including
/// that index.
///
/// The result has the same length as `numbers`; it is empty for an empty array.
///
/// Example:
/// ```swift
/// rollingMax([1, 2, 3, 2, 3, 4, 2]) // [1, 2, 3, 3, 3, 4, 4]
/// ```
func rollingMax(_ numbers: [Int]) -> [Int] {
    guard var currentMax = numbers.first else { return [] }
    var result: [Int] = []
    result.reserveCapacity(numbers.count)
    for number in numbers {
        currentMax = max(currentMax, number)
        result.append(currentMax)
    }
    return result
}
