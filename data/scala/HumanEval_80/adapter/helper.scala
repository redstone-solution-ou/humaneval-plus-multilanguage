def check(c: Int, s: String, expected: Boolean): Unit = {
  val result = isHappy(s)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
