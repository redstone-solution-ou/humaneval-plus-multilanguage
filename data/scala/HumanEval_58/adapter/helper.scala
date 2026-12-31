def check(c: Int, l1: List[Long], l2: List[Long], expected: List[Long]): Unit = {
  val result = common(l1, l2)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
