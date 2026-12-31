/**
 * Returns `true` if there are two distinct elements in [numbers] that sum to zero,
 * and `false` otherwise.
 *
 * Two elements are distinct if they are at different positions in the list;
 * their values may be equal.
 *
 * Examples:
 * ```
 * pairsSumToZero(listOf(1L, 3L, 5L, 0L)) // false
 * pairsSumToZero(listOf(1L, 3L, -2L, 1L)) // false
 * pairsSumToZero(listOf(1L, 2L, 3L, 7L)) // false
 * pairsSumToZero(listOf(2L, 4L, -5L, 3L, 5L, 7L)) // true
 * pairsSumToZero(listOf(1L)) // false
 * ```
 */
fun pairsSumToZero(numbers: List<Long>): Boolean {
    val seen = HashSet<Long>()
    for (number in numbers) {
        // Long.MIN_VALUE has no opposite in Long, so it cannot be part of a pair.
        if (number != Long.MIN_VALUE && -number in seen) return true
        seen.add(number)
    }
    return false
}
