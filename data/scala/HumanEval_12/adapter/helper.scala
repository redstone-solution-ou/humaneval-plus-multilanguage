def check(c: Int, strings: List[String], expected: Option[String]): Unit = {
  val result = longest(strings)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
