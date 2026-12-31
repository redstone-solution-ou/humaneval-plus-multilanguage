import Foundation

/// Returns a copy of `list` in which the values at the indices that are divisible
/// by three are sorted in ascending order among those indices, while the values at
/// all the other indices are left unchanged.
///
/// Indices start at 0, so the sorted positions are 0, 3, 6, and so on.
///
/// Examples:
///
/// ```swift
/// sortThird([1, 2, 3]) // [1, 2, 3]
/// sortThird([5, 6, 3, 4, 8, 9, 2]) // [2, 6, 3, 4, 8, 9, 5]
/// ```
///
/// - Parameter list: The integers to rearrange.
/// - Returns: An array of the same length as `list`, with every third value sorted.
func sortThird(_ list: [Int]) -> [Int] {
    let indices = stride(from: 0, to: list.count, by: 3)
    let sortedValues = indices.map { list[$0] }.sorted()
    var result = list
    for (index, value) in zip(indices, sortedValues) {
        result[index] = value
    }
    return result
}
