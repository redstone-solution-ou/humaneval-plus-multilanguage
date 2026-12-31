def check(c: Int, n: Long, expected: Long): Unit = {
  val result: Long = carRaceCollision(n)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
