object Solution {

  /** Takes a string that contains only square brackets.
    *
    * Returns `true` if and only if there is a valid subsequence of brackets
    * in which at least one bracket is nested.
    *
    * The subsequence need not be contiguous: brackets of the string can be left
    * out, and the result is `true` when the remaining ones can form `"[[]]"`.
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
  def isNested(string: String): Boolean =
{
    // The shortest nested sequence is "[[]]": look for the second opening bracket,
    // then for two closing brackets after it.
    val first = string.indexOf('[')
    val second = if (first < 0) -1 else string.indexOf('[', first + 1)
    second >= 0 && string.substring(second + 1).count(_ == ']') >= 2
  }
}
