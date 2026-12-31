/**
 * Given a non-empty list of integers, returns the sum of all the odd elements
 * that are at even positions (indices are zero-based).
 *
 * Examples:
 * ```
 * solution(listOf(5L, 8L, 7L, 1L)) // 12L
 * solution(listOf(3L, 3L, 3L, 3L, 3L)) // 9L
 * solution(listOf(30L, 13L, 24L, 321L)) // 0L
 * ```
 */
fun solution(lst: List<Long>): Long {
    var sum = 0L
    for ((index, value) in lst.withIndex()) {
        if (index % 2 == 0 && value % 2L != 0L) {
            sum += value
        }
    }
    return sum
}
