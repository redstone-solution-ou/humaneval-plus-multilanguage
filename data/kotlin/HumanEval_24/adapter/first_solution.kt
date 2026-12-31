/**
 * For a given number [n], finds the largest number that divides [n] evenly and is smaller than [n].
 *
 * ```
 * largestDivisor(15L) // 5L
 * ```
 */
fun largestDivisor(n: Long): Long {
    // The largest proper divisor is n divided by its smallest prime factor.
    var factor = 2L
    while (factor <= n / factor) {
        if (n % factor == 0L) return n / factor
        factor++
    }
    return 1L
}
