object Solution {

  /** Given a positive integer `n`, consider the integer sequence `a` of length `n`
    * where, for each `i` (1 ≤ i ≤ n), the value of `a(i)` is `i * i - i + 1`
    * (positions are counted from 1).
    *
    * Returns the number of triples `(a(i), a(j), a(k))` with `i < j < k` such that
    * `a(i) + a(j) + a(k)` is a multiple of 3.
    *
    * Example:
    * {{{
    * getMaxTriples(5L) // 1L
    * // a = 1, 3, 7, 13, 21
    * // The only valid triple is (1, 7, 13).
    * }}}
    *
    * @param n the length of the sequence, a positive integer
    * @return the number of valid triples
    */
  def getMaxTriples(n: Long): Long = {
    // a(i) mod 3 is 0 when i mod 3 == 2, and 1 otherwise, so a valid triple
    // takes all of its elements from the same residue class.
    val zeros = (n + 1) / 3
    val ones = n - zeros
    chooseThree(zeros) + chooseThree(ones)
  }

  private def chooseThree(k: Long): Long =
    k * (k - 1) * (k - 2) / 6
}
