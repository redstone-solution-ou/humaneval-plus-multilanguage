fun check(c: Int, strings: List<String>, expected: List<String>) {
    val result = oddCount(strings)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
