def close(result: Double, expected: Double): Boolean =
  math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected)

def check(c: Int, xs: List[Double], expected: List[Double]): Unit = {
  val result = derivative(xs)
  val ok = result.length == expected.length &&
    result.zip(expected).forall { case (r, e) => close(r, e) }
  if (!ok) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
