object Solution {

  /** Finds the largest number that divides `n` evenly and is smaller than `n`.
    *
    * {{{
    * >>> largestDivisor(15L)
    * 5L
    * }}}
    */
  def largestDivisor(n: Long): Long =
    n / smallestFactor(n)

  /** The smallest factor of `n` that is greater than 1, which is `n` itself when `n` is prime. */
  private def smallestFactor(n: Long): Long = {
    @annotation.tailrec
    def loop(d: Long): Long =
      if (d > n / d) n
      else if (n % d == 0) d
      else loop(d + 1)

    loop(2L)
  }
}
