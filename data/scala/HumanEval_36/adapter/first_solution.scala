object Solution {

  /** Returns the number of times the digit 7 appears in the non-negative integers
    * less than `n` which are divisible by 11 or 13.
    *
    * {{{
    * >>> fizzBuzz(50L)
    * 0L
    * >>> fizzBuzz(78L)
    * 2L
    * >>> fizzBuzz(79L)
    * 3L
    * }}}
    */
  def fizzBuzz(n: Long): Long = {
    var total = 0L
    var i = 0L
    while (i < n) {
      if (i % 11 == 0 || i % 13 == 0) total += countSevens(i)
      i += 1
    }
    total
  }

  private def countSevens(value: Long): Long = {
    var rest = value
    var count = 0L
    while (rest > 0) {
      if (rest % 10 == 7) count += 1
      rest /= 10
    }
    count
  }
}
