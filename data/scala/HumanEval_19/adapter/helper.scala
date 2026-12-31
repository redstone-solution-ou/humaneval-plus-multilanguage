def check(c: Int, numbers: String, expected: String): Unit = {
  val result = sortNumbers(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
