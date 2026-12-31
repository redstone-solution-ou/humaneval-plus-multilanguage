fun check(c: Int, numbers: List<Long>, expected: Long) {
    val result = search(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
