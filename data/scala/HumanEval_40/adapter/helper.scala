def check(c: Int, l: List[Long], expected: Boolean): Unit = {
  val result = triplesSumToZero(l)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
