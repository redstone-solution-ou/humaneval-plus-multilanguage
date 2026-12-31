import scala.annotation.tailrec

object Solution {

  /** Changes the numerical base of the input number `x` to `base`.
    *
    * Base numbers are less than 10.
    *
    * {{{
    * >>> changeBase(8L, 3L)
    * "22"
    * >>> changeBase(8L, 2L)
    * "1000"
    * >>> changeBase(7L, 2L)
    * "111"
    * }}}
    *
    * @param x the non-negative number to convert
    * @param base the target base, from 2 to 9
    * @return the string representation of `x` after the conversion
    */
  def changeBase(x: Long, base: Long): String =
    toDigits(x, base, Nil).mkString

  @tailrec
  private def toDigits(n: Long, base: Long, acc: List[Long]): List[Long] =
    if (n < base) n :: acc
    else toDigits(n / base, base, (n % base) :: acc)
}
