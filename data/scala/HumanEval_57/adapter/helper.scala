def check(c: Int, xs: List[Long], expected: Boolean): Unit = {
  val result = monotonic(xs)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
