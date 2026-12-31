/// Returns whether three distinct elements of a list of integers sum to zero.
///
/// Distinct elements are elements at three different positions in the list;
/// their values may be equal.
///
/// - Parameter numbers: The integers to search.
/// - Returns: `true` if there are three distinct elements in `numbers` that
///   sum to zero, and `false` otherwise.
///
/// Examples:
/// ```swift
/// triplesSumToZero([1, 3, 5, 0])         // false
/// triplesSumToZero([1, 3, -2, 1])        // true
/// triplesSumToZero([1, 2, 3, 7])         // false
/// triplesSumToZero([2, 4, -5, 3, 9, 7])  // true
/// triplesSumToZero([1])                  // false
/// ```
func triplesSumToZero(_ numbers: [Int]) -> Bool {
    fatalError("not implemented")
}
