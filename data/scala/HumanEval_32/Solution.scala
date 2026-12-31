object Solution {

  /** Evaluates the polynomial with coefficients `xs` at the point `x`.
    *
    * Returns xs(0) + xs(1) * x + xs(2) * x^2 + ... + xs(n) * x^n.
    */
  def poly(xs: List[Long], x: Double): Double =
    xs.zipWithIndex.map((coeff, i) => coeff * math.pow(x, i)).sum

  /** Finds a zero of a polynomial, that is, an `x` such that `poly(xs, x)` is 0.
    *
    * Only one zero is returned, even if there are many.
    * Moreover, `xs` always has an even number of coefficients and its last
    * coefficient is non-zero, as this guarantees a solution.
    *
    * {{{
    * // f(x) = 1 + 2x
    * scala> math.round(findZero(List(1L, 2L)) * 100) / 100.0
    * -0.5
    *
    * // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
    * scala> math.round(findZero(List(-6L, 11L, -6L, 1L)) * 100) / 100.0
    * 1.0
    * }}}
    *
    * @param xs the coefficients of the polynomial, from the lowest degree to the highest
    * @return a zero of the polynomial
    */
  def findZero(xs: List[Long]): Double = {
    // Sample points, from the smallest magnitude outwards: a zero of small
    // magnitude is the one that doubles resolve to within the tolerance.
    val inner = (0 to 64).map(_ / 64.0)
    val outer = for (k <- 0 until 64; j <- 1 to 8) yield math.pow(2.0, k) * (1 + j / 8.0)
    val magnitudes = (inner ++ outer).toVector
    val tolerance = 1e-4
    var best = 0.0
    var bestValue = math.abs(poly(xs, best))

    def consider(x: Double): Unit = {
      val v = math.abs(poly(xs, x))
      if (v < bestValue) { best = x; bestValue = v }
    }

    var i = 0
    while (bestValue > tolerance && i + 1 < magnitudes.length) {
      for (sign <- List(1.0, -1.0) if bestValue > tolerance) {
        val a = sign * magnitudes(i)
        val b = sign * magnitudes(i + 1)
        val fa = poly(xs, a)
        val fb = poly(xs, b)
        if (fa == 0.0) consider(a)
        else if (fb == 0.0) consider(b)
        else if ((fa > 0 && fb < 0) || (fa < 0 && fb > 0))
          consider(bisect(xs, math.min(a, b), math.max(a, b), closerToZero(xs, a, b)))
      }
      i += 1
    }
    best
  }

  private def sameSign(a: Double, b: Double): Boolean =
    (a > 0 && b > 0) || (a < 0 && b < 0)

  /** The point, `a` or `b`, where the polynomial has the smaller absolute value. */
  private def closerToZero(xs: List[Long], a: Double, b: Double): Double =
    if (math.abs(poly(xs, a)) <= math.abs(poly(xs, b))) a else b

  /** Bisects down to adjacent doubles, and returns the best point seen. */
  @scala.annotation.tailrec
  private def bisect(xs: List[Long], lo: Double, hi: Double, best: Double): Double = {
    val mid = (lo + hi) / 2
    if (poly(xs, best) == 0.0 || !(lo < mid && mid < hi)) best
    else {
      val newBest = closerToZero(xs, best, mid)
      if (sameSign(poly(xs, lo), poly(xs, mid))) bisect(xs, mid, hi, newBest)
      else bisect(xs, lo, mid, newBest)
    }
  }
}
