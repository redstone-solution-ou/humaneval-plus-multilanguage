object Solution {

  /** Returns the product of the unit digits of two integers.
    *
    * The unit digit of a negative number is the last digit of its absolute
    * value: the unit digit of `-15` is `5`. The input is always valid.
    *
    * Examples:
    * {{{
    * multiply(148L, 412L)   // 16L
    * multiply(19L, 28L)     // 72L
    * multiply(2020L, 1851L) // 0L
    * multiply(14L, -15L)    // 20L
    * }}}
    */
  def multiply(a: Long, b: Long): Long =
    unitDigit(a) * unitDigit(b)

  private def unitDigit(n: Long): Long = math.abs(n % 10)
}
