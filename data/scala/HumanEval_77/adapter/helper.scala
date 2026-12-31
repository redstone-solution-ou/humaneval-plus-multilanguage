def check(c: Int, a: BigInt, expected: Boolean): Unit = {
  val result: Boolean = isCube(a)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
