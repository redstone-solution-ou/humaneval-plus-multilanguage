/**
 * Takes a string that holds multiple groups of nested parentheses, separated by spaces.
 * For each group, returns the deepest level of nesting of its parentheses.
 *
 * For example, `(()())` has a maximum of two levels of nesting, while `((()))` has three.
 *
 * Example:
 * ```
 * parseNestedParens("(()()) ((())) () ((())()())") // [2, 3, 1, 3]
 * ```
 */
fun parseNestedParens(parenString: String): List<Long> {
    return parenString.split(' ').filter { it.isNotEmpty() }.map(::maxDepth)
}

private fun maxDepth(group: String): Long {
    var depth = 0L
    var deepest = 0L
    for (ch in group) {
        when (ch) {
            '(' -> {
                depth++
                deepest = maxOf(deepest, depth)
            }
            ')' -> depth--
        }
    }
    return deepest
}
