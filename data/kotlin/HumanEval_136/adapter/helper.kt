fun check(c: Int, numbers: List<Long>, expected: Pair<Long?, Long?>) {
    val result = largestSmallestIntegers(numbers)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
