object Solution {

  /** Returns the value of `x` if `n` is a prime number, and the value of `y` otherwise.
    *
    * Examples:
    * {{{
    * xOrY(7L, 34L, 12L) == 34L
    * xOrY(15L, 8L, 5L) == 5L
    * }}}
    */
  def xOrY(n: Long, x: Long, y: Long): Long =
    if (isPrime(n)) x else y

  private def isPrime(n: Long): Boolean =
    if (n < 2L) false
    else if (n < 4L) true
    else if (n % 2L == 0L) false
    else Iterator.iterate(3L)(_ + 2L).takeWhile(d => d <= n / d).forall(d => n % d != 0L)
}
