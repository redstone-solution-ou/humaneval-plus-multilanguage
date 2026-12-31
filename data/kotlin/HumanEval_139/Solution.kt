import java.math.BigInteger

/**
 * Returns the special factorial of [n], also known as the Brazilian factorial.
 *
 * The Brazilian factorial is defined as:
 * brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
 * where n > 0
 *
 * For example:
 * ```
 * specialFactorial(4) // 288
 * ```
 *
 * The function receives an integer as input and should return the special
 * factorial of this integer.
 */
fun specialFactorial(n: Long): BigInteger {
    var factorial = BigInteger.ONE
    var result = BigInteger.ONE
    for (i in 1L..n) {
        factorial *= BigInteger.valueOf(i)
        result *= factorial
    }
    return result
}
