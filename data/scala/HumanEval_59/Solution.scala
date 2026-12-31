import scala.annotation.tailrec

object Solution {

  /** Returns the largest prime factor of `n`.
    *
    * Assumes that `n > 1` and that `n` is not a prime.
    *
    * {{{
    * largestPrimeFactor(13195L) // 29L
    * largestPrimeFactor(2048L)  // 2L
    * }}}
    */
  def largestPrimeFactor(n: Long): Long =
    reduce(n, 2L)

  /** Divides out factors in increasing order; `rest` has no prime factor below `factor`. */
  @tailrec
  private def reduce(rest: Long, factor: Long): Long =
    if (factor > rest / factor) rest
    else if (rest % factor == 0L) reduce(rest / factor, factor)
    else reduce(rest, factor + 1L)
}
