def check(c: Int, lst: List[Long], expected: BigInt): Unit = {
  val result: BigInt = sumSquares(lst)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
