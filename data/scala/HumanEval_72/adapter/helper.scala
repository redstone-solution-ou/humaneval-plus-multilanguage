def check(c: Int, q: List[Long], w: Long, expected: Boolean): Unit = {
  val result = willItFly(q, w)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
