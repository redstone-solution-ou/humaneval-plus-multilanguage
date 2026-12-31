def check(c: Int, strings: List[String], expected: String): Unit = {
  val result = concatenate(strings)
  if (result != expected) {
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
  }
}
