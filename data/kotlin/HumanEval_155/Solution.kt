import java.math.BigInteger

/**
 * Given an integer, returns a pair that has the number of even and odd digits respectively.
 *
 * Examples:
 * ```
 * evenOddCount(BigInteger("-12")) // (1, 1)
 * evenOddCount(BigInteger("123")) // (1, 2)
 * ```
 */
fun evenOddCount(num: BigInteger): Pair<Long, Long> {
    val digits = num.abs().toString()
    val even = digits.count { (it - '0') % 2 == 0 }
    val odd = digits.length - even
    return Pair(even.toLong(), odd.toLong())
}
