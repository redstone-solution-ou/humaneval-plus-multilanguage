def check(c: Int, lst: List[List[Long]], x: Long, expected: List[(Long, Long)]): Unit = {
  val result = getRow(lst, x)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
