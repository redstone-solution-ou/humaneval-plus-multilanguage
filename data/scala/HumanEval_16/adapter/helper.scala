def check(c: Int, string: String, expected: Long): Unit = {
  val result: Long = countDistinctCharacters(string)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
