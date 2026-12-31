object Solution {

  /** Evaluates whether the given number `n` can be written as the sum of
    * exactly 4 positive even numbers.
    *
    * {{{
    * isEqualToSumEven(4L) == false
    * isEqualToSumEven(6L) == false
    * isEqualToSumEven(8L) == true
    * }}}
    */
  def isEqualToSumEven(n: Long): Boolean =
    n >= 8 && n % 2 == 0
}
