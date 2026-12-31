/**
 * Returns the given integers in "strange" order.
 *
 * Strange sorting starts with the minimum value, then takes the maximum of the
 * remaining integers, then the minimum of the remaining ones, and so on.
 *
 * Examples:
 * ```
 * strangeSortList(listOf(1L, 2L, 3L, 4L)) == listOf(1L, 4L, 2L, 3L)
 * strangeSortList(listOf(5L, 5L, 5L, 5L)) == listOf(5L, 5L, 5L, 5L)
 * strangeSortList(emptyList()) == emptyList<Long>()
 * ```
 */
fun strangeSortList(numbers: List<Long>): List<Long> {
    val sorted = numbers.sorted()
    return List(sorted.size) { i ->
        if (i % 2 == 0) sorted[i / 2] else sorted[sorted.size - 1 - i / 2]
    }
}
