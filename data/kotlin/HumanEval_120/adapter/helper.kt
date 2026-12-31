fun check(c: Int, arr: List<Long>, k: Long, expected: List<Long>) {
    val result = maximum(arr, k)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
