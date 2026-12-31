/// Determines whether two distinct elements of an array sum to zero.
///
/// Two elements are distinct when they are at different positions in the array;
/// their values may be equal.
///
/// - Parameter numbers: An array of integers.
/// - Returns: `true` if there are two distinct elements in `numbers` that
///   sum to zero, and `false` otherwise.
///
/// Examples:
/// ```swift
/// pairsSumToZero([1, 3, 5, 0])         // false
/// pairsSumToZero([1, 3, -2, 1])        // false
/// pairsSumToZero([1, 2, 3, 7])         // false
/// pairsSumToZero([2, 4, -5, 3, 5, 7])  // true
/// pairsSumToZero([1])                  // false
/// ```
func pairsSumToZero(_ numbers: [Int]) -> Bool {
    var seen = Set<Int>()
    for number in numbers {
        // Int.min has no representable opposite, so it cannot be part of a pair.
        if number != Int.min && seen.contains(-number) {
            return true
        }
        seen.insert(number)
    }
    return false
}
