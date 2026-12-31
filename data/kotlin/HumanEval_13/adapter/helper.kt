fun check(c: Int, a: Long, b: Long, expected: Long) {
    val result = greatestCommonDivisor(a, b)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
