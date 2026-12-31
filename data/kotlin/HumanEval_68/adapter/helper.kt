fun check(c: Int, arr: List<Long>, expected: List<Long>) {
    val result = pluck(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
