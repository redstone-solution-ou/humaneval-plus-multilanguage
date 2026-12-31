/**
 * Returns the sorted unique elements of [list].
 *
 * Example:
 * ```
 * unique(listOf(5, 3, 5, 2, 3, 3, 9, 0, 123)) // [0, 2, 3, 5, 9, 123]
 * ```
 */
fun <T : Comparable<T>> unique(list: List<T>): List<T> {
    return list.distinct().sorted()
}
