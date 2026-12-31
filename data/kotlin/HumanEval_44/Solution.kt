/**
 * Converts the non-negative number [x] to the numerical base [base] and
 * returns the string representation of the result.
 *
 * The base is at least 2 and less than 10.
 *
 * Examples:
 * ```
 * changeBase(8L, 3L) // "22"
 * changeBase(8L, 2L) // "1000"
 * changeBase(7L, 2L) // "111"
 * ```
 */
fun changeBase(x: Long, base: Long): String {
    if (x == 0L) return "0"
    val digits = StringBuilder()
    var remaining = x
    while (remaining > 0L) {
        digits.append(remaining % base)
        remaining /= base
    }
    return digits.reverse().toString()
}
