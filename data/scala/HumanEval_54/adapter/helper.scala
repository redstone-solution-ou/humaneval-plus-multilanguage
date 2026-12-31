def check(c: Int, s0: String, s1: String, expected: Boolean): Unit = {
  val result = sameChars(s0, s1)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
