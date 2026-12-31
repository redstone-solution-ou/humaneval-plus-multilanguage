/// Returns whether the given numbers are sorted in ascending order.
///
/// Duplicates are allowed, but if the array has more than one duplicate of
/// the same number (that is, a number appears more than twice), the result
/// is `false`. Assume that there are no negative numbers and only integers.
///
/// Examples:
/// ```swift
/// isSorted([5]) // true
/// isSorted([1, 2, 3, 4, 5]) // true
/// isSorted([1, 3, 2, 4, 5]) // false
/// isSorted([1, 2, 3, 4, 5, 6]) // true
/// isSorted([1, 2, 3, 4, 5, 6, 7]) // true
/// isSorted([1, 3, 2, 4, 5, 6, 7]) // false
/// isSorted([1, 2, 2, 3, 3, 4]) // true
/// isSorted([1, 2, 2, 2, 3, 4]) // false
/// ```
func isSorted(_ numbers: [Int]) -> Bool {
    for i in numbers.indices.dropFirst() {
        if numbers[i - 1] > numbers[i] {
            return false
        }
        // In a sorted prefix, equal numbers are adjacent.
        if i >= 2 && numbers[i - 2] == numbers[i] {
            return false
        }
    }
    return true
}
