def check(c: Int, s: String, n: Long, expected: Long): Unit = {
  val result: Long = fruitDistribution(s, n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
