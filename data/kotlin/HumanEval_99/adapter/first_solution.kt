import java.math.BigDecimal
import java.math.BigInteger
import java.math.RoundingMode

/**
 * Returns the integer closest to the number represented by the string [value].
 * If the number is equidistant from two integers, it is rounded away from zero.
 *
 * The number can be arbitrarily large, so the result is a [BigInteger].
 *
 * Examples:
 * ```
 * closestInteger("10")   // 10
 * closestInteger("15.3") // 15
 * ```
 *
 * Note:
 * Rounding away from zero means that if the given number is equidistant
 * from two integers, the one to return is the one that is the farthest
 * from zero. For example, `closestInteger("14.5")` returns 15 and
 * `closestInteger("-14.5")` returns -15.
 */
fun closestInteger(value: String): BigInteger {
    // HALF_UP rounds ties away from zero, for negative numbers too.
    return BigDecimal(value.trim()).setScale(0, RoundingMode.HALF_UP).toBigInteger()
}
