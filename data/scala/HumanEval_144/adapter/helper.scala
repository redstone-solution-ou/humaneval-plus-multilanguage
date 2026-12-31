def check(c: Int, x: String, n: String, expected: Boolean): Unit = {
  val result = simplify(x, n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
