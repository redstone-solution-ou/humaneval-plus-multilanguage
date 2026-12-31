def check(c: Int, text: String, expected: Boolean): Unit = {
  val result = isPalindrome(text)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
