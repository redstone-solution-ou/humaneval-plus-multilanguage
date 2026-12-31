def check(c: Int, array: List[Long], expected: List[Long]): Unit = {
  val result = sortArray(array)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
