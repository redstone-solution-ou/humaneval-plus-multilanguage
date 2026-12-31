def check(c: Int, text: String, expected: String): Unit = {
  val result = fixSpaces(text)
  if (result != expected) {
    throw new AssertionError(s"case $c: got \"\"\"$result\"\"\", expected \"\"\"$expected\"\"\"")
  }
}
