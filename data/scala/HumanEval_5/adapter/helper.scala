def check(c: Int, numbers: List[Long], delimiter: Long, expected: List[Long]): Unit = {
  val result = intersperse(numbers, delimiter)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
