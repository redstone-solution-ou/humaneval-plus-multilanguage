def show(value: Option[Real]): String = value match {
  case None => "None"
  case Some(n: BigInt) => s"Some(BigInt($n))"
  case Some(d: Double) => s"Some($d)"
  case Some(s: String) => "Some(\"" + s + "\")"
}

def same(result: Option[Real], expected: Option[Real]): Boolean = (result, expected) match {
  case (None, None) => true
  case (Some(r: BigInt), Some(e: BigInt)) => r == e
  case (Some(r: Double), Some(e: Double)) =>
    r == e || (r.isNaN && e.isNaN) ||
      (!e.isInfinite && math.abs(r - e) <= 1e-06 + 1e-7 * math.abs(e))
  case (Some(r: String), Some(e: String)) => r == e
  case _ => false
}

def check(c: Int, a: Real, b: Real, expected: Option[Real]): Unit = {
  val result = compareOne(a, b)
  if (!same(result, expected))
    throw new AssertionError(s"case $c: got ${show(result)}, expected ${show(expected)}")
}
