fun check(c: Int, n: Long, expected: List<Long>) {
    val result = factorize(n)
    if (result != expected) {
        throw AssertionError("case $c: factorize($n) returned $result, expected $expected")
    }
}
