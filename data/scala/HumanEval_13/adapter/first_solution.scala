import scala.annotation.tailrec

object Solution {

  /** Returns the greatest common divisor of two integers `a` and `b`.
    *
    * {{{
    * >>> greatestCommonDivisor(3L, 5L)
    * 1L
    * >>> greatestCommonDivisor(25L, 15L)
    * 5L
    * }}}
    */
  def greatestCommonDivisor(a: Long, b: Long): Long = {
    @tailrec
    def loop(x: Long, y: Long): Long =
      if (y == 0L) x else loop(y, x % y)

    math.abs(loop(a, b))
  }
}
