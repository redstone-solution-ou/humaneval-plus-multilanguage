def close(result: Double, expected: Double): Boolean =
  result == expected ||
    (!expected.isInfinite && math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected))

def check(c: Int, numbers: List[Double], expected: (Double, Double)): Unit = {
  val result = findClosestElements(numbers)
  if (!(close(result._1, expected._1) && close(result._2, expected._2)))
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
