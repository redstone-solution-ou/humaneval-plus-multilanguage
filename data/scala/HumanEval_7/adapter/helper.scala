def check(c: Int, strings: List[String], substring: String, expected: List[String]): Unit = {
  val result = filterBySubstring(strings, substring)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
