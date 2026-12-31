def check(c: Int, lst: List[Long | Double], expected: Long): Unit = {
  val result: Long = doubleTheDifference(lst)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
