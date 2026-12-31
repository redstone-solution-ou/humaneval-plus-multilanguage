def check(c: Int, n: Long, expected: List[Long]): Unit = {
  val result = factorize(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
