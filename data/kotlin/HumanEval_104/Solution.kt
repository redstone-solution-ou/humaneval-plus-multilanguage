/**
 * Given a list [x] of positive integers, returns a sorted list of all
 * the elements that don't have any even digit.
 *
 * Note: the returned list is sorted in increasing order.
 *
 * For example:
 * ```
 * uniqueDigits(listOf(15L, 33L, 1422L, 1L)) == listOf(1L, 15L, 33L)
 * uniqueDigits(listOf(152L, 323L, 1422L, 10L)) == emptyList<Long>()
 * ```
 */
fun uniqueDigits(x: List<Long>): List<Long> {
    return x.filter(::hasOnlyOddDigits).sorted()
}

private fun hasOnlyOddDigits(n: Long): Boolean =
    n.toString().none { it in "02468" }
