/**
 * You are given a list of two strings, both of which consist only of open
 * parentheses `'('` and close parentheses `')'`.
 *
 * Your job is to check whether it is possible to concatenate the two strings in
 * some order so that the resulting string is good.
 *
 * A string is considered good if and only if all of its parentheses are balanced.
 * For example, the string `"(())()"` is good, while the string `"())"` is not.
 *
 * Return `"Yes"` if there is a way to make a good string, and `"No"` otherwise.
 *
 * Examples:
 * ```
 * matchParens(listOf("()(", ")")) == "Yes"
 * matchParens(listOf(")", ")")) == "No"
 * ```
 */
fun matchParens(parts: List<String>): String {
    val forward = parts.joinToString("")
    val backward = parts.reversed().joinToString("")
    return if (isBalanced(forward) || isBalanced(backward)) "Yes" else "No"
}

private fun isBalanced(s: String): Boolean {
    var depth = 0
    for (ch in s) {
        if (ch == '(') depth++ else depth--
        if (depth < 0) return false
    }
    return depth == 0
}
