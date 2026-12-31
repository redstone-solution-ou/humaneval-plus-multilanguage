def check(c: Int, nums: List[Long], expected: Long): Unit = {
  val result = minSubArraySum(nums)
  if (result != expected) {
    throw new AssertionError(s"case $c: got $result, expected $expected")
  }
}
