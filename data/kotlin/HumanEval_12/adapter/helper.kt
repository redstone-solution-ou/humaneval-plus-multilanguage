fun check(c: Int, strings: List<String>, expected: String?) {
    val result = longest(strings)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
