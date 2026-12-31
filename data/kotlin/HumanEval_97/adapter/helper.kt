fun check(c: Int, a: Long, b: Long, expected: Long) {
    val result = multiply(a, b)
    if (result != expected) {
        throw AssertionError("case $c: multiply($a, $b) returned $result, expected $expected")
    }
}
