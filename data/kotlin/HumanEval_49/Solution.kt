import java.math.BigInteger

/**
 * Returns 2^[n] modulo [p] (be aware of numerics).
 *
 * [n] is non-negative and [p] is positive.
 *
 * Examples:
 * ```
 * modp(3, 5) == 3L
 * modp(1101, 101) == 2L
 * modp(0, 101) == 1L
 * modp(3, 11) == 8L
 * modp(100, 101) == 1L
 * ```
 */
fun modp(n: Long, p: Long): Long {
    return BigInteger.TWO.modPow(BigInteger.valueOf(n), BigInteger.valueOf(p)).toLong()
}
