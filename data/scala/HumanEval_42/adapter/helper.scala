def same(result: Any, expected: Any): Boolean =
  (result, expected) match {
    case (r: Double, e: Double) =>
      r == e || math.abs(r - e) <= 1e-06 + 1e-7 * math.abs(e)
    case (r, e) => r == e
  }

def check[T](c: Int, l: List[T], expected: List[T])(using num: Numeric[T]): Unit = {
  val result = incrList(l)
  val ok = result.length == expected.length &&
    result.zip(expected).forall { case (r, e) => same(r, e) }
  if (!ok) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
