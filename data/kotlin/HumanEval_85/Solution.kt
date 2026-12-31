/**
 * Given a non-empty list of integers [lst], returns the sum of the even elements that are at odd indices.
 *
 * Indices are zero-based. If there are no such elements, the result is 0.
 *
 * Examples:
 * ```
 * add(listOf(4L, 2L, 6L, 7L)) == 2L
 * ```
 */
fun add(lst: List<Long>): Long {
    var sum = 0L
    for ((index, value) in lst.withIndex()) {
        if (index % 2 == 1 && value % 2L == 0L) {
            sum += value
        }
    }
    return sum
}
