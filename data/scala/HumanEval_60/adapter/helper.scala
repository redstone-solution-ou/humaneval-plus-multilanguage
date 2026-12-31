def check(c: Int, n: Long, expected: Long): Unit = {
  val result = sumToN(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
