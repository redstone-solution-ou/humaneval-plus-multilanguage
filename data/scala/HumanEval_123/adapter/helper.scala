def check(c: Int, n: BigInt, expected: List[BigInt]): Unit = {
  val result = getOddCollatz(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
