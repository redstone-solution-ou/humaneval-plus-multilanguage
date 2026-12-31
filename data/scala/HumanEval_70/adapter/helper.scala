def check(c: Int, list: List[Long], expected: List[Long]): Unit = {
  val result = strangeSortList(list)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
