def check(c: Int, x: Long, y: Long, expected: Long): Unit = {
  val result = chooseNum(x, y)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
