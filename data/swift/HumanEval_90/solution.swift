/// Returns the second smallest distinct element of a list of integers.
///
/// Equal elements count once, so the result is the smallest element that is
/// strictly greater than the minimum.
///
/// - Parameter numbers: The integers to search, in any order.
/// - Returns: The second smallest element, or `nil` if there is no such element.
///
/// Examples:
/// ```swift
/// nextSmallest([1, 2, 3, 4, 5]) // 2
/// nextSmallest([5, 1, 4, 3, 2]) // 2
/// nextSmallest([]) // nil
/// nextSmallest([1, 1]) // nil
/// ```
func nextSmallest(_ numbers: [Int]) -> Int? {
    guard let smallest = numbers.min() else { return nil }
    return numbers.filter { $0 > smallest }.min()
}
