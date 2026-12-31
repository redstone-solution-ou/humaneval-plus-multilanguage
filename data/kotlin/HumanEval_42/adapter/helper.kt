fun check(c: Int, l: List<Long>, expected: List<Long>) {
    val result = incrList(l)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
