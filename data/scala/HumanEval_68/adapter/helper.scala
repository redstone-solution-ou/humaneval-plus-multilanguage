def check(c: Int, nodes: List[Long], expected: List[Long]): Unit = {
  val result = pluck(nodes)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
