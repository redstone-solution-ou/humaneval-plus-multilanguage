def check(c: Int, lst1: List[Long], lst2: List[Long], expected: String): Unit = {
  val result = exchange(lst1, lst2)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
