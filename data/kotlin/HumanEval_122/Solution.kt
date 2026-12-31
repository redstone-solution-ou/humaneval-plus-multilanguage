/**
 * Given a non-empty list of integers [arr] and an integer [k], returns the sum of the
 * elements with at most two digits from the first [k] elements of [arr].
 * The minus sign of a negative number does not count as a digit.
 *
 * Example:
 *
 * ```
 * addElements(listOf(111L, 21L, 3L, 4000L, 5L, 6L, 7L, 8L, 9L), 4L) // 24, the sum of 21 + 3
 * ```
 *
 * Constraints:
 * 1. `1 <= arr.size <= 100`
 * 2. `1 <= k <= arr.size`
 */
fun addElements(arr: List<Long>, k: Long): Long {
    return arr.take(k.toInt()).filter { it in -99L..99L }.sum()
}
