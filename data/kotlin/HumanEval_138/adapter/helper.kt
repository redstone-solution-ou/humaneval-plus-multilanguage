fun check(c: Int, n: Long, expected: Boolean) {
    val result = isEqualToSumEven(n)
    if (result != expected) {
        throw AssertionError("case $c: isEqualToSumEven($n) returned $result, expected $expected")
    }
}
