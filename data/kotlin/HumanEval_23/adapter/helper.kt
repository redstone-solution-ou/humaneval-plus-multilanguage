fun check(c: Int, string: String, expected: Long) {
    val result = strlen(string)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
