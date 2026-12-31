def check(c: Int, parenString: String, expected: List[Long]): Unit = {
  val result = parseNestedParens(parenString)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
