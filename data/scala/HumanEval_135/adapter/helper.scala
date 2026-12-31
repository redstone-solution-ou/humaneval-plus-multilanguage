def check(c: Int, arr: List[Double], expected: Long): Unit = {
  val result = canArrange(arr)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
