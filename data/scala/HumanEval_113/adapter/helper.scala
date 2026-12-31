def check(c: Int, lst: List[String], expected: List[String]): Unit = {
  val result = oddCount(lst)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
