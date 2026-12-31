import java.math.BigInteger

/**
 * Returns a list of size [n] such that the value of the element at index `i` is
 * the factorial of `i` if `i` is even, or the sum of the numbers from 1 to `i` otherwise.
 *
 * `i` starts from 1.
 * The factorial of `i` is the multiplication of the numbers from 1 to `i` (`1 * 2 * ... * i`).
 *
 * Example:
 * ```
 * f(5) == listOf(1, 2, 6, 24, 15).map { it.toBigInteger() }
 * ```
 */
fun f(n: Long): List<BigInteger> {
    val result = mutableListOf<BigInteger>()
    var factorial = BigInteger.ONE
    var sum = BigInteger.ZERO
    for (i in 1L..n) {
        val value = BigInteger.valueOf(i)
        factorial = factorial.multiply(value)
        sum = sum.add(value)
        result.add(if (i % 2 == 0L) factorial else sum)
    }
    return result
}
