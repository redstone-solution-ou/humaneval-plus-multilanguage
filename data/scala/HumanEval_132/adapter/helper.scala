def check(c: Int, string: String, expected: Boolean): Unit = {
  val result = isNested(string)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
