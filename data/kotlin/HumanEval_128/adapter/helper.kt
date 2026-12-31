fun check(c: Int, arr: List<Long>, expected: Long?) {
    val result = prodSigns(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
