fun check(c: Int, n: Long, expected: Long) {
    val result = getMaxTriples(n)
    if (result != expected) {
        throw AssertionError("case $c: getMaxTriples($n) returned $result, expected $expected")
    }
}
