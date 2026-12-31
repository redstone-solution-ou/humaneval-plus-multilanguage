fun check(c: Int, numbers: List<Long>, expected: Long?) {
    val result = nextSmallest(numbers)
    if (result != expected) {
        throw AssertionError("case $c: nextSmallest($numbers) returned $result, expected $expected")
    }
}
