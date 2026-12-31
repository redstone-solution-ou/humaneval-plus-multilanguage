/// Returns the sum of the elements with at most two digits among the first `k` elements of `arr`.
///
/// The sign of a negative number does not count as a digit.
///
/// Example:
///
///     addElements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4) // 24, the sum of 21 + 3
///
/// Constraints:
/// 1. `1 <= arr.count <= 100`
/// 2. `1 <= k <= arr.count`
///
/// - Parameters:
///   - arr: A non-empty array of integers.
///   - k: The number of leading elements of `arr` to consider.
/// - Returns: The sum of the elements with at most two digits among the first `k` elements.
func addElements(_ arr: [Int], _ k: Int) -> Int {
    return arr.prefix(k)
        .filter { (-99...99).contains($0) }
        .reduce(0, +)
}
