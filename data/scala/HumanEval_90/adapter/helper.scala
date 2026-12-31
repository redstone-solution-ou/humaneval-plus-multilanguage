def check(c: Int, lst: List[Long], expected: Option[Long]): Unit = {
  val result = nextSmallest(lst)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
