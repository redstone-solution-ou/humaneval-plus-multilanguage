def check(c: Int, a: Long, b: Long, expected: Long): Unit = {
  val result: Long = greatestCommonDivisor(a, b)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
