import Foundation

/// Returns the `k` largest numbers of `arr`, sorted in ascending order.
///
/// Example 1:
///
///     maximum([-3, -4, 5], 3) // [-4, -3, 5]
///
/// Example 2:
///
///     maximum([4, -4, 4], 2) // [4, 4]
///
/// Example 3:
///
///     maximum([-3, 2, 1, 2, -1, -2, 1], 1) // [2]
///
/// - Parameters:
///   - arr: An array of integers. It has from 1 to 1000 elements, and each
///     element is in the range `-1000...1000`.
///   - k: The number of elements to return, with `0 <= k <= arr.count`.
/// - Returns: A sorted array of length `k` with the `k` largest numbers of `arr`.
func maximum(_ arr: [Int], _ k: Int) -> [Int] {
    return Array(arr.sorted().suffix(k))
}
