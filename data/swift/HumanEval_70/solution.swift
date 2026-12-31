import Foundation

/// Returns the given integers in "strange" order.
///
/// Strange sorting starts with the minimum value, then takes the maximum of the
/// remaining integers, then the minimum of the remaining integers, and so on.
///
/// Examples:
/// ```swift
/// strangeSort([1, 2, 3, 4]) // [1, 4, 2, 3]
/// strangeSort([5, 5, 5, 5]) // [5, 5, 5, 5]
/// strangeSort([]) // []
/// ```
///
/// - Parameter numbers: The integers to reorder.
/// - Returns: The integers of `numbers` in strange order.
func strangeSort(_ numbers: [Int]) -> [Int] {
    var remaining = numbers.sorted()[...]
    var result: [Int] = []
    result.reserveCapacity(numbers.count)
    var takeMinimum = true
    while let next = takeMinimum ? remaining.popFirst() : remaining.popLast() {
        result.append(next)
        takeMinimum.toggle()
    }
    return result
}
