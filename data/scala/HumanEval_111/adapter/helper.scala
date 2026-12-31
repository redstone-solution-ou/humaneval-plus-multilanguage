def check(c: Int, test: String, expected: Map[String, Long]): Unit = {
  val result = histogram(test)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
