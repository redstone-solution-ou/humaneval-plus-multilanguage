def check(c: Int, number: Long, need: Long, remaining: Long, expected: (Long, Long)): Unit = {
  val result = eat(number, need, remaining)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
