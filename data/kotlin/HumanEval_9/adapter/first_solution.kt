/**
 * Returns the rolling maximum of [numbers]: the element at each index of the result is
 * the largest element of [numbers] from the start up to and including that index.
 *
 * The result has the same size as [numbers], and it is empty if [numbers] is empty.
 *
 * Example:
 * ```
 * rollingMax(listOf(1L, 2L, 3L, 2L, 3L, 4L, 2L)) // [1, 2, 3, 3, 3, 4, 4]
 * ```
 */
fun rollingMax(numbers: List<Long>): List<Long> {
    return numbers.runningReduce { max, number -> maxOf(max, number) }
}
