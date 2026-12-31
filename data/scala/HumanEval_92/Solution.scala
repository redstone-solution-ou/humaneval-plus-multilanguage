object Solution {

  /** Takes 3 numbers, each of which is either an integer (`Long`) or a floating-point number (`Double`).
    *
    * Returns `true` if one of the numbers is equal to the sum of the other two, and all numbers are integers.
    * Returns `false` in any other case.
    *
    * A `Double` never counts as an integer, even when its value is whole (such as `3.0`).
    * The sums are exact mathematical sums: they must not wrap around on `Long` overflow.
    *
    * Examples:
    * {{{
    * anyInt(5L, 2L, 7L)      // true
    * anyInt(3L, 2L, 2L)      // false
    * anyInt(3L, -2L, 1L)     // true
    * anyInt(3.6, -2.2, 2L)   // false
    * }}}
    */
  def anyInt(x: Long | Double, y: Long | Double, z: Long | Double): Boolean =
    (x, y, z) match {
      case (a: Long, b: Long, c: Long) => oneIsSumOfOthers(BigInt(a), BigInt(b), BigInt(c))
      case _                           => false
    }

  private def oneIsSumOfOthers(a: BigInt, b: BigInt, c: BigInt): Boolean =
    a + b == c || a + c == b || b + c == a
}
