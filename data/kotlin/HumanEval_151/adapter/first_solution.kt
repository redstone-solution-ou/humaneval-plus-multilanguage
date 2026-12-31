/**
 * Returns the sum of the squares of the odd integers in [numbers].
 * Negative numbers and numbers that are not integers are ignored.
 *
 * The list can mix integers ([Int] or [Long]) and [Double] values. A [Double] never
 * counts as an integer, even when its fractional part is zero (for example `3.0`).
 *
 * If the list is empty, the result is 0.
 *
 * Examples:
 * ```
 * doubleTheDifference(listOf(1, 3, 2, 0)) // 1 + 9 + 0 + 0 = 10
 * doubleTheDifference(listOf(-1, -2, 0))  // 0
 * doubleTheDifference(listOf(9, -2))      // 81
 * doubleTheDifference(listOf(0))          // 0
 * ```
 */
fun doubleTheDifference(numbers: List<Number>): Long {
    var sum = 0L
    for (number in numbers) {
        if (number !is Int && number !is Long) continue
        val n = number.toLong()
        if (n > 0L && n % 2L != 0L) {
            sum += n * n
        }
    }
    return sum
}
