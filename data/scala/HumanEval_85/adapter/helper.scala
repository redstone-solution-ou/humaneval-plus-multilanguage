def check(c: Int, lst: List[Long], expected: Long): Unit = {
  val result = add(lst)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
