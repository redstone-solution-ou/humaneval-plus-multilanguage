def check(c: Int, s: String, expected: String): Unit = {
  val result = solve(s)
  if (result != expected)
    throw new AssertionError(s"case $c: result = \"\"\"$result\"\"\", expected = \"\"\"$expected\"\"\"")
}
