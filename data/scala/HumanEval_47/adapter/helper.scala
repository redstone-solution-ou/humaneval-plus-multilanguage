def check(c: Int, xs: List[Double], expected: Double): Unit = {
  val result = median(xs)
  val tolerance = 1e-06 + 1e-7 * math.abs(expected)
  if (!(math.abs(result - expected) <= tolerance)) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
