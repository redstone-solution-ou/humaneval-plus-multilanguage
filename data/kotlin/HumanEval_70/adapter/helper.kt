fun check(c: Int, numbers: List<Long>, expected: List<Long>) {
    val result = strangeSortList(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
