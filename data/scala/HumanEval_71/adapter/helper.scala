def check(c: Int, sideA: Double, sideB: Double, sideC: Double, expected: Double): Unit = {
  val result = triangleArea(sideA, sideB, sideC)
  val tolerance = 1e-06 + 1e-7 * math.abs(expected)
  if (!(math.abs(result - expected) <= tolerance))
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
