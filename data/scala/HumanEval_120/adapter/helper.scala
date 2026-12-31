def check(c: Int, arr: List[Long], k: Long, expected: List[Long]): Unit = {
  val result = maximum(arr, k)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
