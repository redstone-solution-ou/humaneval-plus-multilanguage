def close(result: Double, expected: Double): Boolean =
  result == expected ||
    (result.isNaN && expected.isNaN) ||
    (!expected.isInfinite && math.abs(result - expected) <= 1e-06 + 1e-7 * math.abs(expected))

def check(c: Int, a: Double, h: Double, expected: Double): Unit = {
  val result = triangleArea(a, h)
  if (!close(result, expected))
    throw new AssertionError(s"case $c: triangleArea($a, $h) returned $result, expected $expected")
}
