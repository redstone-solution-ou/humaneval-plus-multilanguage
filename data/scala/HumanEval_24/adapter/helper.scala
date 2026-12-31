def check(c: Int, n: Long, expected: Long): Unit = {
  val result = largestDivisor(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
