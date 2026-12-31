/**
 * Returns `true` if [a] is the product of exactly three prime numbers, and `false` otherwise.
 *
 * The three primes do not have to be distinct: for example, 8 = 2 * 2 * 2 qualifies.
 * [a] is less than 100, and it can be zero or negative (the result is then `false`).
 *
 * Example:
 * ```
 * isMultiplyPrime(30) == true // 30 = 2 * 3 * 5
 * ```
 */
fun isMultiplyPrime(a: Long): Boolean {
    return a > 1 && countPrimeFactors(a) == 3
}

/** Counts the prime factors of [n] with multiplicity, for [n] >= 2. */
private fun countPrimeFactors(n: Long): Int {
    var remaining = n
    var count = 0
    var divisor = 2L
    while (divisor <= remaining / divisor) {
        while (remaining % divisor == 0L) {
            remaining /= divisor
            count++
        }
        divisor++
    }
    if (remaining > 1) count++
    return count
}
