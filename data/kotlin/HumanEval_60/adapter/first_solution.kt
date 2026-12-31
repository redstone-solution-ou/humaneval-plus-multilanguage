/**
 * Returns the sum of the integers from 1 to [n], inclusive.
 *
 * Examples:
 * ```
 * sumToN(30L) == 465L
 * sumToN(100L) == 5050L
 * sumToN(5L) == 15L
 * sumToN(10L) == 55L
 * sumToN(1L) == 1L
 * ```
 */
fun sumToN(n: Long): Long {
    if (n < 1L) return 0L
    // Halve the even factor first, so that the product does not overflow early.
    return if (n % 2L == 0L) (n / 2L) * (n + 1L) else n * ((n - 1L) / 2L + 1L)
}
