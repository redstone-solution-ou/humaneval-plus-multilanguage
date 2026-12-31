fun check(c: Int, array: List<Long>, expected: List<Long>) {
    val result = sortArray(array)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
