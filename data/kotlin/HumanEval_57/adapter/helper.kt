fun check(c: Int, numbers: List<Long>, expected: Boolean) {
    val result = monotonic(numbers)
    if (result != expected) {
        throw AssertionError("case $c: monotonic($numbers) returned $result, expected $expected")
    }
}
