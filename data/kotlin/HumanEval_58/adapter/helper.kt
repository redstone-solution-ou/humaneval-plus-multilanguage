fun check(c: Int, l1: List<Long>, l2: List<Long>, expected: List<Long>) {
    val result = common(l1, l2)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
