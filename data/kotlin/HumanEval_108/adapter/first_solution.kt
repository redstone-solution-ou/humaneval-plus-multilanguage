import java.math.BigInteger

/**
 * Returns how many of the given [numbers] have a sum of digits greater than 0.
 *
 * If a number is negative, then its first signed digit is negative:
 * for example, -123 has the signed digits -1, 2, and 3.
 *
 * Examples:
 * ```
 * countNums(emptyList()) == 0L
 * countNums(listOf(-1, 11, -11).map { it.toBigInteger() }) == 1L
 * countNums(listOf(1, 1, 2).map { it.toBigInteger() }) == 3L
 * ```
 */
fun countNums(numbers: List<BigInteger>): Long {
    return numbers.count { signedDigitSum(it) > 0 }.toLong()
}

private fun signedDigitSum(number: BigInteger): Int {
    val digits = number.abs().toString().map { it - '0' }
    val sum = digits.sum()
    return if (number.signum() < 0) sum - 2 * digits.first() else sum
}
