def check(c: Int, arr: List[Long], expected: List[String]): Unit = {
  val result = byLength(arr)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
