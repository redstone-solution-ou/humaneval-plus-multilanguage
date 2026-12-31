/**
 * Checks whether a string of angle brackets is correctly bracketed.
 *
 * [brackets] is a string of `<` and `>`.
 * Returns `true` if every opening bracket has a corresponding closing bracket.
 *
 * Examples:
 * ```
 * correctBracketing("<") == false
 * correctBracketing("<>") == true
 * correctBracketing("<<><>>") == true
 * correctBracketing("><<>") == false
 * ```
 */
fun correctBracketing(brackets: String): Boolean {
    var depth = 0
    for (bracket in brackets) {
        when (bracket) {
            '<' -> depth++
            '>' -> depth--
        }
        if (depth < 0) return false
    }
    return depth == 0
}
