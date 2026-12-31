import scala.annotation.tailrec

object Solution {

  /** Returns the `n`-th Fibonacci number.
    *
    * {{{
    * scala> fib(10)
    * 55
    *
    * scala> fib(1)
    * 1
    *
    * scala> fib(8)
    * 21
    * }}}
    */
  def fib(n: Long): Long = {
    @tailrec
    def loop(remaining: Long, current: Long, next: Long): Long =
      if (remaining <= 0L) current
      else loop(remaining - 1L, next, current + next)

    loop(n, 0L, 1L)
  }
}
