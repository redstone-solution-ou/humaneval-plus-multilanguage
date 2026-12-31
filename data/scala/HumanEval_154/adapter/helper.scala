def check(c: Int, a: String, b: String, expected: Boolean): Unit = {
  val result = cycpatternCheck(a, b)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
