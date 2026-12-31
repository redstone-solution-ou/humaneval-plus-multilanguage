/**
 * Returns a pair `(a, b)`, where `a` is the largest of the negative integers
 * and `b` is the smallest of the positive integers in [numbers].
 *
 * If there are no negative or no positive integers, the corresponding
 * component is `null`.
 *
 * Examples:
 * ```
 * largestSmallestIntegers(listOf(2L, 4L, 1L, 3L, 5L, 7L)) == Pair(null, 1L)
 * largestSmallestIntegers(emptyList()) == Pair(null, null)
 * largestSmallestIntegers(listOf(0L)) == Pair(null, null)
 * ```
 */
fun largestSmallestIntegers(numbers: List<Long>): Pair<Long?, Long?> {
    val largestNegative = numbers.filter { it < 0L }.maxOrNull()
    val smallestPositive = numbers.filter { it > 0L }.minOrNull()
    return Pair(largestNegative, smallestPositive)
}
