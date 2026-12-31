def check(c: Int, strings: List[String], expected: String): Unit = {
  val result = matchParens(strings)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
