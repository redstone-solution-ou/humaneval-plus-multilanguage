def check(c: Int, a: Long, expected: Boolean): Unit = {
  val result = isMultiplyPrime(a)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
