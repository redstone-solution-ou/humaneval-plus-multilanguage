/**
 * Checks whether every opening bracket in [brackets] has a corresponding closing bracket.
 *
 * Examples:
 * ```
 * correctBracketing("(") == false
 * correctBracketing("()") == true
 * correctBracketing("(()())") == true
 * correctBracketing(")(()") == false
 * ```
 *
 * @param brackets a string of `(` and `)`
 * @return `true` if every opening bracket has a corresponding closing bracket, `false` otherwise
 */
fun correctBracketing(brackets: String): Boolean {
    var depth = 0
    for (bracket in brackets) {
        when (bracket) {
            '(' -> depth++
            ')' -> depth--
        }
        if (depth < 0) return false
    }
    return depth == 0
}
