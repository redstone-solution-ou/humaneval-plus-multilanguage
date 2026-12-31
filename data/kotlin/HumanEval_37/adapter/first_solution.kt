/**
 * Returns a list that is identical to [l] at the odd indices, while its values at the
 * even indices are the values of the even indices of [l], but sorted in ascending order.
 * Indices start at 0.
 *
 * Examples:
 * ```
 * sortEven(listOf(1, 2, 3)) // [1, 2, 3]
 * sortEven(listOf(5, 6, 3, 4)) // [3, 6, 5, 4]
 * ```
 */
fun <T : Comparable<T>> sortEven(l: List<T>): List<T> {
    val sortedEvens = l.filterIndexed { i, _ -> i % 2 == 0 }.sorted()
    return l.mapIndexed { i, x -> if (i % 2 == 0) sortedEvens[i / 2] else x }
}
