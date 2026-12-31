/**
 * Returns the largest prime factor of [n]. Assumes that [n] > 1 and is not a prime.
 *
 * ```
 * largestPrimeFactor(13195L) // 29
 * largestPrimeFactor(2048L) // 2
 * ```
 */
fun largestPrimeFactor(n: Long): Long {
    var remaining = n
    var largest = 1L
    var factor = 2L
    while (factor <= remaining / factor) {
        if (remaining % factor == 0L) {
            largest = factor
            remaining /= factor
        } else {
            factor++
        }
    }
    return if (remaining > 1L) remaining else largest
}
