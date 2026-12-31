fun check(c: Int, s: String, n: Long, expected: List<String>) {
    val result = selectWords(s, n)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
