def check(c: Int, words: List[String], expected: List[String]): Unit = {
  val result = sortedListSum(words)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
