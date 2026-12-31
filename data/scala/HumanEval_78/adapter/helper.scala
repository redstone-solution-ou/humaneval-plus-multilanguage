def check(c: Int, num: String, expected: Long): Unit = {
  val result: Long = hexKey(num)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
