def check(c: Int, s: String, chars: String, expected: (String, Boolean)): Unit = {
  val result = reverseDelete(s, chars)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
