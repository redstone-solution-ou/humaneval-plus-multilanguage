def check(c: Int, n: Long, expected: BigInt): Unit = {
  val result: BigInt = specialFactorial(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
