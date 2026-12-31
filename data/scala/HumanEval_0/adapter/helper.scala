def check(c: Int, numbers: List[Double], threshold: Double, expected: Boolean): Unit = {
  val result = hasCloseElements(numbers, threshold)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
