object Solution {

  /** Returns a list of size `n` in which the element for position `i` is the
    * factorial of `i` if `i` is even, or the sum of the numbers from 1 to `i`
    * otherwise.
    *
    * Positions `i` start from 1. The factorial of `i` is the product of the
    * numbers from 1 to `i` (1 * 2 * ... * i).
    *
    * Example:
    * {{{
    * f(5) == List(1, 2, 6, 24, 15)
    * }}}
    */
  def f(n: Int): List[BigInt] = {
    val factorials = (1 to n).scanLeft(BigInt(1))((acc, i) => acc * i)
    (1 to n).map { i =>
      if (i % 2 == 0) factorials(i)
      else BigInt(i) * (i + 1) / 2
    }.toList
  }
}
