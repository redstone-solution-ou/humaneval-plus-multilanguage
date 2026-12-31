def check(c: Int, num: BigInt, expected: (Long, Long)): Unit = {
  val result = evenOddCount(num)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
