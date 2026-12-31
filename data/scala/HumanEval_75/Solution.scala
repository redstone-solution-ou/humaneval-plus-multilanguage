object Solution {

  /** Returns `true` if the given number is the product of exactly 3 prime numbers
    * (not necessarily distinct), and `false` otherwise.
    *
    * You may assume that `a` is less than 100. It may be zero or negative, in which
    * case the result is `false`.
    *
    * Example:
    * {{{
    * isMultiplyPrime(30L) == true // 30 = 2 * 3 * 5
    * }}}
    */
  def isMultiplyPrime(a: Long): Boolean =
    a > 1 && countPrimeFactors(a) == 3

  /** Counts the prime factors of `n` (with multiplicity), for `n` >= 1. */
  private def countPrimeFactors(n: Long): Int = {
    @annotation.tailrec
    def loop(rest: Long, divisor: Long, count: Int): Int =
      if (rest == 1) count
      else if (divisor > rest / divisor) count + 1
      else if (rest % divisor == 0) loop(rest / divisor, divisor, count + 1)
      else loop(rest, divisor + 1, count)

    loop(n, 2L, 0)
  }
}
