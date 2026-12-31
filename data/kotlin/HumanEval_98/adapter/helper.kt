fun check(c: Int, s: String, expected: Long) {
    val result = countUpper(s)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
