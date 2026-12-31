def check(c: Int, n: Long, expected: List[Long]): Unit = {
  val result = makeAPile(n)
  if (result != expected)
    throw new AssertionError(s"case $c: makeAPile($n) returned $result, expected $expected")
}
