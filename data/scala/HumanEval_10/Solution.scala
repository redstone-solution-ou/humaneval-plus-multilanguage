object Solution {

  /** Tests if the given string is a palindrome. */
  def isPalindrome(string: String): Boolean =
    string == new java.lang.StringBuilder(string).reverse().toString

  /** Finds the shortest palindrome that begins with the supplied string.
    *
    * The idea of the algorithm is simple:
    *   - Find the longest suffix of the supplied string that is a palindrome.
    *   - Append to the end of the string the reverse of the prefix that comes before the palindromic suffix.
    *
    * {{{
    * makePalindrome("")     // ""
    * makePalindrome("cat")  // "catac"
    * makePalindrome("cata") // "catac"
    * }}}
    */
  def makePalindrome(string: String): String =
    val suffixStart = (0 to string.length).find(i => isPalindrome(string.substring(i))).getOrElse(string.length)
    val prefix = string.substring(0, suffixStart)
    string + new java.lang.StringBuilder(prefix).reverse().toString
}
