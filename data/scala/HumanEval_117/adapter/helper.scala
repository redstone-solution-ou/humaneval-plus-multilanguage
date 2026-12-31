def check(c: Int, s: String, n: Long, expected: List[String]): Unit = {
  val result = selectWords(s, n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
