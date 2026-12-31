def check(c: Int, arr: List[BigInt], expected: Long): Unit = {
  val result = countNums(arr)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
