def check(c: Int, string: String, expected: List[String]): Unit = {
  val result = allPrefixes(string)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
