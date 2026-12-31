/**
 * Returns all prime numbers strictly less than the non-negative integer [n], in ascending order.
 *
 * Examples:
 * ```
 * countUpTo(5)  // [2, 3]
 * countUpTo(11) // [2, 3, 5, 7]
 * countUpTo(0)  // []
 * countUpTo(20) // [2, 3, 5, 7, 11, 13, 17, 19]
 * countUpTo(1)  // []
 * countUpTo(18) // [2, 3, 5, 7, 11, 13, 17]
 * ```
 */
fun countUpTo(n: Long): List<Long> {
    val primes = mutableListOf<Long>()
    var candidate = 2L
    while (candidate < n) {
        if (hasNoDivisorIn(primes, candidate)) {
            primes.add(candidate)
        }
        candidate++
    }
    return primes
}

/** Tells whether no prime of [primes] up to the square root of [candidate] divides it. */
private fun hasNoDivisorIn(primes: List<Long>, candidate: Long): Boolean {
    for (p in primes) {
        if (p * p > candidate) return true
        if (candidate % p == 0L) return false
    }
    return true
}
