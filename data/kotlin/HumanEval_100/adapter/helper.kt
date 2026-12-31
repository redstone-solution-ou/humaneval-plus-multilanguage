fun check(c: Int, n: Long, expected: List<Long>) {
    val result = makeAPile(n)
    if (result != expected) {
        throw AssertionError("case $c: makeAPile($n) returned $result, expected $expected")
    }
}
