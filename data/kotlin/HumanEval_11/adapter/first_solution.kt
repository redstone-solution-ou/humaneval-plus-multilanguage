/**
 * Performs a binary XOR on two strings [a] and [b] of equal length, which consist only of
 * the characters '1' and '0', and returns the result as a string of the same form.
 *
 * Example:
 * ```
 * stringXor("010", "110") // "100"
 * ```
 */
fun stringXor(a: String, b: String): String {
    return a.zip(b) { x, y -> if (x == y) '0' else '1' }.joinToString("")
}
