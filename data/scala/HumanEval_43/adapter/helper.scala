def check(c: Int, numbers: List[Long], expected: Boolean): Unit = {
  val result = pairsSumToZero(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
