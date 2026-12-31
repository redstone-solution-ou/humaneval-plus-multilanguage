object Solution {

  /** Returns a string containing the space-delimited numbers from 0 to `n`, inclusive.
    *
    * {{{
    * scala> stringSequence(0L)
    * "0"
    * scala> stringSequence(5L)
    * "0 1 2 3 4 5"
    * }}}
    */
  def stringSequence(n: Long): String =
    (0L to n).mkString(" ")
}
