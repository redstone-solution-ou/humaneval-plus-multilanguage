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
    // Index of the current operand; operators[pos] is the operator that follows it.
    var pos = 0

    fun parsePower(): BigInteger {
        val base = operands[pos].toBigInteger()
        if (operators.getOrNull(pos) != "**") return base
        pos++
        return power(base, parsePower())
    }

    fun parseTerm(): BigInteger {
        var result = parsePower()
        while (true) {
            val op = operators.getOrNull(pos)
            if (op != "*" && op != "//") return result
            pos++
            val right = parsePower()
            // Both sides are non-negative here, so truncated division is floor division.
            result = if (op == "*") result.multiply(right) else result.divide(right)
        }
    }

    var result = parseTerm()
    while (pos < operators.size) {
        val op = operators[pos]
        pos++
        val right = parseTerm()
        result = when (op) {
            "+" -> result.add(right)
            "-" -> result.subtract(right)
            else -> throw IllegalArgumentException("Unknown operator: $op")
        }
    }
    return result
}

/** Raises a non-negative [base] to a non-negative [exponent], which may be large if [base] is 0 or 1. */
private fun power(base: BigInteger, exponent: BigInteger): BigInteger = when {
    exponent.signum() == 0 -> BigInteger.ONE
    base <= BigInteger.ONE -> base
    else -> base.pow(exponent.intValueExact())
}
