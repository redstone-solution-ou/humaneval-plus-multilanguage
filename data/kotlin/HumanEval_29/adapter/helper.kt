fun check(c: Int, strings: List<String>, prefix: String, expected: List<String>) {
    val result = filterByPrefix(strings, prefix)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
