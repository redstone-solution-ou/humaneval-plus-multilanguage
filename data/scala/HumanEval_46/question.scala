object Solution {

  /** The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
    *
    *  - fib4(0) = 0
    *  - fib4(1) = 0
    *  - fib4(2) = 2
    *  - fib4(3) = 0
    *  - fib4(n) = fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
    *
    * Computes the `n`-th element of the Fib4 number sequence efficiently. Do not use recursion.
    *
    * {{{
    * >>> fib4(5L)
    * 4
    * >>> fib4(6L)
    * 8
    * >>> fib4(7L)
    * 14
    * }}}
    *
    * @param n the index of the element, `n >= 0`
    * @return the `n`-th element of the sequence, as a `BigInt` because the elements grow quickly
    */
  def fib4(n: Long): BigInt = ???
}
