/**
 * Returns `true` if there are three distinct elements in [numbers] that sum to zero,
 * and `false` otherwise.
 *
 * Elements are distinct if they are at different positions in the list; their values may be equal.
 *
 * Examples:
 * ```
 * triplesSumToZero(listOf(1, 3, 5, 0)) // false
 * triplesSumToZero(listOf(1, 3, -2, 1)) // true
 * triplesSumToZero(listOf(1, 2, 3, 7)) // false
 * triplesSumToZero(listOf(2, 4, -5, 3, 9, 7)) // true
 * triplesSumToZero(listOf(1)) // false
 * ```
 */
fun triplesSumToZero(numbers: List<Long>): Boolean {
    for (i in numbers.indices) {
        for (j in i + 1 until numbers.size) {
            for (k in j + 1 until numbers.size) {
                if (numbers[i] + numbers[j] + numbers[k] == 0L) return true
            }
        }
    }
    return false
}
