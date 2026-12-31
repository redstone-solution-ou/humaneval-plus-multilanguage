def check(c: Int, n: Long, x: Long, y: Long, expected: Long): Unit = {
  val result: Long = xOrY(n, x, y)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
