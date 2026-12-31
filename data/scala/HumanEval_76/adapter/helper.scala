def check(c: Int, x: BigInt, n: BigInt, expected: Boolean): Unit = {
  val result = isSimplePower(x, n)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
