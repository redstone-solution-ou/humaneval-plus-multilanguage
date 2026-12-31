/**
 * Returns the number of elements of [nums] that are greater than 10 and whose
 * first and last digits are both odd (1, 3, 5, 7, 9).
 *
 * Examples:
 * ```
 * specialFilter(listOf(15L, -73L, 14L, -15L)) // 1L
 * specialFilter(listOf(33L, -2L, -3L, 45L, 21L, 109L)) // 2L
 * ```
 */
fun specialFilter(nums: List<Long>): Long =
    nums.count { it > 10L && it % 2L == 1L && firstDigit(it) % 2L == 1L }.toLong()

private fun firstDigit(n: Long): Long {
    var rest = n
    while (rest >= 10L) {
        rest /= 10L
    }
    return rest
}
