def check(c: Int, interval1: (Long, Long), interval2: (Long, Long), expected: String): Unit = {
  val result = intersection(interval1, interval2)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
