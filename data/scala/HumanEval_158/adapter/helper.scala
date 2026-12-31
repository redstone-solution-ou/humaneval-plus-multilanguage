def check(c: Int, words: List[String], expected: String): Unit = {
  val result = findMax(words)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
