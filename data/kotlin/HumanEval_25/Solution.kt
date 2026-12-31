/**
 * Returns the prime factors of [n], ordered from smallest to largest.
 *
 * Each factor is listed as many times as it appears in the factorization,
 * so [n] is equal to the product of all the returned factors.
 *
 * Examples:
 * ```
 * factorize(8L)  // [2, 2, 2]
 * factorize(25L) // [5, 5]
 * factorize(70L) // [2, 5, 7]
 * ```
 */
fun factorize(n: Long): List<Long> {
    val factors = mutableListOf<Long>()
    var remaining = n
    var divisor = 2L
    // Dividing instead of squaring the divisor avoids an overflow for large n.
    while (divisor <= remaining / divisor) {
        if (remaining % divisor == 0L) {
            factors.add(divisor)
            remaining /= divisor
        } else {
            divisor++
        }
    }
    if (remaining > 1L) {
        factors.add(remaining)
    }
    return factors
}
