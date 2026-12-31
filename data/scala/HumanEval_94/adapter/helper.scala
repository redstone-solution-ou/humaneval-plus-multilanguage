def check(c: Int, numbers: List[Long], expected: Long): Unit = {
  val result = largestPrimeDigitSum(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
