fun check(c: Int, a: Long, b: Long, expected: List<Long>) {
    val result = generateIntegers(a, b)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
