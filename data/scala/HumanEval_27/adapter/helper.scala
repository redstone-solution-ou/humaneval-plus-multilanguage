def check(c: Int, string: String, expected: String): Unit = {
  val result = flipCase(string)
  if (result != expected) {
    throw new AssertionError(s"case $c: got \"\"\"$result\"\"\", expected \"\"\"$expected\"\"\"")
  }
}
