def check(c: Int, a: String, b: String, expected: String): Unit = {
  val result = stringXor(a, b)
  if (result != expected)
    throw new AssertionError(s"case $c: got \"$result\", expected \"$expected\"")
}
