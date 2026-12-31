object Solution {

  private def isPrime(k: Long): Boolean =
    k >= 2 && BigInt(k).isProbablePrime(50)

  /** Returns the `n`-th number (counting from 1) that is both a Fibonacci number and prime.
    *
    * {{{
    * primeFib(1) // 2
    * primeFib(2) // 3
    * primeFib(3) // 5
    * primeFib(4) // 13
    * primeFib(5) // 89
    * }}}
    */
  def primeFib(n: Long): Long =
    Iterator
      .iterate((1L, 2L)) { case (a, b) => (b, a + b) }
      .map(_._1)
      .filter(isPrime)
      .drop((n - 1).toInt)
      .next()
}
