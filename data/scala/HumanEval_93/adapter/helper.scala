def check(c: Int, message: String, expected: String): Unit = {
  val result = encode(message)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"\"\"$result\"\"\", expected \"\"\"$expected\"\"\"")
}
