def check(c: Int, numbers: List[Long], expected: (Option[Long], Option[Long])): Unit = {
  val result = largestSmallestIntegers(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
