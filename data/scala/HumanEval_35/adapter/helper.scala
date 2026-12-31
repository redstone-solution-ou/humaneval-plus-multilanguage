def check(c: Int, l: List[Double], expected: Double): Unit = {
  val result = maxElement(l)
  val close = math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)
  if (!close) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
