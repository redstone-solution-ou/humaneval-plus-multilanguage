def check(c: Int, grid: List[List[Long]], capacity: Long, expected: Long): Unit = {
  val result = maxFill(grid, capacity)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
