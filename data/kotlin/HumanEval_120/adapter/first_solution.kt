/**
 * Given a list [arr] of integers and a non-negative integer [k], returns a list of length [k]
 * with the [k] largest numbers in [arr], sorted in ascending order.
 *
 * Example 1:
 * ```
 * maximum(listOf(-3L, -4L, 5L), 3L) // listOf(-4L, -3L, 5L)
 * ```
 *
 * Example 2:
 * ```
 * maximum(listOf(4L, -4L, 4L), 2L) // listOf(4L, 4L)
 * ```
 *
 * Example 3:
 * ```
 * maximum(listOf(-3L, 2L, 1L, 2L, -1L, -2L, 1L), 1L) // listOf(2L)
 * ```
 *
 * Notes:
 * 1. The size of the list is in the range `1..1000`.
 * 2. The elements of the list are in the range `-1000..1000`.
 * 3. `0 <= k <= arr.size`
 */
fun maximum(arr: List<Long>, k: Long): List<Long> {
    return arr.sorted().takeLast(k.toInt())
}
