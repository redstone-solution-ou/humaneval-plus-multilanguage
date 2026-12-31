def check(c: Int, number: Double, expected: Double): Unit = {
  val result = truncateNumber(number)
  val ok = result == expected ||
    math.abs(result - expected) <= 1e-6 + 1e-7 * math.abs(expected)
  if (!ok)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
