def check(c: Int, string: String, substring: String, expected: Long): Unit = {
  val result: Long = howManyTimes(string, substring)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
