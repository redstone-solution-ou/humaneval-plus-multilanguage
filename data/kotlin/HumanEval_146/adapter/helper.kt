fun check(c: Int, nums: List<Long>, expected: Long) {
    val result = specialFilter(nums)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
