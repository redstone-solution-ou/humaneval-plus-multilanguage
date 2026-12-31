fun check(c: Int, arr: List<Long>, expected: Long) {
    val result = smallestChange(arr)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
