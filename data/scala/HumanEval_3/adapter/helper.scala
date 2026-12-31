def check(c: Int, operations: List[Long], expected: Boolean): Unit = {
  val result = belowZero(operations)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
