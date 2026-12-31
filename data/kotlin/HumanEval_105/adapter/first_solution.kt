private val DIGIT_NAMES =
    listOf("One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine")

/**
 * Given a list of integers, sorts the integers that are between 1 and 9 inclusive,
 * reverses the resulting list, and then replaces each digit by its corresponding name from
 * "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
 *
 * For example:
 * ```
 * arr = listOf(2, 1, 1, 4, 5, 8, 2, 3)
 *   -> sort arr -> [1, 1, 2, 2, 3, 4, 5, 8]
 *   -> reverse arr -> [8, 5, 4, 3, 2, 2, 1, 1]
 * returns listOf("Eight", "Five", "Four", "Three", "Two", "Two", "One", "One")
 * ```
 *
 * If the list is empty, returns an empty list:
 * ```
 * arr = emptyList()
 * returns emptyList()
 * ```
 *
 * If the list has any strange number, ignores it:
 * ```
 * arr = listOf(1, -1, 55)
 *   -> sort arr -> [-1, 1, 55]
 *   -> reverse arr -> [55, 1, -1]
 * returns listOf("One")
 * ```
 */
fun byLength(arr: List<Long>): List<String> {
    return arr
        .filter { it in 1L..9L }
        .sortedDescending()
        .map { DIGIT_NAMES[(it - 1).toInt()] }
}
