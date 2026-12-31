import java.math.BigInteger

/**
 * Builds an algebraic expression from the given [operators] and [operands], and returns
 * the value of this expression.
 *
 * The expression is `operands[0] operators[0] operands[1] operators[1] operands[2] ...`.
 *
 * The basic algebra operations are:
 * - Addition (`"+"`)
 * - Subtraction (`"-"`)
 * - Multiplication (`"*"`)
 * - Floor division (`"//"`)
 * - Exponentiation (`"**"`)
 *
 * The usual precedence rules apply: exponentiation binds the tightest and groups from right
 * to left, then come multiplication and floor division, then addition and subtraction, which
 * all group from left to right.
 *
 * Example:
 * ```
 * doAlgebra(listOf("+", "*", "-"), listOf(2L, 3L, 4L, 5L)) // 2 + 3 * 4 - 5 = 9
 * ```
 *
 * Notes:
 * - The size of [operators] is equal to the size of [operands] minus one.
 * - [operands] contains only non-negative integers.
 * - [operators] has at least one operator, and [operands] has at least two operands.
 */
fun doAlgebra(operators: List<String>, operands: List<Long>): BigInteger {
    TODO("not implemented")
}
