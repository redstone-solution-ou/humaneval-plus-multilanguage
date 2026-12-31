def check(c: Int, n: BigInt, expected: BigInt): Unit = {
  val result = digits(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
