object Solution {

  /** Checks if the given string is a palindrome.
    *
    * {{{
    * >>> isPalindrome("")
    * true
    * >>> isPalindrome("aba")
    * true
    * >>> isPalindrome("aaaaa")
    * true
    * >>> isPalindrome("zbcd")
    * false
    * }}}
    */
  def isPalindrome(text: String): Boolean = {
    val codePoints = text.codePoints().toArray
    val n = codePoints.length
    (0 until n / 2).forall(i => codePoints(i) == codePoints(n - 1 - i))
  }
}
