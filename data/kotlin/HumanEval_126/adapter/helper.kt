fun check(c: Int, numbers: List<Long>, expected: Boolean) {
    val result = isSorted(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
