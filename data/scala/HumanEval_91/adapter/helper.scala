def check(c: Int, s: String, expected: Long): Unit = {
  val result: Long = isBored(s)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
