def check(c: Int, n: Long, m: Long, expected: String | Long): Unit = {
  val result: String | Long = roundedAvg(n, m)
  val same = (result, expected) match {
    case (r: String, e: String) => r == e
    case (r: Long, e: Long)     => r == e
    case _                      => false
  }
  if (!same)
    throw new AssertionError(s"case $c: roundedAvg($n, $m) returned $result, expected $expected")
}
