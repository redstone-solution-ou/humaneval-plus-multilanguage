object Solution {

  /** Performs a binary XOR on two strings of equal length, `a` and `b`, that
    * consist only of the characters '1' and '0', and returns the result as a
    * string of the same form.
    *
    * {{{
    * >>> stringXor("010", "110")
    * "100"
    * }}}
    */
  def stringXor(a: String, b: String): String =
    a.zip(b).map { case (x, y) => if (x == y) '0' else '1' }.mkString
}
