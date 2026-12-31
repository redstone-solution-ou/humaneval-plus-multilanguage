import scala.annotation.tailrec

object Solution {

  /** Checks whether a number `x` is a simple power of `n`.
    *
    * `x` is a simple power of `n` if `n` raised to some non-negative integer
    * exponent equals `x`.
    *
    * For example:
    * {{{
    * isSimplePower(1, 4) // true
    * isSimplePower(2, 2) // true
    * isSimplePower(8, 2) // true
    * isSimplePower(3, 2) // false
    * isSimplePower(3, 1) // false
    * isSimplePower(5, 3) // false
    * }}}
    */
  def isSimplePower(x: BigInt, n: BigInt): Boolean =
    if (x == BigInt(1)) true
    else if (n.abs <= BigInt(1)) x == n
    else reaches(x, n, n)

  /** Multiplies `power` by `n` until its magnitude reaches that of `x`. */
  @tailrec
  private def reaches(x: BigInt, n: BigInt, power: BigInt): Boolean =
    if (power.abs >= x.abs) power == x
    else reaches(x, n, power * n)
}
