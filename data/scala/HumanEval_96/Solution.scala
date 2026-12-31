object Solution {

  /** Returns all the prime numbers that are strictly less than `n`, in ascending order.
    *
    * @param n a non-negative integer, the exclusive upper bound
    * @return the list of the primes less than `n`, empty if there are none
    *
    * @example
    * {{{
    * countUpTo(5)  // List(2, 3)
    * countUpTo(11) // List(2, 3, 5, 7)
    * countUpTo(0)  // List()
    * countUpTo(20) // List(2, 3, 5, 7, 11, 13, 17, 19)
    * countUpTo(1)  // List()
    * countUpTo(18) // List(2, 3, 5, 7, 11, 13, 17)
    * }}}
    */
  def countUpTo(n: Long): List[Long] =
    Iterator.iterate(2L)(_ + 1L).takeWhile(_ < n).filter(isPrime).toList

  private def isPrime(k: Long): Boolean =
    k >= 2L && Iterator.iterate(2L)(_ + 1L).takeWhile(d => d <= k / d).forall(d => k % d != 0L)
}
