/**
 * Splits a string containing multiple groups of nested parentheses into separate strings,
 * one per group, and returns them as a list in their original order.
 *
 * Separate groups are balanced (each open parenthesis is properly closed) and are not nested
 * within each other. Any spaces in [parenString] are ignored.
 *
 * Example:
 * ```
 * separateParenGroups("( ) (( )) (( )( ))") // ["()", "(())", "(()())"]
 * ```
 */
fun separateParenGroups(parenString: String): List<String> {
    val groups = mutableListOf<String>()
    val current = StringBuilder()
    var depth = 0
    for (ch in parenString) {
        when (ch) {
            '(' -> {
                depth++
                current.append(ch)
            }
            ')' -> {
                depth--
                current.append(ch)
                if (depth == 0) {
                    groups.add(current.toString())
                    current.clear()
                }
            }
        }
    }
    return groups
}
