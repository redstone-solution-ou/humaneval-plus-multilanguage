def check(c: Int, value: String, expected: BigInt): Unit = {
  val result: BigInt = closestInteger(value)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
