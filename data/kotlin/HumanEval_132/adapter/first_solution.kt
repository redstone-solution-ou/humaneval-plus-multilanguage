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
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    val pattern = "[[]]"
    var matched = 0
    for (ch in string) {
        if (ch == pattern[matched]) {
            matched++
            if (matched == pattern.length) return true
        }
    }
    return false
}
