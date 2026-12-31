import java.math.BigInteger

/**
 * Given a positive integer [n], returns the product of its odd digits.
 * Returns 0 if all digits are even.
 *
 * For example:
 * ```
 * digits(1.toBigInteger()) == 1.toBigInteger()
 * digits(4.toBigInteger()) == 0.toBigInteger()
 * digits(235.toBigInteger()) == 15.toBigInteger()
 * ```
 */
fun digits(n: BigInteger): BigInteger {
    val oddDigits = n.toString().filter { it.isDigit() }.map { it.digitToInt() }.filter { it % 2 == 1 }
    if (oddDigits.isEmpty()) return BigInteger.ZERO
    return oddDigits.fold(BigInteger.ONE) { product, digit -> product * digit.toBigInteger() }
}
