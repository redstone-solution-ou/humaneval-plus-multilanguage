fun check(c: Int, numbers: List<Long>, delimiter: Long, expected: List<Long>) {
    val result = intersperse(numbers, delimiter)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
