object Solution {

  /** Everyone knows the Fibonacci sequence: mathematicians have studied it deeply
    * in the last couple of centuries. However, what people don't know is the
    * Tribonacci sequence, which is defined by the recurrence:
    *
    *  - tri(1) = 3
    *  - tri(n) = 1 + n / 2, if n is even
    *  - tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd
    *
    * For example:
    * {{{
    * tri(2) = 1 + (2 / 2) = 2
    * tri(4) = 3
    * tri(3) = tri(2) + tri(1) + tri(4)
    *        = 2 + 3 + 3 = 8
    * }}}
    *
    * Given a non-negative integer `n`, return a list of the first `n + 1` numbers
    * of the Tribonacci sequence, that is, the numbers at the indices 0 to `n`.
    *
    * Examples:
    * {{{
    * tri(3L) // List(1.0, 3.0, 2.0, 8.0)
    * }}}
    */
  def tri(n: Long): List[Double] = {
    val size = n.toInt + 1
    val values = new Array[Double](size)
    for (i <- 0 until size) {
      values(i) =
        if (i == 1) 3.0
        else if (i % 2 == 0) evenTerm(i)
        else values(i - 1) + values(i - 2) + evenTerm(i + 1)
    }
    values.toList
  }

  /** The number at the even index `i`. */
  private def evenTerm(i: Int): Double = 1.0 + i / 2.0
}
