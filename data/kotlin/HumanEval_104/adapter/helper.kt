fun check(c: Int, x: List<Long>, expected: List<Long>) {
    val result = uniqueDigits(x)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
