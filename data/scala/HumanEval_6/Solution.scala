object Solution {

  /** The input is a string that holds multiple groups of nested parentheses, separated by spaces.
    * For each group, returns the deepest level of nesting of its parentheses.
    *
    * E.g. `(()())` has a maximum of two levels of nesting, while `((()))` has three.
    *
    * {{{
    * >>> parseNestedParens("(()()) ((())) () ((())()())")
    * List(2, 3, 1, 3)
    * }}}
    */
  def parseNestedParens(parenString: String): List[Long] =
    parenString.split(' ').toList.filter(_.nonEmpty).map(maxDepth)

  private def maxDepth(group: String): Long =
    group
      .scanLeft(0L) { (depth, ch) =>
        ch match {
          case '(' => depth + 1
          case ')' => depth - 1
          case _   => depth
        }
      }
      .max
}
