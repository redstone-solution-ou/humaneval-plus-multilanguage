def check(c: Int, arr: List[Long], k: Long, expected: Long): Unit = {
  val result = addElements(arr, k)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
