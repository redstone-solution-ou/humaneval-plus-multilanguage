object Solution {

  /** You are given a list of two strings, both of which consist only of open
    * parentheses `'('` and close parentheses `')'`.
    *
    * Your job is to check whether it is possible to concatenate the two strings
    * in some order so that the resulting string is good.
    *
    * A string is considered to be good if and only if all of its parentheses
    * are balanced. For example, the string `"(())()"` is good, while the string
    * `"())"` is not.
    *
    * Examples:
    * {{{
    * matchParens(List("()(", ")")) == "Yes"
    * matchParens(List(")", ")")) == "No"
    * }}}
    *
    * @param strings
    *   the two strings of parentheses
    * @return
    *   `"Yes"` if there is a way to make a good string, `"No"` otherwise
    */
  def matchParens(strings: List[String]): String =
    if (isGood(strings.mkString) || isGood(strings.reverse.mkString)) "Yes"
    else "No"

  private def isGood(s: String): Boolean = {
    val depths = s.scanLeft(0)((depth, ch) => if (ch == '(') depth + 1 else depth - 1)
    depths.forall(_ >= 0) && depths.last == 0
  }
}
