fun check(c: Int, string: String, expected: List<String>) {
    val result = allPrefixes(string)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
