fun check(c: Int, operations: List<Long>, expected: Boolean) {
    val result = belowZero(operations)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
