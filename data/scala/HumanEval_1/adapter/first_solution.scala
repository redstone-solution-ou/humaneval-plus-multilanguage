object Solution {

  /** The input to this method is a string containing multiple groups of nested parentheses.
    * Your goal is to separate those groups into separate strings and return the list of those.
    *
    * Separate groups are balanced (each open brace is properly closed) and not nested within
    * each other. Ignore any spaces in the input string.
    *
    * {{{
    * scala> separateParenGroups("( ) (( )) (( )( ))")
    * val res0: List[String] = List("()", "(())", "(()())")
    * }}}
    */
  def separateParenGroups(parenString: String): List[String] = {
    val groups = List.newBuilder[String]
    val current = new StringBuilder
    var depth = 0
    for (ch <- parenString) {
      if (ch == '(') {
        depth += 1
        current.append(ch)
      } else if (ch == ')') {
        depth -= 1
        current.append(ch)
        if (depth == 0) {
          groups += current.toString
          current.clear()
        }
      }
    }
    groups.result()
  }
}
