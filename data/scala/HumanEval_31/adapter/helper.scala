def check(c: Int, n: Long, expected: Boolean): Unit = {
  val result: Boolean = isPrime(n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
