def check(c: Int, n: Long, expected: Boolean): Unit = {
  val result = isEqualToSumEven(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
