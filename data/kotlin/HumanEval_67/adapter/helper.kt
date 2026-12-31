fun check(c: Int, s: String, n: Long, expected: Long) {
    val result = fruitDistribution(s, n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
