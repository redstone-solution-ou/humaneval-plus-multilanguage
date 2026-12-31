import scala.math.Ordering.Double.TotalOrdering

def same(a: Any, b: Any): Boolean = (a, b) match {
  case (x: Double, y: Double) =>
    x == y || math.abs(x - y) <= 1e-06 + 1e-7 * math.abs(y)
  case _ => a == b
}

def check[T: Ordering](c: Int, l: List[T], expected: List[T]): Unit = {
  val result = unique(l)
  val ok = result.length == expected.length &&
    result.zip(expected).forall { case (a, b) => same(a, b) }
  if (!ok) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
