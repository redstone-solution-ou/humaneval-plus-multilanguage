def check(c: Int, nums: List[Long], expected: List[Long]): Unit = {
  val result = orderByPoints(nums)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
