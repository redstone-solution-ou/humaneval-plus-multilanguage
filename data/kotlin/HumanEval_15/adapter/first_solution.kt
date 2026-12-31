/**
 * Returns a string containing the space-delimited numbers from 0 up to [n], inclusive.
 *
 * Examples:
 * ```
 * stringSequence(0) // "0"
 * stringSequence(5) // "0 1 2 3 4 5"
 * ```
 */
fun stringSequence(n: Long): String {
    return (0L..n).joinToString(" ")
}
