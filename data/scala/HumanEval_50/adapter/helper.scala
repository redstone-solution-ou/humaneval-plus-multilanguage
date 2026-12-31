def check(c: Int, s: String, expected: String): Unit = {
  val result = decodeShift(s)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
