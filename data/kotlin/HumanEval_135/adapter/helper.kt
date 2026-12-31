fun check(c: Int, arr: List<Double>, expected: Long) {
    val result = canArrange(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
