/// Returns the minimum sum of any non-empty contiguous subarray of `nums`.
///
/// - Parameter nums: A non-empty array of integers.
/// - Returns: The smallest sum over all non-empty contiguous subarrays of `nums`.
///
/// Examples:
/// ```swift
/// minSubArraySum([2, 3, 4, 1, 2, 4]) // 1
/// minSubArraySum([-1, -2, -3]) // -6
/// ```
func minSubArraySum(_ nums: [Int]) -> Int {
    precondition(!nums.isEmpty, "nums must not be empty")
    var current = nums[0]
    var best = nums[0]
    for value in nums.dropFirst() {
        // Extend the previous subarray only when it lowers the sum.
        current = min(current, 0) + value
        best = min(best, current)
    }
    return best
}
