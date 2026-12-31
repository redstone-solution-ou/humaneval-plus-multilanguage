fun check(c: Int, string: String, expected: Boolean) {
    val result = isNested(string)
    if (result != expected) {
        throw AssertionError("case $c: got $result, expected $expected")
    }
}
