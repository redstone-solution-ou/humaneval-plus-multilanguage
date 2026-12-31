fun check(c: Int, n: Long, expected: List<Long>) {
    val result = countUpTo(n)
    if (result != expected) {
        throw AssertionError("case $c: countUpTo($n) returned $result, expected $expected")
    }
}
