// The terms are added left to right, in doubles, as HumanEval+ does.
def evalSum(xs: List[Long], x: Double): Double =
  xs.zipWithIndex.foldLeft(0.0) { case (acc, (coeff, i)) => acc + coeff * math.pow(x, i) }

// A result x is a zero when the value at x is within 1e-4 of 0, or when a zero
// lies within d = 1e-6 * max(1, |x|) of x: the values at x - d and x + d have
// opposite signs, or one of them is 0.
def isZero(xs: List[Long], x: Double): Boolean = {
  if (x.isNaN || x.isInfinite) false
  else if (math.abs(evalSum(xs, x)) <= 1e-4) true
  else {
    val d = 1e-6 * math.max(1.0, math.abs(x))
    val lo = evalSum(xs, x - d)
    val hi = evalSum(xs, x + d)
    lo == 0.0 || hi == 0.0 || (lo < 0 && hi > 0) || (lo > 0 && hi < 0)
  }
}

def check(c: Int, xs: List[Long], expected: Double): Unit = {
  val result = findZero(xs)
  if (!isZero(xs, result)) {
    throw new AssertionError(
      s"case $c: got $result, where the value is ${evalSum(xs, result)}; expected a zero, for example $expected"
    )
  }
}
