object Solution {

  /** Checks whether a string of angle brackets is correctly balanced.
    *
    * @param brackets a string made up of `'<'` and `'>'` characters
    * @return `true` if every opening bracket has a corresponding closing bracket,
    *         `false` otherwise
    *
    * {{{
    * scala> correctBracketing("<")
    * false
    * scala> correctBracketing("<>")
    * true
    * scala> correctBracketing("<<><>>")
    * true
    * scala> correctBracketing("><<>")
    * false
    * }}}
    */
  def correctBracketing(brackets: String): Boolean = {
    @annotation.tailrec
    def loop(i: Int, depth: Int): Boolean =
      if (depth < 0) false
      else if (i == brackets.length) depth == 0
      else loop(i + 1, if (brackets.charAt(i) == '<') depth + 1 else depth - 1)

    loop(0, 0)
  }
}
