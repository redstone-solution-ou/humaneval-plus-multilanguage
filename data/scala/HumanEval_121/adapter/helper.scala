def check(c: Int, lst: List[Long], expected: Long): Unit = {
  val result = solution(lst)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
