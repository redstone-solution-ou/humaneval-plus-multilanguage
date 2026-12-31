import java.math.BigInteger

/**
 * Returns the [n]-th number (counting from 1) that is both a Fibonacci number and prime.
 *
 * You may assume that `1 <= n <= 12`, so the result always fits in a [Long].
 *
 * Examples:
 * ```
 * primeFib(1) == 2L
 * primeFib(2) == 3L
 * primeFib(3) == 5L
 * primeFib(4) == 13L
 * primeFib(5) == 89L
 * ```
 */
fun primeFib(n: Long): Long {
    require(n >= 1) { "n must be positive" }
    var current = 1L
    var next = 2L
    var found = 0L
    while (true) {
        if (isPrime(current)) {
            found++
            if (found == n) return current
        }
        val following = Math.addExact(current, next)
        current = next
        next = following
    }
}

private val WITNESSES = longArrayOf(2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)

/** Miller-Rabin test; with these witnesses it is exact for every Long. */
private fun isPrime(value: Long): Boolean {
    if (value < 2L) return false
    for (p in WITNESSES) {
        if (value % p == 0L) return value == p
    }
    val shift = (value - 1).countTrailingZeroBits()
    val modulus = BigInteger.valueOf(value)
    val minusOne = modulus - BigInteger.ONE
    val oddPart = BigInteger.valueOf((value - 1) shr shift)
    return WITNESSES.all { witness ->
        var x = BigInteger.valueOf(witness).modPow(oddPart, modulus)
        var passes = x == BigInteger.ONE || x == minusOne
        var round = 1
        while (!passes && round < shift) {
            x = (x * x).mod(modulus)
            passes = x == minusOne
            round++
        }
        passes
    }
}
