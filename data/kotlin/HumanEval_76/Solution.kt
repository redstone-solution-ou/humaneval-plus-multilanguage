import java.math.BigInteger

/**
 * Returns `true` if the number [x] is a simple power of [n], and `false` otherwise.
 *
 * [x] is a simple power of [n] if there is a non-negative integer `k` such that
 * `n.pow(k) == x`. Both numbers may be zero or negative.
 *
 * For example:
 * ```
 * isSimplePower(1.toBigInteger(), 4.toBigInteger()) // true
 * isSimplePower(2.toBigInteger(), 2.toBigInteger()) // true
 * isSimplePower(8.toBigInteger(), 2.toBigInteger()) // true
 * isSimplePower(3.toBigInteger(), 2.toBigInteger()) // false
 * isSimplePower(3.toBigInteger(), 1.toBigInteger()) // false
 * isSimplePower(5.toBigInteger(), 3.toBigInteger()) // false
 * ```
 */
fun isSimplePower(x: BigInteger, n: BigInteger): Boolean {
    // n^0 == 1 and n^1 == n
    if (x == BigInteger.ONE || x == n) return true
    // The powers of 0, 1 and -1 are only 1 and n itself.
    if (n.abs() <= BigInteger.ONE) return false

    val limit = x.abs()
    var power = n
    while (power.abs() < limit) {
        power *= n
    }
    return power == x
}
