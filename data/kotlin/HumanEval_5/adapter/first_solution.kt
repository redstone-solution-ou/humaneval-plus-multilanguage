/**
 * Inserts the number [delimiter] between every two consecutive elements of the input list [numbers].
 *
 * ```
 * intersperse(emptyList(), 4L) // []
 * intersperse(listOf(1L, 2L, 3L), 4L) // [1, 4, 2, 4, 3]
 * ```
 */
fun intersperse(numbers: List<Long>, delimiter: Long): List<Long> {
    return buildList {
        numbers.forEachIndexed { index, number ->
            if (index > 0) add(delimiter)
            add(number)
        }
    }
}
