def check(c: Int, s: String, expected: List[String]): Unit = {
  val result = wordsString(s)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
