fun check(c: Int, arr: List<Long>, k: Long, expected: Long) {
    val result = addElements(arr, k)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
