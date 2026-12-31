object Solution {

  private val One = BigInt(1)

  private def isOdd(x: BigInt): Boolean = x.testBit(0)

  private def nextTerm(x: BigInt): BigInt =
    if (isOdd(x)) x * 3 + 1 else x / 2

  /** Returns the odd numbers in the Collatz sequence of a positive integer `n`,
    * sorted in increasing order.
    *
    * The Collatz conjecture is a conjecture in mathematics that concerns a
    * sequence defined as follows: start with any positive integer `n`. Then each
    * term is obtained from the previous term as follows: if the previous term is
    * even, the next term is one half of the previous term. If the previous term
    * is odd, the next term is 3 times the previous term plus 1. The conjecture is
    * that no matter what value of `n`, the sequence will always reach 1.
    *
    * Note:
    *   1. The Collatz sequence of 1 is `List(1)`.
    *   1. The returned list is sorted in increasing order.
    *
    * For example:
    * {{{
    * // The Collatz sequence for 5 is 5, 16, 8, 4, 2, 1,
    * // so the odd numbers are only 1 and 5.
    * getOddCollatz(5) // List(1, 5)
    * }}}
    *
    * @param n
    *   the positive integer that starts the sequence
    * @return
    *   the odd terms of the sequence, in increasing order
    */
  def getOddCollatz(n: BigInt): List[BigInt] = {
    val oddTermsAboveOne = Iterator
      .iterate(n)(nextTerm)
      .takeWhile(_ != One)
      .filter(isOdd)
      .toList
    (One :: oddTermsAboveOne).sorted
  }
}
