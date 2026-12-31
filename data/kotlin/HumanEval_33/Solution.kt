/**
 * Returns a list that is identical to [l] at the indices that are not divisible by three,
 * while its values at the indices that are divisible by three are the values of [l]
 * at those same indices, but sorted in ascending order.
 *
 * Examples:
 * ```
 * sortThird(listOf(1, 2, 3)) // [1, 2, 3]
 * sortThird(listOf(5, 6, 3, 4, 8, 9, 2)) // [2, 6, 3, 4, 8, 9, 5]
 * ```
 */
fun sortThird(l: List<Long>): List<Long> {
    val sortedThirds = l.filterIndexed { i, _ -> i % 3 == 0 }.sorted()
    return l.mapIndexed { i, value -> if (i % 3 == 0) sortedThirds[i / 3] else value }
}
