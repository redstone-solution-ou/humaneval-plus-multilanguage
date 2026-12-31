object Solution {

  /** Checks whether a string of brackets is balanced.
    *
    * `brackets` is a string of '(' and ')'. Returns `true` if every opening
    * bracket has a corresponding closing bracket.
    *
    * {{{
    * correctBracketing("(")      // false
    * correctBracketing("()")     // true
    * correctBracketing("(()())") // true
    * correctBracketing(")(()")   // false
    * }}}
    */
  def correctBracketing(brackets: String): Boolean = {
    // Running depth after each character; it must never go below zero.
    val depths = brackets.iterator.scanLeft(0) { (depth, c) =>
      c match {
        case '(' => depth + 1
        case ')' => depth - 1
        case _   => depth
      }
    }.toVector
    depths.forall(_ >= 0) && depths.last == 0
  }
}
