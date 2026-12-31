def check(c: Int, string: String, expected: String): Unit = {
  val result = makePalindrome(string)
  if (result != expected) {
    throw new AssertionError(s"case $c: got \"\"\"$result\"\"\", expected \"\"\"$expected\"\"\"")
  }
}
