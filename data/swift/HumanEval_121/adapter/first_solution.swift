import Foundation

/// Given a non-empty array of integers, returns the sum of all of the odd
/// elements that are at even positions (indices are zero-based).
///
/// Examples:
///
///     solution([5, 8, 7, 1]) // 12
///     solution([3, 3, 3, 3, 3]) // 9
///     solution([30, 13, 24, 321]) // 0
func solution(_ numbers: [Int]) -> Int {
    var sum = 0
    for (index, number) in numbers.enumerated()
    where index.isMultiple(of: 2) && !number.isMultiple(of: 2) {
        sum += number
    }
    return sum
}
