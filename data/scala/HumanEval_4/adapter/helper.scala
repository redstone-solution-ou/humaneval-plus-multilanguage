def check(c: Int, numbers: List[Double], expected: Double): Unit = {
  val result = meanAbsoluteDeviation(numbers)
  val ok = result == expected ||
    math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
  if (!ok)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
