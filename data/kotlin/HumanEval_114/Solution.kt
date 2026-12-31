/**
 * Given a list of integers [nums], finds the minimum sum of any non-empty sub-array
 * (contiguous run of elements) of [nums].
 *
 * Examples:
 * ```
 * minSubArraySum(listOf(2L, 3L, 4L, 1L, 2L, 4L)) == 1L
 * minSubArraySum(listOf(-1L, -2L, -3L)) == -6L
 * ```
 */
fun minSubArraySum(nums: List<Long>): Long {
    var best = nums.first()
    var current = best
    for (i in 1 until nums.size) {
        // Smallest sum of a sub-array that ends at index i.
        current = minOf(current, 0L) + nums[i]
        best = minOf(best, current)
    }
    return best
}
