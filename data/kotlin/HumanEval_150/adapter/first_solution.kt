/**
 * Returns the value of [x] if [n] is a prime number, and the value of [y] otherwise.
 *
 * Examples:
 * ```
 * xOrY(7, 34, 12) == 34L
 * xOrY(15, 8, 5) == 5L
 * ```
 */
fun xOrY(n: Long, x: Long, y: Long): Long {
    return if (isPrime(n)) x else y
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
