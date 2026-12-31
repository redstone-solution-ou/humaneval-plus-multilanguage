object Solution {

  /** The FibFib number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
    *
    *  - `fibfib(0) == 0`
    *  - `fibfib(1) == 0`
    *  - `fibfib(2) == 1`
    *  - `fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)`
    *
    * Write a function to efficiently compute the `n`-th element of the FibFib number sequence.
    *
    * {{{
    * fibfib(1) // 0
    * fibfib(5) // 4
    * fibfib(8) // 24
    * }}}
    *
    * @param n the index of the element, `n >= 0`
    * @return the `n`-th element of the sequence
    */
  def fibfib(n: Long): BigInt = {
    @scala.annotation.tailrec
    def loop(i: Long, a: BigInt, b: BigInt, c: BigInt): BigInt =
      if (i <= 0L) a
      else loop(i - 1L, b, c, a + b + c)

    loop(n, BigInt(0), BigInt(0), BigInt(1))
  }
}
