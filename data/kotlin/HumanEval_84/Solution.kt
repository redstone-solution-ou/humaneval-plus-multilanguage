/**
 * Given a non-negative integer [n], returns the sum of its decimal digits, written in binary.
 *
 * Examples:
 * ```
 * solve(1000L) // the sum of the digits is 1, the result is "1"
 * solve(150L)  // the sum of the digits is 6, the result is "110"
 * solve(147L)  // the sum of the digits is 12, the result is "1100"
 * ```
 *
 * @param n an integer, with 0 <= n <= 10000
 * @return the binary representation of the sum of the decimal digits of [n], without a prefix
 */
fun solve(n: Long): String {
    return n.toString().sumOf { it.digitToInt() }.toString(radix = 2)
}
