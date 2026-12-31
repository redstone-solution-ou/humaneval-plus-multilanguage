def check(c: Int, values: List[Any], expected: List[Long]): Unit = {
  val result = filterIntegers(values)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
