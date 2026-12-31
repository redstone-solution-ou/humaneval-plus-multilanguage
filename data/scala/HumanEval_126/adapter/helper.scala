def check(c: Int, lst: List[Long], expected: Boolean): Unit = {
  val result = isSorted(lst)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
