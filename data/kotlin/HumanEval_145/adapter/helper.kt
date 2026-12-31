fun check(c: Int, nums: List<Long>, expected: List<Long>) {
    val result = orderByPoints(nums)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
