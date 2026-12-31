/**
 * Returns the second smallest distinct element of [numbers],
 * or `null` if there is no such element.
 *
 * Examples:
 * ```
 * nextSmallest(listOf(1, 2, 3, 4, 5)) == 2L
 * nextSmallest(listOf(5, 1, 4, 3, 2)) == 2L
 * nextSmallest(emptyList()) == null
 * nextSmallest(listOf(1, 1)) == null
 * ```
 */
fun nextSmallest(numbers: List<Long>): Long? {
    val smallest = numbers.minOrNull() ?: return null
    return numbers.filter { it > smallest }.minOrNull()
}
