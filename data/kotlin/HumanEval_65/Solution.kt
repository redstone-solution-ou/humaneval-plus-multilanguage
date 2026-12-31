import java.math.BigInteger

/**
 * Circularly shifts the decimal digits of the non-negative integer [x] to the right by [shift]
 * positions and returns the result as a string.
 *
 * If [shift] is greater than the number of digits, returns the digits reversed.
 *
 * Examples:
 * ```
 * circularShift(12.toBigInteger(), 1.toBigInteger()) // "21"
 * circularShift(12.toBigInteger(), 2.toBigInteger()) // "12"
 * ```
 */
fun circularShift(x: BigInteger, shift: BigInteger): String {
    val digits = x.toString()
    if (shift > digits.length.toBigInteger()) return digits.reversed()
    val split = digits.length - shift.toInt()
    return digits.substring(split) + digits.substring(0, split)
}
