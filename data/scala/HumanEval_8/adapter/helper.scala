def check(c: Int, numbers: List[Long], expected: (Long, Long)): Unit = {
  val result = sumProduct(numbers)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
