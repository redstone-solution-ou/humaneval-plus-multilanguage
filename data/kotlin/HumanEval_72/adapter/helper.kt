fun check(c: Int, q: List<Long>, w: Long, expected: Boolean) {
    val result = willItFly(q, w)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
