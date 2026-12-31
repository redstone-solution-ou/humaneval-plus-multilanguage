fun check(c: Int, strings: List<String>, substring: String, expected: List<String>) {
    val result = filterBySubstring(strings, substring)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
