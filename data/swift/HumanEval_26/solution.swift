import Foundation

/// Removes every element that occurs more than once in an array of integers.
///
/// The remaining elements keep the same order as in the input.
///
/// ```swift
/// removeDuplicates([1, 2, 3, 2, 4]) // [1, 3, 4]
/// ```
///
/// - Parameter numbers: The integers to filter.
/// - Returns: The elements that occur exactly once in `numbers`, in their original order.
func removeDuplicates(_ numbers: [Int]) -> [Int] {
    var counts: [Int: Int] = [:]
    for number in numbers {
        counts[number, default: 0] += 1
    }
    return numbers.filter { counts[$0] == 1 }
}
