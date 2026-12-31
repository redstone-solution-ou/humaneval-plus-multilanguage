def check(c: Int, a: Long, b: Long, expected: List[Long]): Unit = {
  val result = generateIntegers(a, b)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
