def check(c: Int, nums: List[Long], expected: Long): Unit = {
  val result: Long = specialFilter(nums)
  if (result != expected)
    throw new AssertionError(s"case $c: got $result, expected $expected")
}
