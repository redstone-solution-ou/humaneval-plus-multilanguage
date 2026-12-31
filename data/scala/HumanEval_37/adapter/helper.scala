def check(c: Int, l: List[Long], expected: List[Long]): Unit = {
  val result = sortEven(l)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
