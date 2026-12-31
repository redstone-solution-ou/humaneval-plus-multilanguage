import Foundation

/// Returns the sorted, unique elements that are common to both arrays.
///
/// Examples:
///
///     common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121])  // [1, 5, 653]
///     common([5, 3, 2, 8], [3, 2])  // [2, 3]
func common(_ l1: [Int], _ l2: [Int]) -> [Int] {
    return Set(l1).intersection(l2).sorted()
}
