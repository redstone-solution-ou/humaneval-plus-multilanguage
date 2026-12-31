object Solution {

  /** Builds an algebraic expression from a list of operators and a list of
    * operands, and returns the value of this expression.
    *
    * The operator at index `i` stands between the operands at indices `i` and
    * `i + 1`. The basic algebra operations are:
    *
    *   - Addition ( `+` )
    *   - Subtraction ( `-` )
    *   - Multiplication ( `*` )
    *   - Floor division ( `//` )
    *   - Exponentiation ( `**` )
    *
    * The usual precedence rules apply: exponentiation binds tightest and is
    * right-associative, then come multiplication and floor division, then
    * addition and subtraction, which are all left-associative.
    *
    * Example:
    * {{{
    * doAlgebra(List("+", "*", "-"), List(2L, 3L, 4L, 5L))
    * // 2 + 3 * 4 - 5
    * // => BigInt(9)
    * }}}
    *
    * @param operators the operators; there is at least one, and there is exactly
    *                  one fewer than there are operands
    * @param operands  the non-negative integer operands; there are at least two
    * @return the value of the expression, which can be arbitrarily large
    */
  def doAlgebra(operators: List[String], operands: List[Long]): BigInt = ???
}
