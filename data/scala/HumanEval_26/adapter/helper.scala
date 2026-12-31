def check(c: Int, numbers: List[Long], expected: List[Long]): Unit = {
  val result = removeDuplicates(numbers)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
