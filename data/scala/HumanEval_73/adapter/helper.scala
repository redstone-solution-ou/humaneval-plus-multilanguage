def check(c: Int, arr: Seq[Long], expected: Long): Unit = {
  val result: Long = smallestChange(arr)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
