import scala.annotation.tailrec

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
  def doAlgebra(operators: List[String], operands: List[Long]): BigInt = {
    val values = operands.map(BigInt(_))
    val (first, rest) = term(values.head, operators.zip(values.tail))
    sum(first, rest)
  }

  /** The operators that are still to be applied, each with its right operand. */
  private type Rest = List[(String, BigInt)]

  @tailrec
  private def sum(acc: BigInt, rest: Rest): BigInt = rest match {
    case Nil => acc
    case (op, value) :: tail =>
      val (right, remaining) = term(value, tail)
      op match {
        case "+" => sum(acc + right, remaining)
        case "-" => sum(acc - right, remaining)
        case _   => throw new IllegalArgumentException(s"unknown operator: $op")
      }
  }

  private def term(value: BigInt, rest: Rest): (BigInt, Rest) = {
    // Factors are never negative, so truncated division is floor division.
    @tailrec
    def loop(acc: BigInt, rest: Rest): (BigInt, Rest) = rest match {
      case ("*", next) :: tail =>
        val (right, remaining) = factor(next, tail)
        loop(acc * right, remaining)
      case ("//", next) :: tail =>
        val (right, remaining) = factor(next, tail)
        loop(acc / right, remaining)
      case _ => (acc, rest)
    }
    val (first, remaining) = factor(value, rest)
    loop(first, remaining)
  }

  private def factor(base: BigInt, rest: Rest): (BigInt, Rest) = rest match {
    case ("**", next) :: tail =>
      val (exponent, remaining) = factor(next, tail)
      (power(base, exponent), remaining)
    case _ => (base, rest)
  }

  private def power(base: BigInt, exponent: BigInt): BigInt =
    if (exponent == BigInt(0)) BigInt(1)
    else if (base == BigInt(0) || base == BigInt(1)) base // the exponent may exceed Int
    else base.pow(exponent.bigInteger.intValueExact)
}
