def check(c: Int, grid: Seq[Seq[Long]], k: Long, expected: Seq[Long]): Unit = {
  val result = minPath(grid, k)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
