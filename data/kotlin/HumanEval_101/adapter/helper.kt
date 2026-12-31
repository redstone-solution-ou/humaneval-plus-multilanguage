fun check(c: Int, s: String, expected: List<String>) {
    val result = wordsString(s)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
