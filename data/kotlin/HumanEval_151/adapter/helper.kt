fun check(c: Int, numbers: List<Number>, expected: Long) {
    val result = doubleTheDifference(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
