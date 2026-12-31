def check(c: Int, n: Long, expected: (Long, Long)): Unit = {
  val result = evenOddPalindrome(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
