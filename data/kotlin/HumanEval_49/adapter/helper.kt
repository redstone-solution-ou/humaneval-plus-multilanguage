fun check(c: Int, n: Long, p: Long, expected: Long) {
    val result = modp(n, p)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
