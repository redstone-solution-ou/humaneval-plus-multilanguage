object Solution {

  /** Returns the biggest even integer in the inclusive range [x, y], where
    * `x` and `y` are positive. If there is no such number, returns -1.
    *
    * {{{
    * chooseNum(12, 15) == 14
    * chooseNum(13, 12) == -1
    * }}}
    */
  def chooseNum(x: Long, y: Long): Long = {
    val candidate = if (y % 2 == 0) y else y - 1
    if (candidate >= x) candidate else -1L
  }
}
