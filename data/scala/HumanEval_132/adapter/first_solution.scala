object Solution {

  /** Takes a string that contains only square brackets.
    *
    * Returns `true` if and only if there is a valid subsequence of brackets
    * in which at least one bracket is nested.
    *
    * {{{
    * isNested("[[]]")           // true
    * isNested("[]]]]]]][[[[[]") // false
    * isNested("[][]")           // false
    * isNested("[]")             // false
    * isNested("[[][]]")         // true
    * isNested("[[]][[")         // true
    * }}}
    */
  def isNested(string: String): Boolean = {
    // A nested valid subsequence exists exactly when "[[]]" is a subsequence.
    val pattern = "[[]]"
    val matched = string.foldLeft(0) { (i, ch) =>
      if (i < pattern.length && ch == pattern.charAt(i)) i + 1 else i
    }
    matched == pattern.length
  }
}
