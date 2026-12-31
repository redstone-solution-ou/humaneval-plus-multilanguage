def check(c: Int, arr: List[Long], expected: List[Long]): Unit = {
  val result = sortArray(arr)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
