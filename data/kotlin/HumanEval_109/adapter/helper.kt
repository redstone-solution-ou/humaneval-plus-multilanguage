fun check(c: Int, arr: List<Long>, expected: Boolean) {
    val result = moveOneBall(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
