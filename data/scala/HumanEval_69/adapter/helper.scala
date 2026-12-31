def check(c: Int, lst: List[Long], expected: Long): Unit = {
  val result: Long = search(lst)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
