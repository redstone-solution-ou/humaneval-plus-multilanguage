/**
 * Takes a string that contains only square brackets.
 *
 * Returns `true` if and only if there is a valid subsequence of brackets
 * in which at least one bracket is nested.
 *
 * Examples:
 * ```
 * isNested("[[]]") == true
 * isNested("[]]]]]]][[[[[]") == false
 * isNested("[][]") == false
 * isNested("[]") == false
 * isNested("[[][]]") == true
 * isNested("[[]][[") == true
 * ```
 */
fun isNested(string: String): Boolean {
    // A subsequence need not be contiguous: a nested one exists exactly when "[[]]" is a
    // subsequence, that is, two closing brackets come after the second opening bracket.
    val first = string.indexOf('[')
    if (first < 0) return false
    val second = string.indexOf('[', first + 1)
    if (second < 0) return false
    return string.substring(second + 1).count { it == ']' } >= 2
}
