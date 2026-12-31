object Solution {

  private def isPalindrome(k: Long): Boolean = {
    val s = k.toString
    s == s.reverse
  }

  /** Given a positive integer `n`, returns a tuple with the number of even and odd
    * integer palindromes that fall within the range from 1 to `n`, inclusive.
    *
    * Example 1:
    *
    * {{{
    * evenOddPalindrome(3L) // (1L, 2L)
    * }}}
    *
    * The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.
    *
    * Example 2:
    *
    * {{{
    * evenOddPalindrome(12L) // (4L, 6L)
    * }}}
    *
    * The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even,
    * and six of them are odd.
    *
    * @param n the inclusive upper bound of the range, with 1 <= n <= 1000
    * @return the number of even and the number of odd integer palindromes, in this order
    */
  def evenOddPalindrome(n: Long): (Long, Long) = {
    var even = 0L
    var odd = 0L
    var k = 1L
    while (k <= n) {
      if (isPalindrome(k)) {
        if (k % 2 == 0) even += 1
        else odd += 1
      }
      k += 1
    }
    (even, odd)
  }
}
