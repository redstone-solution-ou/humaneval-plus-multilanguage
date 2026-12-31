def check(c: Int, brackets: String, expected: Boolean): Unit = {
  val result = correctBracketing(brackets)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
