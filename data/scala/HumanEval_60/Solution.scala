object Solution {

  /** Returns the sum of the integers from 1 to `n`, inclusive.
    *
    * {{{
    * sumToN(30L)  // 465L
    * sumToN(100L) // 5050L
    * sumToN(5L)   // 15L
    * sumToN(10L)  // 55L
    * sumToN(1L)   // 1L
    * }}}
    */
  def sumToN(n: Long): Long =
    if (n <= 0L) 0L
    else if (n % 2L == 0L) (n / 2L) * (n + 1L)
    else n * ((n + 1L) / 2L)
}
