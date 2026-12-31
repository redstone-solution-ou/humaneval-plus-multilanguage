def isClose(result: Double, expected: Double): Boolean =
  result == expected || math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)

def check(c: Int, numbers: List[Double], expected: List[Double]): Unit = {
  val result = getPositive(numbers)
  val ok = result.length == expected.length &&
    result.zip(expected).forall { case (r, e) => isClose(r, e) }
  if (!ok) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
