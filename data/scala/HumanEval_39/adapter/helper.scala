def check(c: Int, n: Long, expected: Long): Unit = {
  val result: Long = primeFib(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
