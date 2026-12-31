object Solution {

  /** Returns `true` if the given number is prime, and `false` otherwise.
    *
    * {{{
    * >>> isPrime(6L)
    * false
    * >>> isPrime(101L)
    * true
    * >>> isPrime(11L)
    * true
    * >>> isPrime(13441L)
    * true
    * >>> isPrime(61L)
    * true
    * >>> isPrime(4L)
    * false
    * >>> isPrime(1L)
    * false
    * }}}
    */
  def isPrime(n: Long): Boolean =
    if (n < 2L) false
    else if (n < 4L) true
    else if (n % 2L == 0L) false
    else hasNoOddDivisorFrom(n, 3L)

  /** Checks that no odd number from `d` up to the square root of `n` divides `n`. */
  @scala.annotation.tailrec
  private def hasNoOddDivisorFrom(n: Long, d: Long): Boolean =
    if (d > n / d) true
    else if (n % d == 0L) false
    else hasNoOddDivisorFrom(n, d + 2L)
}
