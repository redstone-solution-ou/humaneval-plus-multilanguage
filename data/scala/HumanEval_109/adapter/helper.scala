def check(c: Int, arr: Seq[Long], expected: Boolean): Unit = {
  val result = moveOneBall(arr)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
