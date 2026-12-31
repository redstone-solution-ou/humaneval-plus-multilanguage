def check(c: Int, n: Long, expected: String): Unit = {
  val result = stringSequence(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: stringSequence($n) returned \"\"\"$result\"\"\", expected \"\"\"$expected\"\"\"")
  }
}
