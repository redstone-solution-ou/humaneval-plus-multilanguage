fun check(c: Int, arr: List<Long>, expected: List<String>) {
    val result = byLength(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
