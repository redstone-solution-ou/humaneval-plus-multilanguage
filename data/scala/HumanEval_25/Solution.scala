object Solution {

  /** Returns the prime factors of the given integer, ordered from smallest to largest.
    *
    * Each factor is listed as many times as it appears in the factorization,
    * so the product of all the returned factors is equal to `n`.
    *
    * {{{
    * >>> factorize(8L)
    * List(2, 2, 2)
    * >>> factorize(25L)
    * List(5, 5)
    * >>> factorize(70L)
    * List(2, 5, 7)
    * }}}
    */
  def factorize(n: Long): List[Long] = {
    @scala.annotation.tailrec
    def loop(rest: Long, divisor: Long, acc: List[Long]): List[Long] =
      if (rest < 2L) acc.reverse
      else if (divisor > rest / divisor) (rest :: acc).reverse
      else if (rest % divisor == 0L) loop(rest / divisor, divisor, divisor :: acc)
      else loop(rest, divisor + 1L, acc)

    loop(n, 2L, Nil)
  }
}
