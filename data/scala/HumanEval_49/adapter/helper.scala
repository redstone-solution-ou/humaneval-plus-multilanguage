def check(c: Int, n: Long, p: Long, expected: Long): Unit = {
  val result: Long = modp(n, p)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
