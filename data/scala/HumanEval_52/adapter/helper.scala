def check(c: Int, numbers: List[Double], threshold: Double, expected: Boolean): Unit = {
  val result = belowThreshold(numbers, threshold)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
