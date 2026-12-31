/**
 * Finds the largest prime value in [numbers] and returns the sum of its decimal digits.
 *
 * The list contains at least one prime number.
 *
 * Examples:
 * ```
 * largestPrimeDigitSum(listOf(0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3)) // 10
 * largestPrimeDigitSum(listOf(1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1)) // 25
 * largestPrimeDigitSum(listOf(1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3)) // 13
 * largestPrimeDigitSum(listOf(0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6)) // 11
 * largestPrimeDigitSum(listOf(0, 81, 12, 3, 1, 21)) // 3
 * largestPrimeDigitSum(listOf(0, 8, 1, 2, 1, 7)) // 7
 * ```
 */
fun largestPrimeDigitSum(numbers: List<Long>): Long {
    var remaining = numbers.sortedDescending().first { isPrime(it) }
    var sum = 0L
    while (remaining > 0L) {
        sum += remaining % 10L
        remaining /= 10L
    }
    return sum
}

private fun isPrime(n: Long): Boolean {
    if (n < 2L) return false
    if (n < 4L) return true
    if (n % 2L == 0L) return false
    var divisor = 3L
    while (divisor <= n / divisor) {
        if (n % divisor == 0L) return false
        divisor += 2L
    }
    return true
}
