/**
 * Sorts the given list of integers in ascending order according to the sum of their digits.
 *
 * Note: if there are several items with similar sum of their digits,
 * order them based on their index in the original list.
 *
 * For example:
 * ```
 * orderByPoints(listOf(1, 11, -1, -11, -12)) == listOf<Long>(-1, -11, 1, -12, 11)
 * orderByPoints(emptyList()) == emptyList<Long>()
 * ```
 */
fun orderByPoints(nums: List<Long>): List<Long> {
    // sortedBy is stable, so ties keep their original order.
    return nums.sortedBy { signedDigitSum(it) }
}

/** Sums the digits of [n]; the leading digit of a negative number counts as negative. */
private fun signedDigitSum(n: Long): Int {
    val digits = n.toString().removePrefix("-").map { it.digitToInt() }
    val sum = digits.sum()
    return if (n < 0) sum - 2 * digits.first() else sum
}
