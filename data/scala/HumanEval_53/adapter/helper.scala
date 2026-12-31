def check(c: Int, x: BigInt, y: BigInt, expected: BigInt): Unit = {
  val result: BigInt = add(x, y)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
