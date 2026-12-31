def check(c: Int, parenString: String, expected: List[String]): Unit = {
  val result = separateParenGroups(parenString)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
