def check(c: Int, x: List[Long], expected: List[Long]): Unit = {
  val result = uniqueDigits(x)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
